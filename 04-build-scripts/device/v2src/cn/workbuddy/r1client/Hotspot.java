package cn.workbuddy.r1client;

import android.content.Context;
import android.net.wifi.WifiConfiguration;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.util.Log;

import java.io.BufferedReader;
import java.io.FileReader;

/**
 * v1.3.383：顶部按键长按的「配网热点」（SoftAP），完全在 device 进程内自足实现。
 *
 * <p>为什么不放 player 8080：无 WiFi 连接时 player 8080 可能不可达 / 进程还没起，
 * 长按就完全静默。原厂长按链（LongClickProcessor.startConnectNet → NetworkConfigOutputEvent
 * + PhicommXController IPC → netctl）也已被我们顶替包覆盖失效。所以这里直接反射
 * {@code WifiManager.setWifiApEnabled}，与网络、player 完全解耦。</p>
 *
 * <p>热点：沿用系统原厂 SSID {@code Phicomm_R1_CD6B}、开放网络无密码（5.1 WifiApConfigStore 写
 * softap.conf 时 preSharedKey 带引号会导致 WPA2 密码错误）、网关 {@code 192.168.43.1}。
 * player 的 WebSrv 绑 0.0.0.0:8080 ⇒ 手机连上热点后打开
 * {@code http://192.168.43.1:8080} 即为我们的 Web 配网页。</p>
 *
 * <p>★ Android 5.1 铁律：WifiController 只在 {@code ApStaDisabledState}（WiFi 关着）处理
 * {@code CMD_SET_AP}；WiFi 开着时调 setWifiApEnabled 会「返回成功但没反应」。
 * 故必须先 {@code setWifiEnabled(false)} 等 {@code WIFI_STATE_DISABLED} 再开 AP；
 * AP 起来后立刻 {@code setWifiEnabled(true)} 把 settings 的 wifi_on 写回 1（防重启锁死），
 * 关热点后也必须显式 {@code setWifiEnabled(true)} 才会回到 STA。</p>
 */
public final class Hotspot {

    private static final String TAG = "R1Hotspot";
    public static final String AP_IP = "192.168.43.1";

    /** 首次开启后无人连的宽限 / 有客户端后的空闲超时 / 硬上限。 */
    private static final long AP_GRACE_MS = 150000L;
    private static final long AP_IDLE_MS = 90000L;
    private static final long AP_HARD_MS = 1200000L;

    private static volatile Context app;
    private static volatile boolean want = false;
    private static volatile long since = 0L;
    private static volatile long seen = 0L;
    private static volatile int seq = 0;
    private static volatile int lastNetId = -1;
    private static volatile String ssidNow = "";

    private Hotspot() {
    }

    public static void attach(Context c) {
        try {
            app = c == null ? null : c.getApplicationContext();
        } catch (Throwable t) {
            // ignore
        }
    }

    public static String ssidNow() {
        return ssidNow;
    }

    private static WifiManager wm(Context c) {
        try {
            return (WifiManager) c.getSystemService(Context.WIFI_SERVICE);
        } catch (Throwable t) {
            return null;
        }
    }

    /** 返回 true = 现在热点已开；false = 现在热点已关。 */
    public static boolean toggle(Context c) {
        if (c == null) {
            return false;
        }
        WifiManager wm = wm(c);
        if (wm == null) {
            Log.w(TAG, "toggle: 取不到 WifiManager");
            return false;
        }
        int st = apState(wm);
        return (st == 12 || st == 13 || (st < 0 && want)) ? turnOff(wm, true) : turnOn(c, wm);
    }

    /** 供设置页/外部查询实际热点状态。 */
    public static boolean isOn(Context c) {
        WifiManager wm = wm(c);
        if (wm == null) {
            return false;
        }
        int st = apState(wm);
        return st == 12 || st == 13 || (st < 0 && want);
    }

