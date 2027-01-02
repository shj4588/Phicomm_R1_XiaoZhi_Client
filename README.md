# Phicomm R1 专用小智 —— V2.0.9R2 发布说明

[![license: PolyForm Noncommercial 1.0.0](https://img.shields.io/badge/license-PolyForm%20Noncommercial%201.0.0-2f6f4e)](LICENSE)
[![usage: personal / noncommercial](https://img.shields.io/badge/usage-personal%20%2F%20noncommercial-555)](NOTICE.md)

> **仅供个人非商业使用**（PolyForm Noncommercial 1.0.0）：可以自用、改、给朋友，
> **不可以**卖、不可以做收费刷机、不可以拿去做商业产品。原厂 APK 与反编译留档
> 版权不归本项目所有，详见 [NOTICE.md](NOTICE.md)。

本仓库是**源码与构建输入**，不是装机压缩包：

- 构建源码：`04-build-scripts/`（device = 寄生原厂 Pandora，player = 寄生原厂 EchoService）
- 构建好的安装包：本地构建后放在 `apps/`（`XiaoZhi_Unisound_V2.0.9R2.apk` / `XiaoZhi_EchoService_V2.0.9R2.apk`），
  该目录**不进仓库**（二进制太大），发布时作为 Release 附件上传；校验值见 `apps/md5.txt`
- 原厂包与逆向资料：`03-stock-rom/`、`02-reverse-smali/`、`05-reverse-docs/`
- 配套服务端（NAS 媒体库 / 落雪）**不在本仓库**：https://github.com/shj4588/MyXiaoZhi_MediaServer

**对应关系**：

| 包 | 产物名 | 包内版本号 | 基线（测试序列） |
|---|---|---|---|
| device（小智本体，寄生在原厂 Pandora） | `XiaoZhi_Unisound_V2.0.9R2.apk` | `XzBootstrap.VERSION = 2.0.9R2` | `v1.3.389` |
| player（Web 控制台，寄生在原厂 EchoService） | `XiaoZhi_EchoService_V2.0.9R2.apk` | `Boot.VER = pl-2.0.9R2` | `pl-1.6.220` |
| so 宿主（Opus 编解码 so，无 root 只能由系统安装器解出） | `XiaoZhi_SoHost_V2.0.1.apk` | 沿用 V2.0.1 | — |

> 升级时**按 md5 判断**，不要只看版本号字符串。

---

## ★ V2.0.9R2 相对 V2.0.9 更新了什么（2027-01-02）

V2.0.9R2 直接在 V2.0.9 分支与 V2.0.9_Release 上修订：device 基线 `v1.3.386` 升到 `v1.3.389`，
player 仍 `pl-1.6.220`（包内版本号随本次 Release 升 `2.0.9R2` / `pl-2.0.9R2`），
配套服务端 `MyXiaoZhi_MediaServer V1.7.82`：

- **手动暂停永不自动恢复**：网页 `usr_pause` / 实体顶键 / 语音 `pause|stop` 全部汇入 `noteUserPause()`，
  对话结束不再把暂停的音乐接回来；只有「音乐为小智让路」暂停才恢复（`MusicResume` 自维护在播态）
- **让路 5 秒提前接回**：唤醒即停后 5 秒内小智没开口（误唤醒/无人说话）直接接回音乐，
  不等会话空闲断开（此前沿用 26 秒等待）；真开口即撤销提前接回定时器
- **唤醒看门狗与空闲断开一致**：唤醒/握手后的无 TTS 看门狗改按 `idleWindowMs()`
  （`files/idle<N>` > `auto_disconnect` 60s > 默认 90s；单轮模式恒 90s），不再固定 25s
- **8100 落雪状态重启自更新**：服务端 V1.7.82 开机 12s 自检 + `/api/lx` 补测 + 顶栏 60s 轮询

---

## ★ 相比 V2.0.8 更新了什么

V2.0.8 的基线是 device `v1.3.375` + player `pl-1.6.171`，配套服务端 `V1.7.71`；
V2.0.9 的基线是 device `v1.3.386` + player `pl-1.6.220`，配套服务端 `V1.7.76`。

主线是**音箱自己变好用了**：Web 控制台整套皮肤系统（日/夜 + 宽屏 + 自定义配色）、
WiFi 配网与长按顶部键开配网热点、自定义上报 MAC、电台独立名单（导入 / 导出 / 纯手动）。
设备端补了唤醒词自定义、m3u8 代理、队列推送字节预算、开机补拉等一串健壮性修复。

### 一、Web 控制台皮肤系统（pl-1.6.172-216 + 服务端 V1.7.76 的 8100 端同套观感）

| # | 变化 |
|---|---|
| 1 | 日 / 夜主题一键切换，选择记 `r1_skin_theme`；日间模式逐条覆盖硬编码深色底，8100 书架封面同步浅色渐变 |
| 2 | 宽屏模式：≥901px 自动进宽屏（玻璃侧栏 + 顶栏 + 内容卡片区），`⤢ / ⤡` 可手动开关并记忆（`r1_skin_wide`），上限放宽到 1500px；窄屏圆角统一 |
| 3 | 6 套预设自定义配色（主色 / 辅色 / 背景 / 玻璃 / 文字色 8 段），玻璃与文字统一驱动 `--card` / `--tx` 变量 |
| 4 | 弹层 / 下拉 option 统一成对实色 `--popbg` / `--popfg`，按当前文字亮度自动配对深浅底，修「白底白字」；全局滚动条统一 4px 细暗条 |
| 5 | WiFi 下拉只列扫描到的附近网络 + 当前已连接，去掉「已保存」历史配置的歧义 |

### 二、WiFi 配网 + 长按顶部键开热点（pl-1.6.207-213 + device 1.3.381-383）

| # | 变化 |
|---|---|
| 1 | 8080 设置页新增 WiFi 配网：扫描附近网络、输密码连接（WPA ≥8 位）；当前连接但没扫到时插一项「（当前已连接）」 |
| 2 | **长按顶部按键约 5 秒 = 开关配网热点**：device 侧 `Hotspot.java` 自足实现（不依赖 8080 / 网络），先关 WiFi 再开**无密码热点 `Phicomm_R1_<MAC尾>`**，配网语音 + 灯闪提示；无 WiFi 环境下也能开热点配网 |
| 3 | 热点 watchdog：150s 无人连接 / 有客户端后 90s 空闲 / 上限 20min 自动关热点并恢复原 WiFi；手机连热点后直接访问 `http://192.168.43.1:8080` 配网 |
| 4 | 细节：AOSP 5.1 必须先 `setWifiEnabled(false)` 进 ApStaDisabledState 再 `setWifiApEnabled`；用无密码热点躲开系统 `softap.conf` 密码带引号的 bug；删掉「忘记该网络」（设备只存一个 WiFi，忘了会断网不回连） |

### 三、自定义上报 MAC（device 1.3.384 + pl-1.6.217）

| # | 变化 |
|---|---|
| 1 | 8080「小智服务器」卡片新增「自定义上报 MAC」：开关 + 输入框 + 随机生成（首字节本地管理位 `02`）+ 硬件 MAC 回显 |
| 2 | 启用后 OTA 的 `Device-Id` 头 / `mac_address` 字段与 WS 握手全部改用自定义 MAC（`OtaClient.deviceId()` 一处收口），保存热生效（清 token 缓存 → 重打 OTA → 重连 WS） |
| 3 | 注意：换的新 MAC 在小智服务器视为**新设备**，需重新取激活码绑定；关闭开关立即恢复真实硬件 MAC 与原绑定 |

### 四、电台独立名单：导入 / 导出 / 纯手动（device 1.3.385 / 386 + pl-1.6.218-220）

| # | 变化 |
|---|---|
| 1 | 电台列表 = 设备端自定义名单（`files/radios_local.json`）；**index.json 自带电台不再自动并入**顶掉自定义列表 |
| 2 | 电台卡片六件事：「导出 JSON / 导入 JSON（按台名合并）/ 清空列表（红色 + 确认弹窗，只清设备端不动服务端）/ 清除筛选（原「清空」消歧义）/ 从媒体库下载列表（**默认不自动下载**）/ 全部导入播放列表（原「全部电台连播」，直播流不会自动切台）」 |
| 3 | 服务端配套 V1.7.74：8100 Web 电台清单上传 / 下载 / 单条编辑（`GET /api/radios?dl=1` 原始 JSON 带注释字段；`POST` 认 `{radios:[]}`、`mode=merge`、空清单需 `force`） |

### 五、支持 m3u8（pl-1.6.207 起 / 服务端 V1.7.73 起）

- 音乐与电台都支持 m3u8 播放：HTTPS 的 m3u8 直链由 player 本机做清单代理（master/分片改写同源），
  裸 AAC 自动转 TS；网页试播是 8100（媒体服务器）的 hls.js 同源代理（`/hls?u=`），音箱端与 8100 网页端都能播。

### 五、新装设备音乐库默认关（device 1.3.385）

| # | 变化 |
|---|---|
| 1 | 新装设备（无 `files/my_music_init` 标记）自定义音乐库开关**默认关**，升级设备保留原设置，8080 可随时改 |

### 六、设备端健壮性（device 1.3.376-380）

| # | 变化 |
|---|---|
| 1 | 唤醒词自定义：`files/wake_word.txt` 为真源，反射 `NativeANTEngine.updateWakeupWord` 热更新；空闲断开 1-60 秒（连续对话子项，`files/idle<N>`） |
| 2 | m3u8 直播台走 player 本机清单改写代理（标准 TS 透传，仅裸 ADTS 才转 TS） |
| 3 | 队列推送按 **Parcel UTF-16 字节预算 600000B**（旧 UTF-8 口径在大列表上会异步 `TransactionTooLargeException`） |
| 4 | 音乐源删除 / 变更立即清库作废 + 过期索引结果丢弃；开机网络未就绪时音乐源 6s/15s/30s 自动补拉 |

### 七、版本秒出 + 服务端配套（V1.7.72-76）

| # | 变化 |
|---|---|
| 1 | 8080 页脚版本秒出（pl-1.6.200）：`/api/ver` 零阻塞缓存 + 启动即取 + 8s 轮询 |
| 2 | 服务端 V1.7.73：8100 Web 试播支持 m3u8（`hlsproxy.js` + 本地 `hls.min.js`，`/hls?u=` 同源清单改写代理，不依赖 CDN） |
| 3 | 服务端 V1.7.75：`/r/` 在线取链接入「按设备白名单的降档转码」——无损 FLAC 自动转 MP3 128k（缓存键 `online/<src>/<rid>`），转码失败自动退回直发，在线歌不再原样拉 26MB 无损 |
| 4 | 服务端 V1.7.76：8100 Web 皮肤层（极光玻璃 / 日夜 / 宽屏），与 8080 同套观感 |

### 八、已知遗留（不影响日常使用）

| 项 | 说明 |
|---|---|
| 播放列表不持久 | 设备重启 / 重装任何一个包，播放进程一起重启 ⇒ 播放列表清空 |
| 长按热点会短暂断开局域网 | 热点模式下 STA 关闭，局域网 adb / 8080 暂不可用；无人连接 150s 自动关并回连原 WiFi |
| 电台列表是纯手动 | 想用服务端的电台清单，在 8080 电台卡片点一次「从媒体库下载列表」；「清空列表」只清设备端，不动服务端 |
| 自动歌词仍可能配到翻唱 | 长按歌词 → 手动匹配可挑一份永久绑定（V2.0.8 引入，继续可用） |
| 本地库残卷 | 同名书本地只剩几集时会先按本地播，集号超范围才降级到在线 |
---

## 构建

```bash
cd 04-build-scripts/device   && bash build_rel_V209.sh    # → XiaoZhi_Unisound_V2.0.9R2.apk
cd 04-build-scripts/player   && bash build_rel_V209.sh    # → XiaoZhi_EchoService_V2.0.9R2.apk
```

发布脚本是**生成**出来的（`_gen_rel_v209.py` 读日常脚本改名、并在 javac 前临时把版本串
改成 `2.0.9` / `pl-2.0.9`，构建完立刻还原）；源码树永远停在测试序列
（`XzBootstrap.VERSION = 1.3.370`、`Boot.VER = pl-1.6.220`），两条线不会串。
工具链放 `04-build-scripts/tools/`（或 `R1_TOOLS=<目录>`），详见 `04-build-scripts/环境说明.md`。

## 安装 / 升级

> 完整图文步骤（装 APK、落雪、MyXiaoZhi_MediaServer、各端配置、语音工具全表、排错）见
> **[安装使用说明_通用版.md](安装使用说明_通用版.md)**；服务端单独维护在
> https://github.com/shj4588/MyXiaoZhi_MediaServer 。

1. 音箱固件必须是 **3448**，与电脑同一网络、已开 adb 网络调试。
2. 装两个包（覆盖安装，收藏、闹钟、「我的节目」与设置都保留）：
   `XiaoZhi_Unisound_V2.0.9R2.apk` → `com.phicomm.speaker.device`；
   `XiaoZhi_EchoService_V2.0.9R2.apk` → `com.phicomm.speaker.player`；
   首次装还需 `XiaoZhi_SoHost_V2.0.1.apk`（Opus so 只能由系统安装器解出）。
3. 浏览器打开 `http://<音箱IP>:8080/` → 顶部「激活」卡片取 6 位激活码 → 到小智服务端绑定。

**升级提示**

- 装完 device 包，播放列表会清空（见「已知遗留」），收藏、闹钟、「我的节目」不受影响。
- 从 V2.0.9 及更早升级，浏览器可能还压着旧页面（旧版给了 10 分钟强缓存）：
  等顶部「页面已过时」横幅出现点一下，或手动刷新一次。
- 本地有声书库要服务端 ≥ v1.2.1（`/api/abl/*`）；V2.0.9 的本地内容按需分页 / 设备端 light 模式建议配
  MyXiaoZhi_MediaServer ≥ V1.7.71（老服务端不认 light ⇒ 照旧整表载入，功能正常）。

## 语音控制：MCP 工具全表（37 个）

R1 作为 MCP 端点注册到小智服务端，工具分四组前缀：`self.r1player.*`（播放，28 个）、
`self.r1light.*`（灯，2 个）、`self.r1alarm.*`（闹钟，6 个）、`self.r1session.*`（会话，1 个）。

两条使用前提：

- 服务端**只在连接握手时拉一次**工具表。改过设置里的「自定义音乐库」开关后，要重新唤醒
  （说一句「小智小智」）或点控制台「重启小智」，新表才生效。
- 关掉「自定义音乐库」开关 ⇒ 只下发 9 个（灯 2 + 闹钟 6 + 退下 1），音乐工具全部消失。

### 1. 播放 `self.r1player.*`（28 个）

| 工具 | 语音示例 | 参数 / 说明 |
|---|---|---|
| `play_song` | 「播放晴天」「我想听周杰伦的晴天」 | `title`：歌手+歌名一起给更准；本地没有就自动在线搜 |
| `play_artist` | 「放周杰伦的歌」「来三首邓丽君」 | `artist`、`count`（不传 = 一直连播） |
| `play_index` | 「放第 8 首」 | `index`：**曲库**里的第 N 首（从 1 开始） |
| `play_at` | 「跳到列表第 3 首」 | `index`：**当前播放列表**里的第 N 首 |
| `search` | 「库里有没有邓丽君」「有哪些歌手」 | `keyword`：只查不播 |
| `list` | 「曲库里都有什么」 | 无参：本地曲库概况（歌手/数量） |
| `random` | 「来点音乐」「随机放 5 首」 | `count`：不传 = 整库随机一直放 |
| `random_online` | 「随机播放在线音乐」「换一批」 | `count`：默认 100，每次换一批新的 |
| `pause` / `play` / `stop` | 「暂停」「继续」「停止」 | 无参；`play` = 从暂停处续播 |
| `next` / `prev` | 「下一首」「上一首」 | 无参；播有声书时 `next` 也按「下一集」处理 |
| `volume` | 「音量调到 50」「声音大点」 | `level`：0-100 |
| `play_radio` | 「播放先锋898」「第三个电台」 | `name` 或 `index` |
| `play_radio_all` | 「所有电台都放一遍」 | `name` / `index` 可选，不传 = 全部 |
| `play_url` | 「放这个链接 https://…」 | `url`：只播用户明确给出的完整地址 |
| `status` | 「现在放的什么歌」「在放吗」 | 无参：本地记录 + DLNA 状态 + **进度（已播到/共/还剩）** |
| `seek_play` | 「这集还剩多久」「快进 30 秒」「跳到第 12 分钟」 | `sec` 绝对秒 / `delta` 相对秒 / **都不传 = 只查进度**（详见下表） |
| `fav_add` / `fav_del` | 「收藏这首歌」「取消收藏」 | `title`/`artist` 可空 = 对当前在放这首操作 |
| `play_fav` | 「播放我喜欢的歌」 | 无参：播放收藏列表 |
| `ab_search` | 「有没有三体的有声书」 | `keyword`、`narrator`（主播，可选） |
| `ab_play` | 「放三体」「听凡人修仙传」 | `book`、`ep`（集号，**不传 = 接着上次听到的那一集**；从没听过的书才从第 1 集起）、`narrator`；**合集子书可点名**（说「黑暗森林」就播那一部） |
| `ab_next` / `ab_prev` | 「下一集」「上一集」 | 无参：只在有声书语境生效 |
| `ab_resume` | 「继续听上次那本」 | `book` 可空 = 用上次那本；查找顺序 **本地库 → 缓存 → 在线 → 最近集** |
| `prog_addcur` | 「收藏这本书」 | 无参；**toggle** 语义，再调一次即移出「我的节目」 |

**`seek_play` 参数语义**（与 AlphaPi STEM 固件的 `self.stem.seek_play` 一致）

| 调用 | 含义 |
|---|---|
| 不传参数 | 只查：「已播到 7:05，共 14:07，还剩 7:02」 |
| `sec=720` | 跳到绝对 720 秒（第 12 分钟） |
| `delta=30` / `delta=-120` | 快进 30 秒 / 后退 2 分钟 |
| 直播流 | **`durMs<=0` 一律拒绝**并说明原因（电台 `liveStream` 起播瞬间是 false，不能靠它判） |
| 越界 | 钳到片尾前 2 秒，避免拖到结尾直接跳下一集 |

### 2. 灯光 `self.r1light.*`（2 个）

| 工具 | 语音示例 | 参数 |
|---|---|---|
| `ambient` | 「开氛围灯」「调成蓝色」「亮一点」「渐变快点」「关掉氛围灯」 | `on`(on/off)、`mode`(0 官方 / 1 七彩旋转 / 2 七彩 / 3 七彩旋转1 / 4 单色)、`luma`(1-200)、`chroma`(0-100)、`color`(单色模式用) |
| `night` | 「开夜灯」「夜灯只开下面的灯」「夜灯调成暖橙色」「关掉夜灯」 | `on`、`top`(顶部拾音灯)、`amb`(底部氛围灯)、`color`、`luma`(0-100，默认 30)；夜灯期间唤醒/播报灯全部停用 |

### 3. 闹钟 `self.r1alarm.*`（6 个）

| 工具 | 语音示例 | 参数 |
|---|---|---|
| `add` | 「每天早上七点叫我」「周一到周五七点半」「明天七点叫我」 | `hour`、`minute`、`repeat`(once/daily/weekly)、`days`(1-7，可 `1-5`)、`date`(2026-10-27)、`label`；默认随机播一首歌当铃，响铃音量独立、事后自动还原 |
| `list` | 「我有哪些闹钟」 | 无参 |
| `toggle` | 「把七点的闹钟停用」（以后都不响） | `index` 或 `hour`/`minute` 定位；`enabled`(on/off，不传 = 翻转) |
| `dismiss` | 「把七点的闹钟关掉别响了」（**正在响时**） | 只关这一次，明天照响 |
| `del` | 「把七点的闹钟删了」 | `index` 或 `hour`/`minute` |
| `vol` | 「闹钟音量调到 60」 | `v`：20-100，不传 = 只查 |

> 「关闭 / 停用 / 删除」是三件事：响铃中喊「关闭」= `dismiss`（这次别响）、「停用」= `toggle`（以后不响）、
> 「删除」= `del`（彻底没了）。

### 4. 会话 `self.r1session.*`（1 个）

| 工具 | 语音示例 | 行为 |
|---|---|---|
| `quit` | 「退下」「别说了」「安静」「下线」「再见」「不用你了」 | 结束本轮会话：停麦、退出聆听、断连、熄拾音灯，等下次唤醒词。**不要**用 `pause`/`stop` 代替。云端不一定把「退下」映射到工具，本地同时保留了高置信度短语的兜底退出 |

> 同一套入口网页/脚本也能调（便于排查，不用对着音箱喊）：
> `http://<音箱IP>:8080/api/act?op=<工具名>&<参数键>=<值>`，例如
> `/api/act?op=seek_play&sec=300`、`/api/act?op=progress`、`/api/act?op=ab_play&book=三体&ep=2`。
> 中文参数记得 URL 编码。

---

## 项目地址

https://github.com/shj4588/Phicomm_R1_XiaoZhi_Client

配套服务端（媒体库）：https://github.com/shj4588/MyXiaoZhi_MediaServer

---

## 许可

本项目采用 **[PolyForm Noncommercial 1.0.0](LICENSE)**（非商业许可）。

**允许**：自己刷机使用、读源码、改代码、修 bug、给朋友刷、提 PR。
**不允许**：任何商业用途 —— 卖刷好的机器、收费刷机服务、内置进商业产品；
企业或机构内部使用也算商业用途，需另行授权。

### 为什么不用 MIT / AGPL

| 许可 | 挡得住「有人拿这个包刷好机器去卖」吗 |
|---|---|
| MIT / Apache-2.0 | ❌ 完全挡不住 |
| AGPL-3.0 | ❌ 挡不住。他只要附上源码，卖机器完全合法 —— AGPL 只挡「闭源分发」，不挡商业 |
| **PolyForm Noncommercial 1.0.0** | ✅ 商业用途本身就不在授权范围内 |

代价也说清楚：它不是 OSI 认可的开源许可，GitHub 侧栏不会显示徽标（识别为 Other）；
与 GPL / AGPL 不兼容，不能被 GPL 项目合并；想商用必须单独取得授权。

### 范围

- ✅ **本许可覆盖**：`04-build-scripts/` 的构建脚本、补丁脚本、Janus 拼包脚本，
  以及 `cn.workbuddy.r1client` / `cn.workbuddy.r1web` 的 Java 源码与本文档
- ❌ **不覆盖**：`03-stock-rom/`、`02-reverse-smali/`、`05-reverse-docs/` 里的原厂代码与产物
  （版权归斐讯 / 云知声，本项目不主张也不授予任何权利），以及 `javacp/`、`libr1opus.so`
  等第三方组件（各自保留原许可）

第三方组件许可（OkHttp / Okio / Kotlin stdlib / sherpa-onnx = Apache-2.0，
JSON-java = JSON License，libopus = BSD-3-Clause）与上述范围声明见 [NOTICE.md](NOTICE.md)。
**分发自己构建的 APK 时请一并附带该文件**，这是 Apache-2.0 与 BSD-3-Clause 的要求。

### 免责

本项目用 Janus（CVE-2017-13156）签名绕过，让自有代码跑进原厂包的 `platform_app` 域以取得
四麦阵列 HAL。**只用于你本人拥有的设备**，刷机风险自负；不含任何音乐/有声书资源，
也不用于规避付费内容或他人设备的授权校验。
