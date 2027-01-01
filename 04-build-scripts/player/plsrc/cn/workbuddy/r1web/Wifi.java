package cn.workbuddy.r1web;

import android.content.Context;
import android.net.DhcpInfo;
import android.net.wifi.ScanResult;
import android.net.wifi.SupplicantState;
import android.net.wifi.WifiConfiguration;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.FileInputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * WiFi 配网（设置页「WiFi 配网」一栏的数据源 + 动作）—— 换 WiFi 不用 adb / 原厂 App。
 *
 * <p>★ 为什么能在 player 里直接做：原厂 EchoService（com.phicomm.speaker.player）是
 * {@code sharedUserId=android.uid.system}（uid 1000、SELinux {@code system_app}），
 * AndroidManifest 里本来就有 {@code CHANGE_WIFI_STATE} / {@code ACCESS_WIFI_STATE} /
 * {@code ACCESS_FINE_LOCATION}（DLNA / AirPlay 要联网）。所以 {@link WifiManager}
 * 的标准 API 直接可用，不需要反射隐藏接口，也不需要动 netctl。</p>
 *
 * <p>★ 换网会断 8080 页面（IP 可能变），所以连接动作是<b>异步</b>的：
 * {@link #connect} 立即返回，起一个 watchdog 线程等 22 秒；连上就记 note，
 * 连不上<b>自动回滚</b>到原网络（{@code enableNetwork(oldId, true)}），
 * 避免「密码打错 ⇒ 音箱掉网 ⇒ 再也进不来页面」。</p>
 *
 * <p>★ 对原厂 netctl 的处理：不动它。配置写进系统 wpa_supplicant（addNetwork +
 * saveConfiguration），netctl 读的是同一份配置，不会冲突。</p>
 */
public final class Wifi {

    /** 触发扫描后最多等多久拿新结果（毫秒）。系统本来就 15s 自动扫一次，多数时候不用等。 */
    private static final long SCAN_WAIT_MS = 2600L;

    /** 连接 watchdog 总时长：超过还没连上就回滚。 */
    private static final long WATCH_MS = 22000L;

    /** 最近一次动作的提示（给页面显示失败原因）；noteAt 用墙钟。 */
    private static volatile String note = "";
    private static volatile long noteAt = 0L;

    /** 操作代次：每次 connect/forget 自增，旧 watchdog 发现代次变了就放弃回滚。 */
    private static volatile int seq = 0;

    /** 最后一次「已连上」的网络（开热点后 STA 会停，切网/回滚要用它当旧网络）。 */
    private static volatile int lastNetId = -1;
    private static volatile String lastSsid = "";

    /* ==== 配网热点（SoftAP）常量与状态，详见 hotspot 段 ==== */
    /** 配网热点为开放网络（无密码）：避免 5.1 softap.conf 对 preSharedKey 引号处理差异导致「密码错误」；热点只临时开几分钟。 */
    public static final String AP_PASS = "";
    /** Android 5.1 SoftAP 的固定网关（Tethering 写死 192.168.43.1/24）。 */
    public static final String AP_IP = "192.168.43.1";
    /** 刚开启还没人连：给 150 秒让用户连上热点；有热点客户端访问过 8080 之后，最后一次访问 + 75 秒自动关。 */
    private static final long AP_GRACE_MS = 150000L;
    private static final long AP_IDLE_MS = 75000L;
    /** 绝对上限：20 分钟，防止忘了关把 STA 一直挡着。 */
    private static final long AP_HARD_MS = 1200000L;
    private static volatile boolean apWant = false;
    private static volatile long apSince = 0L;
    private static volatile long apSeen = 0L;
    private static volatile String apSsid = "";
    private static volatile String apDiag = "";
    private static volatile int apSeq = 0;

    private Wifi() {
    }

    /* ---------------- 基础 ---------------- */

    private static WifiManager wm() {
        try {
            if (Boot.app == null) {
                return null;
            }
            return (WifiManager) Boot.app.getSystemService(Context.WIFI_SERVICE);
        } catch (Throwable t) {
            return null;
        }
    }

    private static void setNote(String s) {
        note = s == null ? "" : s;
        noteAt = System.currentTimeMillis();
    }

    private static JSONObject err(String msg) {
        try {
            JSONObject o = new JSONObject();
            o.put("ok", false);
            o.put("msg", msg);
            return o;
        } catch (Throwable t) {
            return new JSONObject();
        }
    }

    /** SSID 带引号 / 转义是 Android 的惯例，去掉首尾引号并还原转义。 */
    static String cleanSsid(String s) {
        if (s == null) {
            return "";
        }
        s = s.trim();
        if (s.length() >= 2 && s.charAt(0) == '"' && s.charAt(s.length() - 1) == '"') {
            s = s.substring(1, s.length() - 1);
            s = s.replace("\\\"", "\"").replace("\\\\", "\\");
        }
        if ("<unknown ssid>".equals(s) || "0x".equals(s)) {
            return "";
        }
        return s;
    }

    private static String quote(String s) {
        return "\"" + s + "\"";
    }

    private static String ipStr(int a) {
        return (a & 0xff) + "." + ((a >> 8) & 0xff) + "." + ((a >> 16) & 0xff) + "." + ((a >> 24) & 0xff);
    }

    private static String exec1(String cmd) {
        Process p = null;
        try {
            p = Runtime.getRuntime().exec(cmd);
            final Process fp = p;
            // 读输出加个上限等待，别因为命令卡住把 8080 句柄拖死
            final StringBuilder sb = new StringBuilder();
            Thread rd = new Thread(new Runnable() {
                public void run() {
                    try {
                        java.io.InputStream in = fp.getInputStream();
                        byte[] b = new byte[256];
                        int n;
                        while ((n = in.read(b)) > 0) {
                            sb.append(new String(b, 0, n, "UTF-8"));
                            if (sb.length() > 512) {
                                break;
                            }
                        }
                    } catch (Throwable t) {
                        // ignore
                    }
                }
            }, "r1wifi-exec");
            rd.setDaemon(true);
            rd.start();
            rd.join(800L);
            try {
                p.destroy();
            } catch (Throwable t) {
                // ignore
            }
            return sb.toString().trim();
        } catch (Throwable t) {
            if (p != null) {
                try {
                    p.destroy();
                } catch (Throwable t2) {
                    // ignore
                }
            }
            return null;
        }
    }

    private static String readSmall(String path, int max) {
        try {
            FileInputStream in = new FileInputStream(path);
            byte[] b = new byte[max];
            int n = in.read(b);
            in.close();
            if (n > 0) {
                return new String(b, 0, n, "UTF-8").trim();
            }
        } catch (Throwable t) {
            // ignore
        }
        return "";
    }

    private static String hostName() {
        /* ★ pl-1.6.208：/proc/sys/kernel/hostname 在这台设备上是 "localhost"（init 没设），
           真正的名字在系统属性 net.hostname（= Phicomm_R1_CD6B）。system_app 能执行
           /system/bin/getprop；万一被 SELinux 拦了就退回 /proc 与型号。 */
        String s = exec1("getprop net.hostname");
        if (s != null && s.length() > 0 && !"localhost".equals(s)) {
            return s;
        }
        s = readSmall("/proc/sys/kernel/hostname", 128);
        if (s.length() > 0 && !"localhost".equals(s)) {
            return s;
        }
        try {
            return android.os.Build.MODEL;
        } catch (Throwable t) {
            return "";
        }
    }

    /** 从 /sys/class/net/wlan0/address 或 WifiInfo 取本机 MAC（纯小写 aa:bb:..）。 */
    static String macOf(WifiManager wm) {
        String mac = "";
        try {
            if (wm != null) {
                WifiInfo wi = wm.getConnectionInfo();
                if (wi != null) {
                    mac = wi.getMacAddress() == null ? "" : wi.getMacAddress();
                }
            }
        } catch (Throwable t) {
            // ignore
        }
        if (mac == null || mac.length() == 0 || "02:00:00:00:00:00".equals(mac)) {
            String f = readSmall("/sys/class/net/wlan0/address", 64);
            if (f.length() > 0) {
                mac = f;
            }
        }
        return mac == null ? "" : mac.trim().toLowerCase();
    }

    /* ---------------- 加密方式 ---------------- */

    private static String secOfCfg(WifiConfiguration c) {
        try {
            if (c == null) {
                return "open";
            }
            if (c.allowedKeyManagement != null) {
                if (c.allowedKeyManagement.get(WifiConfiguration.KeyMgmt.WPA_PSK)) {
                    return "wpa2";
                }
                if (c.allowedKeyManagement.get(WifiConfiguration.KeyMgmt.WPA_EAP)
                        || c.allowedKeyManagement.get(WifiConfiguration.KeyMgmt.IEEE8021X)) {
                    return "eap";
                }
            }
            if (c.wepKeys != null && c.wepKeys[0] != null && c.wepKeys[0].length() > 0) {
                return "wep";
            }
            return "open";
        } catch (Throwable t) {
            return "wpa2";
        }
    }

    private static String secOfScan(ScanResult r) {
        String c = r == null || r.capabilities == null ? "" : r.capabilities.toUpperCase();
        if (c.indexOf("SAE") >= 0 || c.indexOf("WPA3") >= 0) {
            return "wpa3";
        }
        if (c.indexOf("WPA2") >= 0) {
            return "wpa2";
        }
        if (c.indexOf("WPA") >= 0) {
            return "wpa";
        }
        if (c.indexOf("WEP") >= 0) {
            return "wep";
        }
        return "open";
    }

    /** 把「加密方式 + 密码」写进 WifiConfiguration（API 22 口径：WPA/WPA2 都用 WPA_PSK）。 */
    private static void applySec(WifiConfiguration c, String sec, String pwd) {
        if (pwd != null && pwd.length() > 0) {
            if ("wep".equals(sec)) {
                c.wepKeys = new String[]{quote(pwd)};
                c.wepTxKeyIndex = 0;
                c.allowedKeyManagement.set(WifiConfiguration.KeyMgmt.NONE);
                c.allowedAuthAlgorithms.set(WifiConfiguration.AuthAlgorithm.SHARED);
                c.allowedAuthAlgorithms.set(WifiConfiguration.AuthAlgorithm.OPEN);
            } else {
                c.preSharedKey = quote(pwd);
                c.allowedKeyManagement.set(WifiConfiguration.KeyMgmt.WPA_PSK);
                c.allowedProtocols.set(WifiConfiguration.Protocol.RSN);
                c.allowedProtocols.set(WifiConfiguration.Protocol.WPA);
                c.allowedPairwiseCiphers.set(WifiConfiguration.PairwiseCipher.CCMP);
                c.allowedPairwiseCiphers.set(WifiConfiguration.PairwiseCipher.TKIP);
                c.allowedGroupCiphers.set(WifiConfiguration.GroupCipher.CCMP);
                c.allowedGroupCiphers.set(WifiConfiguration.GroupCipher.TKIP);
            }
        } else {
            c.allowedKeyManagement.set(WifiConfiguration.KeyMgmt.NONE);
        }
    }

    /* ---------------- 扫描列表 ---------------- */

    private static long maxScanTs(WifiManager wm) {
        try {
            List<ScanResult> res = wm.getScanResults();
            if (res == null) {
                return 0L;
            }
            long m = 0L;
            for (ScanResult r : res) {
                if (r != null && r.timestamp > m) {
                    m = r.timestamp;
                }
            }
            return m;
        } catch (Throwable t) {
            return 0L;
        }
    }

    /** 当前扫描缓存（不触发新扫描）：同 SSID 取最强，按信号降序，标出是否已保存。 */
    private static JSONArray aps(WifiManager wm) {
        JSONArray arr = new JSONArray();
        try {
            HashSet<String> saved = new HashSet<String>();
            List<WifiConfiguration> cfgs = null;
            try {
                cfgs = wm.getConfiguredNetworks();
            } catch (Throwable t) {
                // ignore
            }
            if (cfgs != null) {
                for (WifiConfiguration c : cfgs) {
                    saved.add(cleanSsid(c.SSID));
                }
            }
            List<ScanResult> res = null;
            try {
                res = wm.getScanResults();
            } catch (Throwable t) {
                // ignore
            }
            if (res == null || res.isEmpty()) {
                return arr;
            }
            Map<String, ScanResult> best = new LinkedHashMap<String, ScanResult>();
            for (ScanResult r : res) {
                if (r == null || r.SSID == null || r.SSID.length() == 0) {
                    continue;
                }
                ScanResult b = best.get(r.SSID);
                if (b == null || r.level > b.level) {
                    best.put(r.SSID, r);
                }
            }
            List<ScanResult> list = new ArrayList<ScanResult>(best.values());
            Collections.sort(list, new Comparator<ScanResult>() {
                public int compare(ScanResult a, ScanResult b) {
                    return b.level - a.level;
                }
            });
            for (ScanResult r : list) {
                JSONObject j = new JSONObject();
                j.put("ssid", r.SSID);
                j.put("bssid", r.BSSID == null ? "" : r.BSSID);
                j.put("level", r.level);
                j.put("freq", r.frequency);
                j.put("sec", secOfScan(r));
                j.put("cap", r.capabilities == null ? "" : r.capabilities);
                j.put("saved", saved.contains(r.SSID));
                arr.put(j);
            }
        } catch (Throwable t) {
            // ignore
        }
        return arr;
    }

    /* ---------------- 对外：状态 ---------------- */

    /** GET /api/wifi：当前连接 + 已保存网络 + 扫描缓存。 */
    public static JSONObject state() {
        JSONObject o = new JSONObject();
        WifiManager wm = wm();
        if (wm == null) {
            try {
                o.put("has", false);
            } catch (Throwable t) {
                // ignore
            }
            return o;
        }
        try {
            o.put("has", true);
            boolean on = false;
            try {
                on = wm.isWifiEnabled();
            } catch (Throwable t) {
                // ignore
            }
            o.put("on", on);
            o.put("host", hostName());

            WifiInfo wi = null;
            try {
                wi = wm.getConnectionInfo();
            } catch (Throwable t) {
                // ignore
            }
            boolean connected = false;
            String ssid = "";
            String mac = "";
            if (wi != null) {
                ssid = cleanSsid(wi.getSSID());
                connected = wi.getNetworkId() >= 0
                        && wi.getSupplicantState() == SupplicantState.COMPLETED;
                o.put("ssid", ssid);
                o.put("bssid", wi.getBSSID() == null ? "" : wi.getBSSID());
                o.put("rssi", wi.getRssi());
                o.put("linkSpeed", wi.getLinkSpeed());
                o.put("netId", wi.getNetworkId());
                try {
                    o.put("freq", wi.getFrequency());
                } catch (Throwable t) {
                    // ignore
                }
                try {
                    mac = wi.getMacAddress() == null ? "" : wi.getMacAddress();
                } catch (Throwable t) {
                    // ignore
                }
            }
            o.put("connected", connected);
            o.put("mac", mac);
            if (connected) {
                // 记下「最后连上的网络」：开热点时 STA 会停，之后回滚/切网要靠它
                lastNetId = wi.getNetworkId();
                lastSsid = ssid;
            }
            try {
                DhcpInfo d = wm.getDhcpInfo();
                if (d != null) {
                    String ip = ipStr(d.ipAddress);
                    o.put("ip", "0.0.0.0".equals(ip) ? "" : ip);
                    o.put("gw", "0.0.0.0".equals(ipStr(d.gateway)) ? "" : ipStr(d.gateway));
                }
            } catch (Throwable t) {
                // ignore
            }

            JSONArray saved = new JSONArray();
            try {
                List<WifiConfiguration> cfgs = wm.getConfiguredNetworks();
                if (cfgs != null) {
                    for (WifiConfiguration c : cfgs) {
                        JSONObject j = new JSONObject();
                        j.put("id", c.networkId);
                        j.put("ssid", cleanSsid(c.SSID));
                        j.put("sec", secOfCfg(c));
                        saved.put(j);
                    }
                }
            } catch (Throwable t) {
                // ignore
            }
            o.put("saved", saved);
            o.put("aps", aps(wm));
            o.put("ap", apStatus());
            if (note != null && note.length() > 0) {
                o.put("note", note);
                o.put("noteAt", noteAt);
            }
        } catch (Throwable t) {
            try {
                o.put("err", String.valueOf(t));
            } catch (Throwable t2) {
                // ignore
            }
        }
        return o;
    }

    /* ---------------- 对外：扫描 ---------------- */

    /** op=wifi_scan：触发一次扫描，最多等 {@link #SCAN_WAIT_MS} 拿新结果。 */
    public static JSONObject scan() {
        WifiManager wm = wm();
        if (wm == null) {
            return err("取不到 WifiManager");
        }
        try {
            if (!wm.isWifiEnabled()) {
                return err("WiFi 已关闭");
            }
            long before = maxScanTs(wm);
            boolean started = false;
            try {
                started = wm.startScan();
            } catch (Throwable t) {
                // ignore
            }
            long t0 = System.currentTimeMillis();
            boolean fresh = false;
            while (System.currentTimeMillis() - t0 < SCAN_WAIT_MS) {
                try {
                    Thread.sleep(300L);
                } catch (InterruptedException e) {
                    break;
                }
                if (maxScanTs(wm) > before) {
                    fresh = true;
                    break;
                }
            }
            JSONArray a = aps(wm);
            JSONObject o = new JSONObject();
            o.put("ok", true);
            o.put("msg", "发现 " + a.length() + " 个网络" + (fresh ? "" : (started ? "（等不及新结果，用了上次的）" : "（系统拒绝触发扫描，用了上次的）")));
            o.put("fresh", fresh);
            o.put("aps", a);
            return o;
        } catch (Throwable t) {
            return err(String.valueOf(t));
        }
    }

    /* ---------------- 对外：连接 / 忘记 ---------------- */

    /**
     * op=wifi_connect：写配置 → enableNetwork → 起 watchdog（连不上自动回滚）。
     *
     * @param ssid   目标 SSID
     * @param pwd    密码（开放网络空串；已保存网络可留空 = 用原密码）
     * @param sec    wpa2/wpa/wpa3/wep/open（空按 wpa2）
     * @param hidden 是否为隐藏 SSID
     */
    public static JSONObject connect(String ssid, String pwd, String sec, boolean hidden) {
        WifiManager wm = wm();
        if (wm == null) {
            return err("取不到 WifiManager");
        }
        try {
            if (ssid == null) {
                ssid = "";
            }
            ssid = ssid.trim();
            if (ssid.length() == 0) {
                return err("缺少 SSID");
            }
            if (pwd == null) {
                pwd = "";
            }
            if (sec == null || sec.length() == 0) {
                sec = "wpa2";
            }
            boolean open = "open".equals(sec);
            if (!open && ("wpa".equals(sec) || "wpa2".equals(sec) || "wpa3".equals(sec))) {
                if (pwd.length() < 8) {
                    return err("WPA 密码至少 8 位");
                }
                if (pwd.length() > 63) {
                    return err("WPA 密码最多 63 位");
                }
            }
            /* ★ pl-1.6.208：从配网热点页面点「连接」时热点还开着 —— Android 5.1 的 AP 和 STA
               不能并存，先关热点等 STA/浏览器恢复，再下发新网络。 */
            if (apWant || apEnabledNow()) {
                setNote("先关闭配网热点，恢复 WiFi…");
                doHotspotOff(wm, "配网前关闭", false);
                long tw = System.currentTimeMillis();
                while (System.currentTimeMillis() - tw < 14000L) {
                    try {
                        Thread.sleep(500L);
                    } catch (InterruptedException e) {
                        break;
                    }
                    try {
                        if (wm.getWifiState() == WifiManager.WIFI_STATE_ENABLED && !apEnabledNow()) {
                            break;
                        }
                    } catch (Throwable t) {
                        // ignore
                    }
                }
            }
            if (wm.getWifiState() != WifiManager.WIFI_STATE_ENABLED) {
                return err("WiFi 还没恢复（热点刚关 / WiFi 已关闭），请过几秒再点连接");
            }

            List<WifiConfiguration> cfgs = wm.getConfiguredNetworks();
            WifiConfiguration target = null;
            if (cfgs != null) {
                for (WifiConfiguration c : cfgs) {
                    if (ssid.equals(cleanSsid(c.SSID))) {
                        target = c;
                        break;
                    }
                }
            }
            int oldId = lastNetId;
            String oldSsid = lastSsid;
            try {
                WifiInfo wi = wm.getConnectionInfo();
                if (wi != null && wi.getNetworkId() >= 0) {
                    oldId = wi.getNetworkId();
                    oldSsid = cleanSsid(wi.getSSID());
                }
            } catch (Throwable t) {
                // ignore
            }

            boolean isNew = false;
            if (target == null) {
                WifiConfiguration nc = new WifiConfiguration();
                nc.SSID = quote(ssid);
                if (hidden) {
                    nc.hiddenSSID = true;
                }
                applySec(nc, sec, open ? "" : pwd);
                int id = wm.addNetwork(nc);
                if (id < 0) {
                    return err("添加网络失败（addNetwork=" + id + "）");
                }
                nc.networkId = id;
                target = nc;
                isNew = true;
            } else {
                boolean changed = false;
                if (open) {
                    applySec(target, "open", "");
                    changed = true;
                } else if (pwd.length() > 0) {
                    applySec(target, sec, pwd);
                    changed = true;
                }
                if (hidden && !target.hiddenSSID) {
                    target.hiddenSSID = true;
                    changed = true;
                }
                if (changed) {
                    try {
                        wm.updateNetwork(target);
                    } catch (Throwable t) {
                        // ignore
                    }
                }
            }
            try {
                wm.saveConfiguration();
            } catch (Throwable t) {
                // ignore
            }

            final int tid = target.networkId;
            final int oid = oldId;
            final String tSsid = ssid;
            final String oSsid = oldSsid;
            final boolean newborn = isNew;
            final boolean switching = oid >= 0 && oid != tid;
            final int mySeq = ++seq;

            if (switching) {
                try {
                    wm.disableNetwork(oid);
                } catch (Throwable t) {
                    // ignore
                }
            }
            boolean en = false;
            try {
                en = wm.enableNetwork(tid, true);
            } catch (Throwable t) {
                // ignore
            }
            try {
                wm.reconnect();
            } catch (Throwable t) {
                // ignore
            }
            if (!en) {
                try {
                    if (switching) {
                        wm.enableNetwork(oid, true);
                        wm.reconnect();
                    }
                } catch (Throwable t) {
                    // ignore
                }
                setNote("连接 " + tSsid + " 失败：enableNetwork 被拒（" + tid + "）");
                return err("enableNetwork 失败（" + tid + "）");
            }

            JSONObject o = new JSONObject();
            o.put("ok", true);
            o.put("id", tid);
            o.put("oldId", oid);
            if (!switching) {
                setNote("正在重连 " + tSsid + "…");
                o.put("msg", "正在重连 " + tSsid);
                return o;
            }
            setNote("正在连接 " + tSsid + "…（约 5~15 秒，失败 22 秒后自动切回）");
            o.put("msg", "正在连接 " + tSsid + "…");
            watch(wm, tid, oid, tSsid, oSsid, newborn, mySeq);
            return o;
        } catch (Throwable t) {
            setNote("连接出错：" + t);
            return err(String.valueOf(t));
        }
    }

    /** 连接失败自动回滚（连上 = 记 note；超时 = 关掉目标、恢复原网络）。 */
    private static void watch(final WifiManager wm, final int tid, final int oid,
                              final String tSsid, final String oSsid,
                              final boolean newborn, final int mySeq) {
        Thread th = new Thread(new Runnable() {
            public void run() {
                long t0 = System.currentTimeMillis();
                boolean ok = false;
                while (System.currentTimeMillis() - t0 < WATCH_MS) {
                    if (seq != mySeq) {
                        return;             // 用户又发起了新动作，别捣乱
                    }
                    try {
                        Thread.sleep(600L);
                    } catch (InterruptedException e) {
                        return;
                    }
                    try {
                        WifiInfo wi = wm.getConnectionInfo();
                        if (wi != null
                                && wi.getNetworkId() == tid
                                && tSsid.equals(cleanSsid(wi.getSSID()))
                                && wi.getSupplicantState() == SupplicantState.COMPLETED) {
                            ok = true;
                            break;
                        }
                    } catch (Throwable t) {
                        // ignore
                    }
                }
                if (ok) {
                    setNote("已连接 " + tSsid);
                    Boot.log("wifi: connected " + tSsid);
                    return;
                }
                if (seq != mySeq) {
                    return;
                }
                setNote("连接 " + tSsid + " 失败（密码错误 / 信号太弱 / 找不到网络），"
                        + (oid >= 0 ? "已切回 " + oSsid : "没有可回退的网络"));
                Boot.log("wifi: connect " + tSsid + " timeout, rollback -> " + oSsid);
                try {
                    if (newborn) {
                        wm.removeNetwork(tid);
                    } else {
                        wm.disableNetwork(tid);
                    }
                } catch (Throwable t) {
                    // ignore
                }
                try {
                    if (oid >= 0) {
                        wm.enableNetwork(oid, true);
                        wm.reconnect();
                    }
                } catch (Throwable t) {
                    // ignore
                }
                try {
                    wm.saveConfiguration();
                } catch (Throwable t) {
                    // ignore
                }
            }
        }, "r1wifi-watch");
        th.setDaemon(true);
        th.start();
    }

    /** op=wifi_forget：删除已保存网络（删当前连接会导致断网，页面已二次确认）。 */
    public static JSONObject forget(int id) {
        WifiManager wm = wm();
        if (wm == null) {
            return err("取不到 WifiManager");
        }
        if (id < 0) {
            return err("缺少网络 id");
        }
        try {
            seq++;
            boolean wasCur = false;
            String curSsid = "";
            try {
                WifiInfo wi = wm.getConnectionInfo();
                if (wi != null && wi.getNetworkId() == id) {
                    wasCur = true;
                    curSsid = cleanSsid(wi.getSSID());
                }
            } catch (Throwable t) {
                // ignore
            }
            boolean ok = wm.removeNetwork(id);
            try {
                wm.saveConfiguration();
            } catch (Throwable t) {
                // ignore
            }
            JSONObject o = new JSONObject();
            o.put("ok", ok);
            if (ok) {
                String m = "已忘记" + (curSsid.length() > 0 ? " " + curSsid : "该网络")
                        + (wasCur ? "（当前连接已断，请尽快连新网络）" : "");
                setNote(m);
                o.put("msg", m);
            } else {
                o.put("msg", "删除失败（可能已被删除）");
            }
            return o;
        } catch (Throwable t) {
            return err(String.valueOf(t));
        }
    }

    /* ================= 配网热点（SoftAP） =================
     *
     * ★ 场景：音箱换了路由器 / 换了 WiFi 密码 → 连不上 → 开热点把手机连上来配网。
     *   长按顶部按键（device 侧 TopKey.onLongClick）或设置页「开启配网热点」按钮都走这里。
     *
     * ★ 机制：WifiManager 的 setWifiApEnabled / getWifiApState 在 API 22 是 @hide 方法，
     *   SDK 的 android.jar 里没有 ⇒ 反射调用。CHANGE_WIFI_STATE 权限 Manifest 里本来就有。
     *   Android 5.1 的 AP 与 STA 互斥：开热点会把 wlan0 从 STA 切到 AP（原 WiFi 断开），
     *   热点网段 192.168.43.0/24、网关 192.168.43.1，手机连上后开 http://192.168.43.1:8080。
     *
     * ★ 防「把音箱锁死」：热点不能一直开着（STA 停着就再也进不来 8080 / adb）。
     *   watchdog 每秒看一次：
     *     - 刚开还没人连：150 秒后自动关；
     *     - 热点网段有客户端访问 8080：每次访问续期，最后一次访问 75 秒后自动关；
     *     - 绝对上限 20 分钟。
     *   关掉之后 restoreSta() 把 STA 拉回来并回连 lastNetId。
     * ==================================================================== */

    /** op=wifi_hotspot：v=1 开，v=0 关，缺省/其他 = 切换（长按顶部按键走切换）。 */
    public static JSONObject hotspot(String v) {
        boolean on;
        if ("1".equals(v)) {
            on = true;
        } else if ("0".equals(v)) {
            on = false;
        } else {
            on = !(apWant || apEnabledNow());
        }
        return hotspotOn(on);
    }

    private static boolean apEnabledNow() {
        WifiManager wm = wm();
        if (wm == null) {
            return false;
        }
        int st = apState(wm);
        return st == 13 || st == 12;
    }

    /** 开启/关闭热点（同步返回结果；watchdog / STA 恢复都在后台线程）。 */
    public static JSONObject hotspotOn(boolean on) {
        WifiManager wm = wm();
        if (wm == null) {
            return err("取不到 WifiManager");
        }
        try {
            if (on) {
                return doHotspotOn(wm);
            }
            return doHotspotOff(wm, "手动关闭", true);
        } catch (Throwable t) {
            return err("热点操作出错：" + t);
        }
    }

    private static boolean apSet(WifiManager wm, WifiConfiguration cfg, boolean on) {
        try {
            java.lang.reflect.Method m = WifiManager.class.getMethod(
                    "setWifiApEnabled", WifiConfiguration.class, boolean.class);
            Object r = m.invoke(wm, cfg, Boolean.valueOf(on));
            Boot.log("wifi: setWifiApEnabled(" + on + ") -> " + r);
            return true;        // 5.1 里是 void；异步生效，状态要自己轮询 getWifiApState
        } catch (Throwable t) {
            Boot.log("wifi: setWifiApEnabled(" + on + ") 反射失败: " + t);
            return false;
        }
    }

    private static boolean waitWifiState(WifiManager wm, int want, long ms) {
        long t0 = System.currentTimeMillis();
        while (System.currentTimeMillis() - t0 < ms) {
            try {
                if (wm.getWifiState() == want) {
                    return true;
                }
            } catch (Throwable t) {
                // ignore
            }
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e) {
                return false;
            }
        }
        try {
            return wm.getWifiState() == want;
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean waitApState(WifiManager wm, int want1, int want2, long ms) {
        long t0 = System.currentTimeMillis();
        while (System.currentTimeMillis() - t0 < ms) {
            int st = apState(wm);
            if (st == want1 || st == want2) {
                return true;
            }
            if (st == 14) {
                return false;
            }
            try {
                Thread.sleep(400L);
            } catch (InterruptedException e) {
                return false;
            }
        }
        int st = apState(wm);
        return st == want1 || st == want2;
    }

    private static int apState(WifiManager wm) {
        try {
            java.lang.reflect.Method m = WifiManager.class.getMethod("getWifiApState");
            Object r = m.invoke(wm);
            if (r instanceof Integer) {
                return ((Integer) r).intValue();
            }
        } catch (Throwable t) {
            // ignore
        }
        return -1;
    }

    private static String apStateName(int st) {
        if (st == 10) {
            return "disabling";
        }
        if (st == 11) {
            return "disabled";
        }
        if (st == 12) {
            return "enabling";
        }
        if (st == 13) {
            return "enabled";
        }
        if (st == 14) {
            return "failed";
        }
        return "?";
    }

    /** 热点 SSID：R1-<MAC 后 4 位 hex>，如 98:bb:99:36:cd:6b → R1-CD6B（与主机名尾 4 位一致）。 */
    public static String apSsidNow() {
        String mac = macOf(wm());
        String h = mac.replace(":", "").replace("-", "").toUpperCase();
        if (h.length() >= 4) {
            return "R1-" + h.substring(h.length() - 4);
        }
        String hn = hostName();
        if (hn != null && hn.length() >= 4) {
            return "R1-" + hn.substring(hn.length() - 4).toUpperCase();
        }
        return "Phicomm_R1_CD6B";
    }

    /** 开放热点（KeyMgmt.NONE，无密码）：5.1 的 WifiApConfigStore 用 DataOutputStream 原样写
     *  preSharedKey，而 STA 口径的 preSharedKey 带双引号，hostapd 实际密码会变成含引号的串 ⇒
     *  手机输 12345678 报「密码错误」。改成 OPEN/NONE 彻底绕开，配网场景本就只需临时连一下。 */
    private static WifiConfiguration apConfig(String ssid) {
        WifiConfiguration c = new WifiConfiguration();
        c.SSID = quote(ssid);
        c.allowedKeyManagement.set(WifiConfiguration.KeyMgmt.NONE);
        c.allowedAuthAlgorithms.set(WifiConfiguration.AuthAlgorithm.OPEN);
        return c;
    }

    private static void rememberSta(WifiManager wm) {
        try {
            WifiInfo wi = wm.getConnectionInfo();
            if (wi != null && wi.getNetworkId() >= 0
                    && wi.getSupplicantState() == SupplicantState.COMPLETED) {
                lastNetId = wi.getNetworkId();
                lastSsid = cleanSsid(wi.getSSID());
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    private static JSONObject doHotspotOn(WifiManager wm) {
        rememberSta(wm);
        String ssid = apSsidNow();
        WifiConfiguration cfg = apConfig(ssid);
        /* ★ Android 5.1 的 WifiController：CMD_SET_AP(0x2600a) 只在 ApStaDisabledState（WiFi 关着）
           里处理；在 DeviceActiveState / StaEnabledState 里会被 DefaultState 直接吞掉。
           实测：WiFi 开着时调 setWifiApEnabled 不报错、返回成功，但 WifiController 毫无反应
           （dumpsys wifi 里那条 CMD_SET_AP 记在 DeviceActiveState→dest=null）。
           所以顺序必须是：先关 WiFi → 等 WIFI_STATE_DISABLED → 再开 AP。
           之后 WifiStateMachine 自己的 SoftAP + Tethering 会把 wlan0 配成 192.168.43.1/24 并起 dnsmasq。 */
        try {
            if (wm.getWifiState() != WifiManager.WIFI_STATE_DISABLED) {
                wm.setWifiEnabled(false);
                boolean off = waitWifiState(wm, WifiManager.WIFI_STATE_DISABLED, 9000L);
                Boot.log("wifi: hotspot pre wifi-off=" + off + " wifiState=" + wm.getWifiState());
                if (!off) {
                    setNote("开热点前关闭 WiFi 超时（有应用占着 WiFi？稍后再试）");
                    return err("关闭 WiFi 超时，热点没开");
                }
                try {
                    Thread.sleep(600L);
                } catch (InterruptedException e) {
                    // ignore
                }
            }
            boolean sent = apSet(wm, cfg, true);
            boolean up = sent && waitApState(wm, 12, 13, 12000L);
            int st = apState(wm);
            Boot.log("wifi: hotspot on ssid=" + ssid + " sent=" + sent + " up=" + up
                    + " state=" + apStateName(st));
            if (!sent || !up || st == 14) {
                // 失败：把 AP 关掉（以防半开），再恢复 WiFi
                apSet(wm, null, false);
                restoreSta(wm, true);
                String m = "热点启动失败（state=" + apStateName(st) + "），已恢复 WiFi；看 player 日志";
                setNote(m);
                return err(m);
            }
        } catch (Throwable t) {
            try {
                apSet(wm, null, false);
            } catch (Throwable t2) {
                // ignore
            }
            restoreSta(wm, true);
            return err("开启热点出错：" + t);
        }
        /* 把 settings 里的 wifi_on 先写回 1：此刻 AP 已开，WifiController 处在 ApEnabledState
           会忽略这条 CMD_WIFI_TOGGLED（AOSP 5.1 树里 ApEnabledState 父状态是 DefaultState），
           不影响热点；但万一机器重启 / 进程崩了，开机设置里 WiFi 还是「开」，不会把设备锁在离线态。 */
        try {
            wm.setWifiEnabled(true);
        } catch (Throwable t) {
            // ignore
        }
        apWant = true;
        apSsid = ssid;
        apSince = System.currentTimeMillis();
        apSeen = 0L;
        apDiag = "";
        final int my = ++apSeq;
        setNote("配网热点已开启（开放网络、无需密码）：手机连接 WiFi「" + ssid
                + "」，浏览器打开 http://" + AP_IP + ":8080 进「设置 → WiFi 配网」"
                + "（无人访问约 1 分钟后自动关闭并恢复原 WiFi）");
        apWatch(my);
        JSONObject o = new JSONObject();
        try {
            o.put("ok", true);
            o.put("on", true);
            o.put("ssid", ssid);
            o.put("pass", AP_PASS);
            o.put("ip", AP_IP);
            o.put("url", "http://" + AP_IP + ":8080");
            o.put("msg", "开放热点「" + ssid + "」已开启（无需密码）：手机连热点后打开 http://" + AP_IP + ":8080");
        } catch (Throwable t) {
            // ignore
        }
        return o;
    }

    private static JSONObject doHotspotOff(WifiManager wm, String why, boolean reconnect) {
        apWant = false;
        apSeq++;                      // 作废旧的 apWatch
        int st0 = apState(wm);
        boolean wasAp = st0 == 13 || st0 == 12 || st0 == 10;
        boolean ok = true;
        if (wasAp) {
            apSet(wm, null, false);
            ok = waitApState(wm, 11, 10, 9000L);
        }
        Boot.log("wifi: hotspot off (" + why + ") wasAp=" + wasAp + " ok=" + ok
                + " state=" + apStateName(apState(wm)));
        setNote((ok || !wasAp) ? "配网热点已关闭，正在恢复 WiFi…" : "关闭热点失败（看 player 日志）");
        if (ok || !wasAp) {
            restoreSta(wm, reconnect);
        }
        JSONObject o = new JSONObject();
        try {
            o.put("ok", ok || !wasAp);
            o.put("on", false);
            o.put("msg", (ok || !wasAp) ? "热点已关闭，正在恢复原 WiFi" : "关闭热点失败");
        } catch (Throwable t) {
            // ignore
        }
        return o;
    }

    /** 热点关掉后把 STA 拉回来：显式 setWifiEnabled(true) → 等 ENABLED → （可选）回连上次网络。 */
    private static void restoreSta(final WifiManager wm, final boolean reconnect) {
        Thread th = new Thread(new Runnable() {
            public void run() {
                // 开热点前是我们把 WiFi 关掉的（settings 里 wifi_on=0），这里必须显式再开回来；
                // AP 关掉后 WifiController 回到 ApStaDisabledState，收到 CMD_WIFI_TOGGLED 才会进 STA。
                try {
                    if (wm.getWifiState() != WifiManager.WIFI_STATE_ENABLED) {
                        wm.setWifiEnabled(true);
                    }
                } catch (Throwable t) {
                    // ignore
                }
                long t0 = System.currentTimeMillis();
                boolean up = false;
                while (System.currentTimeMillis() - t0 < 12000L) {
                    try {
                        Thread.sleep(400L);
                    } catch (InterruptedException e) {
                        return;
                    }
                    try {
                        int ws = wm.getWifiState();
                        if (ws == WifiManager.WIFI_STATE_ENABLED && !apEnabledNow()) {
                            up = true;
                            break;
                        }
                        if (System.currentTimeMillis() - t0 > 5000L
                                && ws == WifiManager.WIFI_STATE_DISABLED) {
                            wm.setWifiEnabled(true);       // 补一刀
                        }
                    } catch (Throwable t) {
                        // ignore
                    }
                }
                Boot.log("wifi: STA restore up=" + up);
                if (!reconnect || lastNetId < 0 || !up) {
                    return;
                }
                try {
                    Thread.sleep(3000L);
                    WifiInfo wi = wm.getConnectionInfo();
                    boolean connected = wi != null && wi.getNetworkId() >= 0
                            && wi.getSupplicantState() == SupplicantState.COMPLETED;
                    if (!connected) {
                        wm.enableNetwork(lastNetId, true);
                        wm.reconnect();
                        Boot.log("wifi: STA 恢复后手动回连 netId=" + lastNetId);
                    }
                } catch (Throwable t) {
                    // ignore
                }
            }
        }, "r1wifi-sta");
        th.setDaemon(true);
        th.start();
    }

    /** 热点 watchdog：诊断采样 + 超时自动关（见段头注释）。 */
    private static void apWatch(final int my) {
        Thread th = new Thread(new Runnable() {
            public void run() {
                boolean diagDone = false;
                while (apSeq == my && apWant) {
                    try {
                        Thread.sleep(1000L);
                    } catch (InterruptedException e) {
                        return;
                    }
                    if (apSeq != my || !apWant) {
                        return;
                    }
                    long now = System.currentTimeMillis();
                    long ran = now - apSince;
                    WifiManager wm = wm();
                    int st = wm == null ? -1 : apState(wm);
                    if (!diagDone && ran > 8000L) {
                        diagDone = true;
                        apDiag = apDiagNow();
                        Boot.log("wifi: hotspot diag: " + apDiag);
                    }
                    if (ran > 16000L && st != 13 && st != 12) {
                        // 开了十几秒还没进 enabled ⇒ 当失败处理，别把 WiFi 晾着
                        Boot.log("wifi: hotspot 未起来 state=" + apStateName(st) + " diag=" + apDiag);
                        if (wm != null) {
                            doHotspotOff(wm, "启动超时", true);
                        }
                        return;
                    }
                    boolean idle = apSeen > 0L ? (now - apSeen > AP_IDLE_MS) : (ran > AP_GRACE_MS);
                    if (ran > AP_HARD_MS || idle) {
                        Boot.log("wifi: hotspot auto-off ran=" + (ran / 1000) + "s seen="
                                + (apSeen > 0L ? ((now - apSeen) / 1000) + "s ago" : "never")
                                + " diag=" + apDiag);
                        if (wm != null) {
                            doHotspotOff(wm, ran > AP_HARD_MS ? "超过上限" : "无人访问超时", true);
                        }
                        return;
                    }
                }
            }
        }, "r1wifi-ap");
        th.setDaemon(true);
        th.start();
    }

    /** 有 HTTP 请求进来时调用：热点网段（192.168.43.x）的客户端访问会续期，防止自动关。 */
    public static void apClient(String ip) {
        if (ip == null || !ip.startsWith("192.168.43.")) {
            return;
        }
        long now = System.currentTimeMillis();
        if (apSeen == 0L || now - apSeen > 5000L) {
            Boot.log("wifi: hotspot client " + ip + (apWant ? "" : "（热点已关，忽略）"));
        }
        apSeen = now;
    }

    /** 热点客户端数（/proc/net/arp 里 wlan 口上已解析的条目）。 */
    private static int apClients() {
        int n = 0;
        try {
            java.io.BufferedReader br = new java.io.BufferedReader(
                    new java.io.FileReader("/proc/net/arp"));
            String l;
            while ((l = br.readLine()) != null) {
                String s = l.trim();
                if (s.startsWith("IP address")) {
                    continue;
                }
                String[] f = s.split("\\s+");
                if (f.length >= 6 && "0x2".equals(f[2]) && f[5].startsWith("wlan")) {
                    n++;
                }
            }
            br.close();
        } catch (Throwable t) {
            // ignore
        }
        return n;
    }

    /** 热点诊断串（排障用）：AP 状态 / wlan0 地址 / dnsmasq(udp 67) / 客户端数。 */
    private static String apDiagNow() {
        StringBuilder sb = new StringBuilder();
        try {
            WifiManager wm = wm();
            sb.append("state=").append(apStateName(wm == null ? -1 : apState(wm)));
            try {
                java.util.Enumeration<java.net.NetworkInterface> en =
                        java.net.NetworkInterface.getNetworkInterfaces();
                while (en != null && en.hasMoreElements()) {
                    java.net.NetworkInterface ni = en.nextElement();
                    if (!"wlan0".equals(ni.getName())) {
                        continue;
                    }
                    sb.append(" | wlan0 up=").append(ni.isUp());
                    StringBuilder a = new StringBuilder();
                    java.util.Enumeration<java.net.InetAddress> ia = ni.getInetAddresses();
                    while (ia.hasMoreElements()) {
                        java.net.InetAddress x = ia.nextElement();
                        if (a.length() > 0) {
                            a.append(",");
                        }
                        a.append(x.getHostAddress());
                    }
                    sb.append(" addrs=").append(a.length() == 0 ? "-" : a.toString());
                }
            } catch (Throwable t) {
                sb.append(" | netErr=").append(t);
            }
            boolean dhcp = false;
            try {
                java.io.BufferedReader br = new java.io.BufferedReader(
                        new java.io.FileReader("/proc/net/udp"));
                String l;
                while ((l = br.readLine()) != null) {
                    if (l.indexOf(":0043 ") >= 0) {
                        dhcp = true;
                        break;
                    }
                }
                br.close();
            } catch (Throwable t) {
                // ignore
            }
            sb.append(" | dhcp67=").append(dhcp ? "yes" : "no");
            sb.append(" | clients=").append(apClients());
        } catch (Throwable t) {
            sb.append(" diagErr=").append(t);
        }
        return sb.toString();
    }

    /** 读系统实际 SoftAP 配置的 SSID：device 侧长按开的热点 player 内存里没有 apSsid，
     *  必须反射 getWifiApConfiguration() 才能显示真实名字。 */
    private static String apConfigSsid(WifiManager wm) {
        try {
            if (wm != null) {
                java.lang.reflect.Method m = WifiManager.class.getMethod("getWifiApConfiguration");
                Object r = m.invoke(wm);
                if (r instanceof WifiConfiguration) {
                    String s = cleanSsid(((WifiConfiguration) r).SSID);
                    if (s != null && s.length() > 0) {
                        return s;
                    }
                }
            }
        } catch (Throwable t) {
            // ignore
        }
        return apSsid.length() > 0 ? apSsid : apSsidNow();
    }

    /** /api/wifi 的 ap 字段。 */
    public static JSONObject apStatus() {
        JSONObject o = new JSONObject();
        try {
            WifiManager wm = wm();
            int st = wm == null ? -1 : apState(wm);
            boolean on = st == 13 || st == 12 || (st < 0 && apWant);
            o.put("on", on);
            o.put("state", st);
            o.put("stateName", apStateName(st));
            o.put("ssid", apConfigSsid(wm));
            o.put("pass", AP_PASS);
            o.put("ip", AP_IP);
            o.put("url", "http://" + AP_IP + ":8080");
            o.put("since", apSince);
            o.put("seen", apSeen);
            o.put("idle", apSeen > 0L ? System.currentTimeMillis() - apSeen : -1L);
            o.put("age", apSince > 0L ? System.currentTimeMillis() - apSince : -1L);
            o.put("clients", apClients());
            if (apDiag.length() > 0) {
                o.put("diag", apDiag);
            }
        } catch (Throwable t) {
            // ignore
        }
        return o;
    }
}