    private static boolean turnOn(Context c, WifiManager wm) {
        rememberSta(wm);
        String ssid = ssidOf(wm);
        WifiConfiguration cfg = apConfig(ssid);
        try {
            if (wm.getWifiState() != WifiManager.WIFI_STATE_DISABLED) {
                wm.setWifiEnabled(false);
                boolean off = waitWifiState(wm, WifiManager.WIFI_STATE_DISABLED, 9000L);
                Log.i(TAG, "turnOn: pre wifi-off=" + off + " state=" + wm.getWifiState());
                if (!off) {
                    return false;
                }
                sleep(600L);
            }
            /* 同步写持久 AP 配置：否则 getWifiApConfiguration() 仍是原厂默认
               Phicomm_R1_CD6B，而实际广播的是 R1-CD6B，8080 页面会显示错名字。 */
            try {
                java.lang.reflect.Method mc = WifiManager.class.getMethod(
                        "setWifiApConfiguration", WifiConfiguration.class);
                mc.invoke(wm, cfg);
            } catch (Throwable t) {
                Log.w(TAG, "setWifiApConfiguration 失败（不影响开热点）: " + t);
            }
            boolean sent = apSet(wm, cfg, true);
            boolean up = sent && waitApState(wm, 12, 13, 12000L);
            int st = apState(wm);
            Log.i(TAG, "turnOn: ssid=" + ssid + " sent=" + sent + " up=" + up + " state=" + st);
            if (!sent || !up || st == 14) {
                apSet(wm, null, false);
                restoreSta(wm);
                return false;
            }
            /* settings 里 wifi_on 写回 1：此刻 ApEnabledState 会忽略这条 CMD_WIFI_TOGGLED，
               但重启 / 进程崩了之后开机 WiFi 仍是「开」，不会锁在离线态。 */
            try {
                wm.setWifiEnabled(true);
            } catch (Throwable t) {
                // ignore
            }
            want = true;
            ssidNow = ssid;
            since = System.currentTimeMillis();
            seen = 0L;
            final int my = ++seq;
            watch(my);
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "turnOn 失败: " + t);
            try {
                apSet(wm, null, false);
            } catch (Throwable t2) {
                // ignore
            }
            restoreSta(wm);
            return false;
        }
    }

    private static boolean turnOff(WifiManager wm, boolean reconnect) {
        want = false;
        seq++;
        int st0 = apState(wm);
        boolean ok = apSet(wm, null, false);
        if (st0 == 12 || st0 == 13) {
            waitApState(wm, 10, 11, 8000L);
        }
        Log.i(TAG, "turnOff: wasAp=" + (st0 == 12 || st0 == 13) + " ok=" + ok
                + " state=" + apState(wm));
        if (reconnect) {
            restoreSta(wm);
        }
        return ok || !(st0 == 12 || st0 == 13);
    }

    /** 关热点后把 STA 拉回来：显式开 WiFi；若没自动回连上次网络就手动 enable。 */
    private static void restoreSta(final WifiManager wm) {
        Thread th = new Thread(new Runnable() {
            public void run() {
                long t0 = System.currentTimeMillis();
                boolean up = false;
                while (System.currentTimeMillis() - t0 < 9000L) {
                    sleep(500L);
                    try {
                        if (wm.getWifiState() == WifiManager.WIFI_STATE_ENABLED && !isAp(wm)) {
                            up = true;
                            break;
                        }
                    } catch (Throwable t) {
                        // ignore
                    }
                }
                if (!up) {
                    try {
                        wm.setWifiEnabled(true);
                    } catch (Throwable t) {
                        // ignore
                    }
                }
                int nid = lastNetId;
                if (nid < 0) {
                    return;
                }
                sleep(3000L);
                try {
                    WifiInfo wi = wm.getConnectionInfo();
                    if (wi == null || wi.getNetworkId() < 0) {
                        wm.enableNetwork(nid, true);
                        wm.reconnect();
                        Log.i(TAG, "restoreSta: 手动回连 netId=" + nid);
                    }
                } catch (Throwable t) {
                    // ignore
                }
            }
        }, "r1hs-sta");
        th.setDaemon(true);
        th.start();
    }

    /** 看 /proc/net/arp 是否有 192.168.43.x 的客户端，有就给热点续期。 */
    private static boolean hasClient() {
        try {
            BufferedReader br = new BufferedReader(new FileReader("/proc/net/arp"));
            String line;
            while ((line = br.readLine()) != null) {
                if (line.startsWith(AP_IP.substring(0, AP_IP.lastIndexOf('.') + 1))) {
                    br.close();
                    return true;
                }
            }
            br.close();
        } catch (Throwable t) {
            // ignore
        }
        return false;
    }

    /** 无人访问自动关：150s 没人连 / 有客户端后 90s 无访问 / 上限 20min，防锁死。 */
    private static void watch(final int my) {
        Thread th = new Thread(new Runnable() {
            public void run() {
                while (seq == my && want) {
                    sleep(2000L);
                    if (seq != my || !want) {
                        return;
                    }
                    long now = System.currentTimeMillis();
                    if (hasClient()) {
                        seen = now;
                    }
                    WifiManager wm = wm(app);
                    long ran = now - since;
                    boolean idle = seen > 0L ? (now - seen > AP_IDLE_MS) : (ran > AP_GRACE_MS);
                    if (ran > AP_HARD_MS || idle) {
                        Log.i(TAG, "watch: auto-off ran=" + (ran / 1000) + "s seen="
                                + (seen > 0L ? ((now - seen) / 1000) + "s ago" : "never"));
                        if (wm != null) {
                            turnOff(wm, true);
                        }
                        return;
                    }
                }
            }
        }, "r1hs-watch");
        th.setDaemon(true);
        th.start();
    }

    private static void rememberSta(WifiManager wm) {
        try {
            WifiInfo wi = wm.getConnectionInfo();
            if (wi != null && wi.getNetworkId() >= 0) {
                lastNetId = wi.getNetworkId();
            }
        } catch (Throwable t) {
            // ignore
        }
    }

    private static boolean isAp(WifiManager wm) {
        int st = apState(wm);
        return st == 12 || st == 13;
    }

    /** 开放网络（KeyMgmt.NONE），无密码。 */
    private static WifiConfiguration apConfig(String ssid) {
        WifiConfiguration c = new WifiConfiguration();
        c.SSID = "\"" + ssid + "\"";
        c.allowedKeyManagement.set(WifiConfiguration.KeyMgmt.NONE);
        c.allowedAuthAlgorithms.set(WifiConfiguration.AuthAlgorithm.OPEN);
        return c;
    }

    /** 沿用系统原厂 SoftAP 配置的 SSID（Phicomm_R1_CD6B），不另起 R1-XXXX。
     *  配置本身仍用开放网络无密码（见 apConfig），并同步写回持久配置。 */
    private static String ssidOf(WifiManager wm) {
        try {
            java.lang.reflect.Method m = WifiManager.class.getMethod("getWifiApConfiguration");
            Object r = m.invoke(wm);
            if (r instanceof WifiConfiguration) {
                String s = ((WifiConfiguration) r).SSID;
                if (s != null) {
                    s = s.replace("\"", "").trim();
                    if (s.length() > 0) {
                        return s;
                    }
                }
            }
        } catch (Throwable t) {
            // ignore
        }
        return "Phicomm_R1_CD6B";
    }

    private static boolean apSet(WifiManager wm, WifiConfiguration cfg, boolean on) {
        try {
            java.lang.reflect.Method m = WifiManager.class.getMethod(
                    "setWifiApEnabled", WifiConfiguration.class, boolean.class);
            m.invoke(wm, cfg, Boolean.valueOf(on));
            return true;        // 5.1 是 void，异步生效
        } catch (Throwable t) {
            Log.w(TAG, "setWifiApEnabled 反射失败: " + t);
            return false;
        }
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

    private static boolean waitWifiState(WifiManager wm, int wantState, long ms) {
        long t0 = System.currentTimeMillis();
        while (System.currentTimeMillis() - t0 < ms) {
            try {
                if (wm.getWifiState() == wantState) {
                    return true;
                }
            } catch (Throwable t) {
                // ignore
            }
            sleep(300L);
        }
        try {
            return wm.getWifiState() == wantState;
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean waitApState(WifiManager wm, int s1, int s2, long ms) {
        long t0 = System.currentTimeMillis();
        while (System.currentTimeMillis() - t0 < ms) {
            int st = apState(wm);
            if (st == s1 || st == s2) {
                return true;
            }
            if (st == 14) {
                return false;
            }
            sleep(400L);
        }
        int st = apState(wm);
        return st == s1 || st == s2;
    }

    private static void sleep(long ms) {
        try {
            Thread.sleep(ms);
        } catch (InterruptedException e) {
            // ignore
        }
    }
}
