#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""由 build_pv81.sh 生成 player release 构建脚本 build_rel_V209.sh。

与 _gen_rel_v208.py 同构，只改五处：
  1. 头部说明：基线换成 pl-1.6.221（2027-01-02 测试线末端）；
  2. 中间产物编号 V: pv81 -> pv209；
  3. 产物名 xiaozhi_EchoService_pv81.apk -> XiaoZhi_EchoService_V2.0.9R2.apk；
  4. javac 之前把 Boot.VER 注入成 pl-2.0.9R2，构建完立刻还原源码树；
  5. ★ 静态自检里 2 处硬编码 Boot.java 版本串（单引号/双引号 label 各一）
     同步改成 pl-2.0.9R2（注入在自检之前，不换会挂）。

★ 2027-01-02：V2.0.9R2（基线 pl-1.6.221），相对 V2.0.8（pl-1.6.171）新增：
  Web 皮肤系统（日夜/宽屏/6 预设配色/弹层成对实色/全局细滚动条）、WiFi 配网 +
  长按热点引导、自定义上报 MAC UI、/api/ver 版本秒出、电台卡片
  （导出/导入/清空列表/清除筛选/全部导入播放列表/从媒体库下载列表）；
  pl-1.6.221：空闲设置两级父项置灰（连续对话 → 空闲自动断开 → 空闲断开时长），
  开关关时长度项置灰，文案与 device 优先级一致。
