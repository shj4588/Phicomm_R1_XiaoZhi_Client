# -*- coding: utf-8 -*-
"""
v1.3.199：给「语音软开关（省电模式）」打三处钩子。

背景
    用户要一个开关：关掉「KWS 唤醒 + 收音 + 小智本体」，但**保留 web 端的
    电台 / 音乐搜索 / 点播**，用来在不说话的时候降功耗与发热。

    功耗大头不在寄生层 —— USC_KWS_ONLY=true 时寄生层 IDLE 期根本不占麦。
    大头是**原厂 USC 引擎**自己那三个 native 线程（usc_record_thre /
    usc_fix_thread / usc_vad_thread，2026-10-19 实测常驻 ~107% CPU）。
    ⇒ 开关必须能停掉原厂 USC 的「唤醒 + 录音」，否则省不了电。

三处钩子
    ① SpeechManager.<init>(ANTEngine) —— 把引擎实例交给寄生层保管。
       SpeechManager 是原厂自己封装的那层（双击/长按按键就调它的 stopWakeup），
       构造函数只做一次 iput，是最稳的「实例出处」。参数声明成 Object，
       寄生层就不必在编译期依赖原厂类。

    ② NativeANTEngine.doStopWakeup() —— 恢复原厂实现，但**受开关控制**。

       ★ v1.3.74 我们把这个方法整段 no-op 过：原厂 doPlayTTS() 里有
         if (!getAecEnable()) doStopWakeup()，而本机 AEC 默认关 ⇒ 每轮唤醒
         播完 TTS 就走到这里 ⇒ USC 睡着、唤醒失灵。当时只能整段短路。
         现在改成：
           · 正常态（allowStopWakeup()==false）⇒ 仍然 no-op，一字不差；
           · 省电态（allowStopWakeup()==true） ⇒ 走原厂实现 j.b() + setEngineState(0)
             —— j.b() 就是 SpeechUnderstander.cancel()（native 停唤醒 + 停录音），
             usc_* 三个线程随之收工。

    ③ NativeANTEngine.doEnterWakeup(Z) —— 省电态下把原厂任何一次「进唤醒」拦掉，
       否则刚 cancel 完它自己又起来（原厂有按键、网络恢复等多条路会重新 enter）。

幂等：已打过则跳过。
"""
import io
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SM = os.path.join(HERE, 'uni_smali', 'com', 'phicomm', 'speaker', 'device',
                  'custom', 'speech', 'SpeechManager.smali')
NE = os.path.join(HERE, 'uni_smali', 'com', 'unisound', 'vui', 'engine',
                  'NativeANTEngine.smali')

HOOK_ENGINE = 'Lcn/workbuddy/r1client/VoicePower;->noteEngine(Ljava/lang/Object;)V'
CALL_ALLOW = 'Lcn/workbuddy/r1client/VoicePower;->allowStopWakeup()Z'
CALL_BLOCK = 'Lcn/workbuddy/r1client/VoicePower;->blockEnterWakeup()Z'

# doStopWakeup 的原厂实现（jadx 从 diag/pandora/Unisound.apk 取的原始 smali）：
#   protected void doStopWakeup() {
#       LogMgr.d("NativeANTEngine", "doStopWakeup isWakeUp:" + isWakeup());
#       if (isWakeup()) { this.j.b(); setEngineState(0); }
#   }
#
# 分支语义（★ 别写反）：
#   if-nez v0, :jp2_run   —— v0!=0（省电态，允许停）⇒ 跳去跑原厂实现
#   落到 return-void      —— v0==0（正常态）⇒ 保持 v1.3.74 的 no-op
STOP_BODY = '''    # ---- jp2 v1.3.199：软开关（省电模式）----
    # v1.3.74 这里被整段 no-op（原厂 doPlayTTS 里 if(!getAecEnable()) doStopWakeup()
    # ⇒ 每轮播完 TTS 就睡死、唤醒失灵）。现在改成受 VoicePower 控制：
    #   allowStopWakeup()==false（正常用语音）=> 保持 no-op，与以前一模一样；
    #   allowStopWakeup()==true （省电模式）  => 走下面的原厂实现。
    invoke-static {}, ''' + CALL_ALLOW + '''

    move-result v0

    if-nez v0, :jp2_run

    return-void

    :jp2_run
    const-string v0, "NativeANTEngine"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doStopWakeup isWakeUp:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/unisound/vui/engine/NativeANTEngine;->isWakeup()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/unisound/vui/util/LogMgr;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/unisound/vui/engine/NativeANTEngine;->isWakeup()Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/unisound/vui/engine/NativeANTEngine;->j:Lcom/unisound/vui/a;

    invoke-virtual {v0}, Lcom/unisound/vui/a;->b()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/unisound/vui/engine/NativeANTEngine;->setEngineState(I)V

    :cond_2b
    return-void
.end method
'''

