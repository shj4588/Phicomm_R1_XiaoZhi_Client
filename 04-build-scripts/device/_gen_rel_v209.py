#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""由 build_v205.sh 生成 release 构建脚本 build_rel_V209.sh（device 侧）。

与 _gen_rel_v208.py 同构，只改五处：
  1. 头部说明：基线换成 v1.3.391（2027-01-02 测试线末端）；
  2. 产物名 xiaozhi_Unisound_v205.apk -> XiaoZhi_Unisound_V2.0.9R2.apk；
  3. javac 之前注入 VERSION=2.0.9R2，janus 构建完之后还原源码树；
  4. ★ 自检里 10 处硬编码 '版本 1.3.391', 'VERSION = "1.3.391"'
     同步改成 '版本 2.0.9R2', 'VERSION = "2.0.9R2"'（注入在静态自检之前，不换会挂）；
  5. 结尾提示语换成 V2.0.9R2 的要点。

★ 2027-01-02：V2.0.9R2（基线 v1.3.391），相对 V2.0.9（v1.3.386）新增：
  手动暂停（网页/实体键/语音 pause|stop）永不自动恢复、让路后 5s 无 TTS 提前接回、
  唤醒/握手无 TTS 看门狗与空闲断开时间一致；连续对话关单轮唤醒 5s 封顶、
  空闲自动断开关优先于空闲断开时长；语音点播起播保护（PREPARING 态不下发 pause，
  防 MediaPlayer -38 摧毁队列）+ 补踢排除 TTS 静音尾流。配套 player pl-2.0.9R2、服务端 V1.7.82。
  V2.0.9（基线 v1.3.386，相对 V2.0.8 v1.3.375）原有：唤醒词自定义+空闲断开、
  m3u8 走 player 代理、队列推送 Parcel UTF-16 字节预算、音乐源删除即时失效、
  开机音乐源自动重试、长按顶部键开关配网热点、自定义 MAC 上报、
  独立电台 JSON（导入/导出/清空/手动从媒体库下载）+ 纯手动模型、
  新装设备自定义音乐库默认关。配套服务端 V1.7.76。