"""
import io

s = io.open('build_pv81.sh', encoding='utf-8').read()

HEAD = """#!/bin/bash
# =============================================================================
#  jp2-player RELEASE V2.0.9R2 —— 与测试版(pl-1.6.x)分开的第二条版本序列。
#
#  基线 = 测试版 pl-1.6.221，相对 V2.0.8（pl-1.6.171）的变化（2026-12-13 ~ 2027-01-02）：
#    · Web 皮肤系统（pl-1.6.172~206）：日/夜切换 + 宽屏玻璃布局（≥901px 自动，⤢/⤡ 手动）
#      + 6 预设自定义配色（主/辅色+背景+玻璃+文字色）+ 弹层 --popbg/--popfg 成对实色
#      （按文字亮度自动配对，修白底白字）+ 全局 4px 细滚动条；WiFi 下拉只列扫描网络
#    · WiFi 配网（pl-1.6.207~214）：/api/wifi 扫描/连接、设置页卡片；配网热点改长按引导
#    · /api/ver 版本秒出（pl-1.6.200）：/ 直出 player 版本、零阻塞缓存 + 8s 轮询
#    · 自定义上报 MAC（pl-1.6.217）：开关/输入/随机生成/硬件 MAC 回显，配合 device 1.3.384
#    · 电台卡片（pl-1.6.218~220）：导出 JSON / 导入 JSON / 清空列表（只清设备端、
#      走确认弹窗）/ 清除筛选（原「清空」消歧义）/ 全部导入播放列表（原「全部电台连播」）/
#      从媒体库下载列表（默认不自动下载，电台列表=设备端自定义名单纯手动模型）
#    · 空闲设置两级置灰（pl-1.6.221）：连续对话 → 空闲自动断开 → 空闲断开时长，
#      关开关时长项置灰，文案与 device idleWindowMs() 优先级一致
#  仅在用户明确要求出 release 时才执行本脚本。
#
#  ★ 版本号策略：
#      release 序列 pl-2.0.x   <- 只有本脚本产出，产物名 XiaoZhi_EchoService_V2.0.9R2.apk
#      测试序列   pl-1.6.x     <- 日常迭代（build_pv81.sh 等），只在开发目录流转
#    本脚本在 javac 之前把 Boot.VER 临时改成 pl-2.0.9R2，
#    d8 构建完立刻还原 —— 源码树永远回到测试序列，两条线不会串。
# =============================================================================
"""
if s.startswith('#!'):
    s = HEAD + s.split('\n', 1)[1]
else:
    s = HEAD + s

# 1) 中间产物编号隔离
assert 'V=pv81\n' in s, 'V anchor'
s = s.replace('V=pv81\n', 'V=pv209\n', 1)

# 2) 产物名
old_out = 'OUT="xiaozhi_EchoService_$V.apk"'
new_out = 'OUT="XiaoZhi_EchoService_V2.0.9R2.apk"'
assert old_out in s, 'OUT anchor'
s = s.replace(old_out, new_out, 1)

# 3) javac 之前注入 + 之后还原
MARK = 'echo "=========== [1/8] 静态自检 ==========="'
assert MARK in s, 'javac anchor'
BS = chr(92) + 'n'
INJ = (
    'echo "=========== [0.5/8] RELEASE 版本号注入：VER -> pl-2.0.9R2 ==========="\n'
    '"$PY" - <<\'INJEOF\'\n'
    'import io, os, re\n'
    'p = \'plsrc/cn/workbuddy/r1web/Boot.java\'\n'
    'src = io.open(p, encoding=\'utf-8\').read()\n'
    'if os.path.exists(\'_VER_dev.bak\'):\n'
    '    print(\'  [warn] 已有 _VER_dev.bak（上次构建没走到还原），沿用旧备份、不覆盖\')\n'
    'else:\n'
    "    io.open('_VER_dev.bak', 'w', encoding='utf-8', newline='" + BS + "').write(src)\n"
    's = re.sub(r\'public static final String VER = "[^"]*"\',\n'
    '           \'public static final String VER = "pl-2.0.9R2"\', src)\n'
    'assert \'VER = "pl-2.0.9R2"\' in s, \'release 版本注入失败\'\n'
    "io.open(p, 'w', encoding='utf-8', newline='" + BS + "').write(s)\n"
    'print("  VER -> pl-2.0.9R2  (release 序列；测试序列 pl-1.6.x 保留在源码树)")\n'
    'INJEOF\n\n'
)
s = s.replace(MARK, INJ + MARK, 1)

# 4) ★ 注入在静态自检之前：自检里硬编码的测试序列版本串必须同步换掉（两处 label 引号不同）
OLD1 = "'版本 pl-1.6.221' 'VER = \"pl-1.6.221\"'"
NEW1 = "'版本 pl-2.0.9R2' 'VER = \"pl-2.0.9R2\"'"
OLD2 = '"版本 pl-1.6.221" \'VER = "pl-1.6.221"\''
NEW2 = '"版本 pl-2.0.9R2" \'VER = "pl-2.0.9R2"\''
c1, c2 = s.count(OLD1), s.count(OLD2)
assert (c1, c2) == (1, 1), '自检版本串处数 (%d,%d)' % (c1, c2)
s = s.replace(OLD1, NEW1).replace(OLD2, NEW2)
print('自检版本串同步: 2 处')

s = s.rstrip('\n') + (
    '\n\necho "=========== [9/8] 源码树版本号还原（回到测试序列 pl-1.6.x） ==========="\n'
    '"$PY" - <<\'RSTEOF\'\n'
    'import io, os\n'
    'p = \'plsrc/cn/workbuddy/r1web/Boot.java\'\n'
    "io.open(p, 'w', encoding='utf-8', newline='" + BS + "').write(\n"
    "    io.open('_VER_dev.bak', encoding='utf-8').read())\n"
    'os.remove(\'_VER_dev.bak\')\n'
    'print("  源码树 VER 已还原为测试序列")\n'
    'RSTEOF\n\n'
    'echo "RELEASE DONE: XiaoZhi_EchoService_V2.0.9R2.apk"\n'
    'echo "  本版新增：Web 皮肤系统（日夜/宽屏/配色/弹层/滚动条）、WiFi 配网+长按热点、"\n'
    'echo "  自定义上报 MAC、版本秒出、电台卡片（导入导出/清空/从媒体库下载）"\n'
)

io.open('build_rel_V209.sh', 'w', encoding='utf-8', newline='\n').write(s)
print('written build_rel_V209.sh')