# doEnterWakeup 开头插的拦截（放在 .prologue 之后、monitor-enter 之前 ——
# 此时还没拿锁，直接 return-void 是安全的）：
#   if-eqz v0, :jp2_enter  —— v0==0（不拦）⇒ 跳去正常执行
#   落到 return-void       —— v0!=0（省电态）⇒ 拦掉这一次「进唤醒」
ENTER_GUARD = '''    # ---- jp2 v1.3.199：省电模式下拦掉原厂任何一次「进唤醒」 ----
    # 光 cancel 不够：原厂有按键 / 网络恢复 / 会话结束等多条路会重新 enterWakeup，
    # 不拦的话刚停就又被拉起来，usc_* 线程照样转。
    invoke-static {}, ''' + CALL_BLOCK + '''

    move-result v0

    if-eqz v0, :jp2_enter

    return-void

    :jp2_enter
'''


def read(p):
    with io.open(p, 'r', encoding='utf-8') as f:
        return f.read()


def write(p, s):
    with io.open(p, 'w', encoding='utf-8') as f:
        f.write(s)


def method_span(text, decl):
    start = text.find(decl)
    if start < 0:
        return -1, -1, -1
    end = text.find('.end method', start)
    if end < 0:
        return -1, -1, -1
    return start, end, end + len('.end method')


def patch_speech_manager():
    text = read(SM)
    if HOOK_ENGINE in text:
        print('[voice_power] SpeechManager 已挂钩，跳过')
        return

    start, end, end2 = method_span(
        text, '.method public constructor <init>(Lcom/unisound/vui/engine/ANTEngine;)V')
    if start < 0:
        sys.exit('[voice_power] 找不到 SpeechManager 构造函数')
    body = text[start:end]

    sentinel = 'iput-object p1, p0, Lcom/phicomm/speaker/device/custom/speech/' \
               'SpeechManager;->mANTEngine:Lcom/unisound/vui/engine/ANTEngine;'
    if sentinel not in body:
        sys.exit('[voice_power] SpeechManager 构造里没有 mANTEngine 赋值')

    new_body = body.replace(
        sentinel,
        sentinel + '\n\n    # jp2 v1.3.199：把引擎实例交给寄生层（省电开关要用）\n'
        '    invoke-static {p1}, ' + HOOK_ENGINE)

    write(SM, text[:start] + new_body + text[end:])
    print('[voice_power] SpeechManager.<init> 存引擎实例  OK')


def patch_stop_wakeup():
    text = read(NE)
    decl = '.method protected doStopWakeup()V'
    start, end, end2 = method_span(text, decl)
    if start < 0:
        sys.exit('[voice_power] 找不到 doStopWakeup')
    body = text[start:end]

    if CALL_ALLOW in body:
        print('[voice_power] doStopWakeup 已改成开关控制，跳过')
        return

    # 当前版本是 v1.3.74 留下的 no-op（整段只有 return-void）
    if 'Lcom/unisound/vui/a;->b()V' in body:
        sys.exit('[voice_power] doStopWakeup 里已经有 j.b() —— 先确认它是不是'
                 ' v1.3.74 之前的原厂实现，别重复打')

    new = decl + '\n    .registers 4\n\n    .prologue\n' + STOP_BODY
    write(NE, text[:start] + new + text[end2:])
    print('[voice_power] doStopWakeup: no-op -> 受开关控制的原厂实现  OK')


def patch_enter_wakeup():
    text = read(NE)
    decl = '.method protected declared-synchronized doEnterWakeup(Z)V'
    start, end, end2 = method_span(text, decl)
    if start < 0:
        sys.exit('[voice_power] 找不到 doEnterWakeup')
    body = text[start:end]

    if CALL_BLOCK in body:
        print('[voice_power] doEnterWakeup 已加拦截，跳过')
        return

    anchor = '    .prologue\n    monitor-enter p0\n'
    if anchor not in body:
        sys.exit('[voice_power] doEnterWakeup 开头不是 .prologue + monitor-enter，'
                 '锚点变了，别盲插')

    new_body = body.replace(anchor, '    .prologue\n' + ENTER_GUARD + '    monitor-enter p0\n')
    write(NE, text[:start] + new_body + text[end:])
    print('[voice_power] doEnterWakeup: 加省电态拦截  OK')


if __name__ == '__main__':
    patch_speech_manager()
    patch_stop_wakeup()
    patch_enter_wakeup()