"""
import io

s = io.open('build_v205.sh', encoding='utf-8').read()

HEAD = """#!/bin/bash
# =============================================================================
#  jp2 RELEASE V2.0.9R2 —— 与测试版(1.3.x)分开的第二条版本序列。
#
#  基线 = 测试版 v1.3.391，相对 V2.0.8（v1.3.375）的变化（2026-12-13 ~ 2027-01-02）：
#
#   一、唤醒词自定义 + 空闲断开（v1.3.376）
#    · USC_KWS_ONLY：唤醒词真源 files/wake_word.txt，NativeANTEngine.updateWakeupWord
#      反射热更新；空闲断开 files/idle<N> 1~60s（连续对话子项）
#
#   二、m3u8 / 队列 / 音乐源健壮性（v1.3.377~380）
#    · 377：m3u8 走 player 本机清单改写代理（/r/m3u8?u=，标准 TS 透传 + 裸 ADTS 转 TS）
#    · 378：队列推送按 Parcel UTF-16 字节预算 600000B（旧 UTF-8 700000B 会异步
#      TransactionTooLargeException）
#    · 379：音乐源删除/变更立即清库作废 + 过期索引结果丢弃
#    · 380：开机网络未就绪（ENETUNREACH）时音乐源 6s/15s/30s 自动补拉
#
#   三、长按顶部键 = 开关配网热点（v1.3.381~383）
#    · smali 钩 PhicommKeyEventController.onLongClickEvent → TopKey.onLongClick(keyProxy)
#      → Hotspot.toggle()：先关 WiFi 再开开放热点 Phicomm_R1_<MAC尾>，语音+灯提示，
#      watchdog 150s/90s/20min 自动关并恢复 STA，不依赖 8080/网络
#
#   四、自定义 MAC 上报（v1.3.384）
#    · files/custom_mac 一行 MAC，OtaClient.deviceId() 优先（OTA 头/body + WS 握手同源）；
#      /api/set customMac 热生效（清缓存→重 OTA→重连 WS）
#
#   五、独立电台名单（v1.3.385/386）+ 新装音乐库默认关
#    · files/radios_local.json 自定义电台：WebConsole /api/radios 全套
#      （GET/ export/ import?merge=1/ clear），player 8080 代理 + 「从媒体库下载列表」手动拉
#    · 电台列表=自定义名单（纯手动）：index.json 自带电台不再自动并入顶掉自定义列表
#    · 新装设备自定义音乐库开关默认关（files/my_music_init 标记区分新装/升级）
#
#   六、V2.0.9R2 修订（v1.3.387-391，2027-01-02）
#    · 387/388：手动暂停（网页 usr_pause / 实体键 / 语音 pause|stop）永不自动恢复；
#      只有「音乐为小智让路」暂停才接回；让路后 5s 无 TTS 首帧直接接回
#    · 389：唤醒/握手后的无 TTS 看门狗与空闲断开时间 idleWindowMs() 一致，
#      不再固定 25s（用户设 idleSec=5 时约 23s 才断开的问题）
#    · 390：连续对话关（单轮）⇒ 唤醒无话最长 5s 超时断开；空闲自动断开关关 ⇒
#      90s 且使「空闲断开时长 files/idle<N>」失效（关开关优先于时长设置）
#    · 391：语音点播起播保护 —— 推新队列 2500ms 保护窗内不下发 pause（防
#      MediaPlayer PREPARING 态 pause 触发 error(-38) 摧毁队列）；补踢等待 TTS
#      静音续播尾流让出，不再误判「已在出声」
#
#  仅在用户明确要求出 release 时才执行本脚本。
#
#  ★ 版本号策略：
#      release 序列 2.0.x   <- 只有本脚本产出，产物名 XiaoZhi_Unisound_V2.0.9R2.apk
#      测试序列   1.3.x     <- 日常迭代（build_v205.sh 等），只在开发目录流转
#    本脚本在 javac 之前把 XzBootstrap.VERSION 临时改成 2.0.9R2，
#    janus 构建完立刻还原 —— 源码树永远回到测试序列，两条线不会串。
# =============================================================================
"""
if s.startswith('#!'):
    s = HEAD + s.split('\n', 1)[1]
else:
    s = HEAD + s

n = s.count('xiaozhi_Unisound_v205')
assert n >= 4, 'out name count %d' % n
s = s.replace('xiaozhi_Unisound_v205', 'XiaoZhi_Unisound_V2.0.9R2')
print('产物改名处数:', n)

MARK = 'echo "== [1/6] javac =='
assert MARK in s, 'javac anchor'
BS = chr(92) + 'n'          # 让内层 python 源码里是 \\n
INJ = (
    'echo "== [0.9/6] RELEASE 版本号注入：VERSION -> 2.0.9R2 =="\n'
    '"$PY" - <<\'INJEOF\'\n'
    'import io, os, re\n'
    'p = \'v2src/cn/workbuddy/r1client/XzBootstrap.java\'\n'
    'src = io.open(p, encoding=\'utf-8\').read()\n'
    'if os.path.exists(\'_VERSION_dev.bak\'):\n'
    '    print(\'  [warn] 已有 _VERSION_dev.bak（上次构建没走到还原），沿用旧备份、不覆盖\')\n'
    'else:\n'
    '    io.open(\'_VERSION_dev.bak\', \'w\', encoding=\'utf-8\', newline=' + "'" + BS + "'" + ').write(src)\n'
    's = re.sub(r\'public static final String VERSION = "[^"]*"\',\n'
    '           \'public static final String VERSION = "2.0.9R2"\', src)\n'
    'assert \'VERSION = "2.0.9R2"\' in s, \'release 版本注入失败\'\n'
    'io.open(p, \'w\', encoding=\'utf-8\', newline=' + "'" + BS + "'" + ').write(s)\n'
    'print(\'  VERSION -> 2.0.9R2  (release 序列；测试序列 1.3.x 保留在源码树)\')\n'
    'INJEOF\n\n'
)
s = s.replace(MARK, INJ + MARK, 1)

# ★ release 版本注入发生在静态自检之前：自检里硬编码的测试序列版本串必须同步换掉
OLD = '\'版本 1.3.391\', \'VERSION = "1.3.391"\''
NEW = '\'版本 2.0.9R2\', \'VERSION = "2.0.9R2"\''
c = s.count(OLD)
assert c == 10, '自检版本串处数 %d' % c
s = s.replace(OLD, NEW)
print('自检版本串同步:', c, '处')

s = s.rstrip('\n') + (
    '\n\necho "== [7/6] 源码树版本号还原（回到测试序列 1.3.x） =="\n'
    '"$PY" - <<\'RSTEOF\'\n'
    'import io, os\n'
    'p = \'v2src/cn/workbuddy/r1client/XzBootstrap.java\'\n'
    "io.open(p, 'w', encoding='utf-8', newline='" + BS + "').write(\n"
    "    io.open('_VERSION_dev.bak', encoding='utf-8').read())\n"
    'os.remove(\'_VERSION_dev.bak\')\n'
    'print(\'  源码树 VERSION 已还原为测试序列\')\n'
    'RSTEOF\n\n'
    'echo "RELEASE DONE: XiaoZhi_Unisound_V2.0.9R2.apk"\n'
    'echo "  R2 新增：手动暂停永不自动恢复、5s 提前接回、唤醒看门狗同空闲、单轮 5s 封顶、"\n'
    'echo "  空闲自动断开关优先、语音点播起播保护（防 -38 摧毁队列）"\n'
    'echo "  V2.0.9 原有：唤醒词自定义+空闲断开、m3u8 代理、配网热点、自定义 MAC、"\n'
    'echo "  独立电台 JSON + 新装音乐库默认关"\n'
)

io.open('build_rel_V209.sh', 'w', encoding='utf-8', newline='\n').write(s)
print('written build_rel_V209.sh')
