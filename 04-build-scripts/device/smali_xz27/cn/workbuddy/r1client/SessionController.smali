.class public final Lcn/workbuddy/r1client/SessionController;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcn/workbuddy/r1client/AudioCapture$FrameListener;
.implements Lcn/workbuddy/r1client/XiaoZhiWs$Listener;
.implements Lcn/workbuddy/r1client/KwsEngine$OnKeyword;
.implements Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;


# static fields
.field private static final BARGE_VOICE_HOLD_MS:J = 0x5dcL

.field private static final ECHO_LOOP_MIN_TTS_MS:J = 0x7d0L

.field private static final ECHO_LOOP_STRIKES:I = 0x3

.field private static final IDLE_ALERT_LEAD_MS:J = 0x3a98L

.field private static final MAX_PENDING_FRAMES:I = 0xfa

.field private static final MIC_ALWAYS_ON:Z = true

.field private static final MIC_ATTEMPT_WATCHDOG_MS:J = 0x5dcL

.field private static final MIC_DEADLINE_MS:J = 0x4e20L

.field private static final MIC_RETRY_INTERVAL_MS:J = 0xfaL

.field private static final NO_TTS_TIMEOUT_MS:J = 0x61a8L

.field private static final PROBE_VOICE_PEAK:I = 0x104

.field private static final RAW_PEAK_MS:J = 0xbb8L

.field private static final RAW_PROBE_MS:J = 0x96L

.field private static final RESUME_MAX_MS:J = 0x384L

.field private static final RESUME_MIN_MS:J = 0xfaL

.field private static final RESUME_POLL_MS:J = 0x96L

.field private static final SHADOW_MAX_FRAMES:I = 0xc8

.field private static final TAG:Ljava/lang/String; = "R1CLIENT"

.field private static final TTS_ALIVE_MS:J = 0x7d0L

.field private static final TTS_STALE_MS:J = 0x3a98L

.field private static final TTS_STREAM_QUIET_MS:J = 0x3e8L

.field private static final USC_PROMPT_MUTE_MS:J = 0xafc8L

.field private static final USC_TTS_SHORTED:Z = true

.field private static final VOICE_FLOOR_RMS:I = 0x190

.field private static final WAKEUP_DEBOUNCE_MS:J = 0x320L

.field private static final WAKE_ACK_MS:I = 0x104

.field public static volatile bargeInMuteMs:J = 0x0L

.field public static volatile bargeInUplink:Z = false

.field public static volatile bargeVoiceRaw:I = 0x5a

.field public static volatile detectEnabled:Z = false

.field public static volatile dropWakeWordAudio:Z = true

.field public static volatile dumpEnabled:Z = false

.field public static volatile echoClearFrames:I = 0x8

.field public static volatile echoGateEnabled:Z = true

.field public static volatile echoGateHoldMs:J = 0x4b0L

.field public static volatile echoGateMaxMs:J = 0xfa0L

.field public static volatile echoRms:I = 0x1f40

.field private static volatile farewellIdleSec:I = 0x23

.field public static volatile halfDuplex:Z = false

.field public static volatile idleAlertEnabled:Z = true

.field private static volatile prewakeFrames:I = 0x22

.field public static volatile probeEnabled:Z = false

.field public static volatile vadBargeIn:Z = false

.field public static volatile vadBargeInArmMs:I = 0x258

.field public static volatile vadBargeInFrames:I = 0x3

.field public static volatile vadBargeInRms:I = 0x3e8

.field private static volatile wakeAckEchoDropMs:J = 0x0L

.field public static volatile wakeAckEnabled:Z = true

.field private static volatile wakeProbeSec:I = 0x3


# instance fields
.field private volatile alwaysOnRequested:Z

.field private final alwaysOnRetry:Ljava/lang/Runnable;

.field private final appContext:Landroid/content/Context;

.field private volatile bargeVoiceLastRaw:I

.field private volatile bargeVoiceTriggers:I

.field private volatile bargeVoiceUntilMs:J

.field private volatile cueOnDisconnect:Z

.field private volatile echoDisabled:Z

.field private volatile echoGateArmedMs:J

.field private volatile echoGateOn:Z

.field private volatile echoLoopStrikes:I

.field private volatile echoProbeLastMs:J

.field private echoQuietRun:I

.field private volatile endCloseReason:Ljava/lang/String;

.field private volatile farewellActive:Z

.field private final farewellEndTask:Ljava/lang/Runnable;

.field private volatile flushing:Z

.field private final idleAlertTask:Ljava/lang/Runnable;

.field private volatile kws:Lcn/workbuddy/r1client/KwsEngine;

.field private volatile lastDownlinkMs:J

.field private volatile lastTtsFrameMs:J

.field private volatile lastTtsStopMs:J

.field private volatile lastUserVoiceMs:J

.field private volatile lastWakeWord:Ljava/lang/String;

.field private volatile lastWakeupMs:J

.field private volatile lastWinMs:J

.field private volatile latFirstTtsMs:J

.field private volatile latFirstUplinkMs:J

.field private volatile latSttMs:J

.field private volatile listenIdleMs:J

.field private final main:Landroid/os/Handler;

.field private final mic:Lcn/workbuddy/r1client/AudioCapture;

.field private volatile micDropUntilMs:J

.field private final micHandler:Landroid/os/Handler;

.field private final noTtsWatchdog:Ljava/lang/Runnable;

.field private final opus:Lcn/workbuddy/r1client/OpusCodec;

.field private final pending:Ljava/util/ArrayList;

.field private volatile pendingWakeReport:Ljava/lang/String;

.field private volatile player:Lcn/workbuddy/r1client/TtsPlayer;

.field private final preWake:Ljava/util/ArrayDeque;

.field private volatile probeArmed:Z

.field private volatile rawLast:I

.field private volatile rawPeak:I

.field private volatile rawPeakMs:J

.field private volatile rawProbeLastMs:J

.field private volatile replayShadow:Z

.field private volatile restartPending:Z

.field private final resumeUplinkTask:Ljava/lang/Runnable;

.field private resumeWaitedMs:J

.field private volatile serverFarewell:Z

.field private volatile sessRawMax:I

.field private volatile sessRawTtsMax:I

.field private sessRawTtsN:I

.field private sessRawTtsSum:J

.field private volatile sessRawVoiceMax:I

.field private sessRawVoiceN:I

.field private sessRawVoiceSum:J

.field private sessUpTtsSum:J

.field private sessUpVoiceSum:J

.field private volatile sessionMaxRms:I

.field private volatile sessionVoicedFrames:I

.field private final shadowBuf:Ljava/util/ArrayList;

.field private volatile shadowPeak:I

.field private volatile state:Lcn/workbuddy/r1client/SessionController$State;

.field private final stereoPending:Ljava/util/ArrayList;

.field private final stereoProbe:Ljava/util/ArrayList;

.field private volatile sttThisTurn:Z

.field private volatile suppressUplink:Z

.field private ttsLatch:Z

.field private final ttsStaleCheck:Ljava/lang/Runnable;

.field private volatile ttsStartElapsed:J

.field private final uplinkDump:Ljava/util/ArrayList;

.field private uscMuted:Z

.field private final uscUnmute:Ljava/lang/Runnable;

.field private volatile vadProbeLastMs:J

.field private vadRun:I

.field private volatile wakeMs:J

.field private final wakeProbeTask:Ljava/lang/Runnable;

.field private volatile watchdogMs:J

.field private final ws:Lcn/workbuddy/r1client/XiaoZhiWs;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcn/workbuddy/r1client/AudioCapture;Lcn/workbuddy/r1client/OpusCodec;Lcn/workbuddy/r1client/TtsPlayer;Lcn/workbuddy/r1client/KwsEngine;Lcn/workbuddy/r1client/XiaoZhiWs;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcn/workbuddy/r1client/SessionController$State;->IDLE:Lcn/workbuddy/r1client/SessionController$State;

    iput-object v0, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->ttsLatch:Z

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->lastWakeupMs:J

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->wakeMs:J

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->latFirstUplinkMs:J

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->latSttMs:J

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->latFirstTtsMs:J

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->lastTtsStopMs:J

    const-wide/32 v3, 0x15f90

    iput-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->listenIdleMs:J

    const-wide/16 v3, 0x61a8

    iput-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->watchdogMs:J

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->lastWinMs:J

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->cueOnDisconnect:Z

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->micDropUntilMs:J

    const/4 v3, 0x0

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->pendingWakeReport:Ljava/lang/String;

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->lastWakeWord:Ljava/lang/String;

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->sessionMaxRms:I

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->rawProbeLastMs:J

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->sessRawMax:I

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->sessRawTtsMax:I

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceMax:I

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->sessRawTtsSum:J

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->sessRawTtsN:I

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceSum:J

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceN:I

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->sessUpTtsSum:J

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->sessUpVoiceSum:J

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->sessionVoicedFrames:I

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->echoGateArmedMs:J

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->echoProbeLastMs:J

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->lastUserVoiceMs:J

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->serverFarewell:Z

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->sttThisTurn:Z

    new-instance v3, Lcn/workbuddy/r1client/SessionController$1;

    invoke-direct {v3, p0}, Lcn/workbuddy/r1client/SessionController$1;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->farewellEndTask:Ljava/lang/Runnable;

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    const-string v3, "farewell"

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->endCloseReason:Ljava/lang/String;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->flushing:Z

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->uplinkDump:Ljava/util/ArrayList;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->stereoProbe:Ljava/util/ArrayList;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->stereoPending:Ljava/util/ArrayList;

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->alwaysOnRequested:Z

    new-instance v3, Ljava/util/ArrayDeque;

    invoke-direct {v3}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->uscMuted:Z

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->bargeVoiceUntilMs:J

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->bargeVoiceTriggers:I

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->bargeVoiceLastRaw:I

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->vadRun:I

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->vadProbeLastMs:J

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->rawLast:I

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->rawPeak:I

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->rawPeakMs:J

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->echoDisabled:Z

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->echoLoopStrikes:I

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->ttsStartElapsed:J

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->lastDownlinkMs:J

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->lastTtsFrameMs:J

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->restartPending:Z

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->probeArmed:Z

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->replayShadow:Z

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->shadowBuf:Ljava/util/ArrayList;

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->shadowPeak:I

    new-instance v3, Lcn/workbuddy/r1client/SessionController$3;

    invoke-direct {v3, p0}, Lcn/workbuddy/r1client/SessionController$3;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->wakeProbeTask:Ljava/lang/Runnable;

    new-instance v3, Lcn/workbuddy/r1client/SessionController$4;

    invoke-direct {v3, p0}, Lcn/workbuddy/r1client/SessionController$4;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->uscUnmute:Ljava/lang/Runnable;

    new-instance v3, Lcn/workbuddy/r1client/SessionController$5;

    invoke-direct {v3, p0}, Lcn/workbuddy/r1client/SessionController$5;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->noTtsWatchdog:Ljava/lang/Runnable;

    new-instance v3, Lcn/workbuddy/r1client/SessionController$8;

    invoke-direct {v3, p0}, Lcn/workbuddy/r1client/SessionController$8;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    iput-object v3, p0, Lcn/workbuddy/r1client/SessionController;->alwaysOnRetry:Ljava/lang/Runnable;

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->resumeWaitedMs:J

    new-instance v1, Lcn/workbuddy/r1client/SessionController$13;

    invoke-direct {v1, p0}, Lcn/workbuddy/r1client/SessionController$13;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    iput-object v1, p0, Lcn/workbuddy/r1client/SessionController;->resumeUplinkTask:Ljava/lang/Runnable;

    new-instance v1, Lcn/workbuddy/r1client/SessionController$14;

    invoke-direct {v1, p0}, Lcn/workbuddy/r1client/SessionController$14;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    iput-object v1, p0, Lcn/workbuddy/r1client/SessionController;->ttsStaleCheck:Ljava/lang/Runnable;

    new-instance v1, Lcn/workbuddy/r1client/SessionController$15;

    invoke-direct {v1, p0}, Lcn/workbuddy/r1client/SessionController$15;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    iput-object v1, p0, Lcn/workbuddy/r1client/SessionController;->idleAlertTask:Ljava/lang/Runnable;

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController;->appContext:Landroid/content/Context;

    iput-object p2, p0, Lcn/workbuddy/r1client/SessionController;->mic:Lcn/workbuddy/r1client/AudioCapture;

    iput-object p3, p0, Lcn/workbuddy/r1client/SessionController;->opus:Lcn/workbuddy/r1client/OpusCodec;

    iput-object p4, p0, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    invoke-static {p4}, Lcn/workbuddy/r1client/MusicResume;->bindTtsPlayer(Lcn/workbuddy/r1client/TtsPlayer;)V

    iput-object p5, p0, Lcn/workbuddy/r1client/SessionController;->kws:Lcn/workbuddy/r1client/KwsEngine;

    iput-object p6, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "R1MicCtl"

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    new-instance p2, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcn/workbuddy/r1client/SessionController;->micHandler:Landroid/os/Handler;

    const-string p1, "startup reset"

    invoke-direct {p0, v0, p1}, Lcn/workbuddy/r1client/SessionController;->setMediaMute(ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/SessionController$State;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    return-object p0
.end method

.method static synthetic access$100(Lcn/workbuddy/r1client/SessionController;)Z
    .registers 1

    iget-boolean p0, p0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    return p0
.end method

.method static synthetic access$1000(Lcn/workbuddy/r1client/SessionController;)Ljava/util/ArrayList;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/SessionController;->shadowBuf:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$102(Lcn/workbuddy/r1client/SessionController;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    return p1
.end method

.method static synthetic access$1100()I
    .registers 1

    sget v0, Lcn/workbuddy/r1client/SessionController;->wakeProbeSec:I

    return v0
.end method

.method static synthetic access$1202(Lcn/workbuddy/r1client/SessionController;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcn/workbuddy/r1client/SessionController;->replayShadow:Z

    return p1
.end method

.method static synthetic access$1300(Lcn/workbuddy/r1client/SessionController;)V
    .registers 1

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->hardRestart()V

    return-void
.end method

.method static synthetic access$1400(Lcn/workbuddy/r1client/SessionController;ZLjava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcn/workbuddy/r1client/SessionController;->setMediaMute(ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1500(Lcn/workbuddy/r1client/SessionController;)J
    .registers 3

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->watchdogMs:J

    return-wide v0
.end method

.method static synthetic access$1600(Lcn/workbuddy/r1client/SessionController;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->voiceStats()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Lcn/workbuddy/r1client/SessionController;)V
    .registers 1

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->acquireMicLoop()V

    return-void
.end method

.method static synthetic access$1800(Lcn/workbuddy/r1client/SessionController;)Z
    .registers 1

    iget-boolean p0, p0, Lcn/workbuddy/r1client/SessionController;->alwaysOnRequested:Z

    return p0
.end method

.method static synthetic access$1900(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/AudioCapture;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/SessionController;->mic:Lcn/workbuddy/r1client/AudioCapture;

    return-object p0
.end method

.method static synthetic access$200(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/TtsPlayer;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    return-object p0
.end method

.method static synthetic access$2000(Lcn/workbuddy/r1client/SessionController;)Z
    .registers 1

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->soundOff()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2100(Lcn/workbuddy/r1client/SessionController;)V
    .registers 1

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->playLocalCue()V

    return-void
.end method

.method static synthetic access$2200(Lcn/workbuddy/r1client/SessionController;)V
    .registers 1

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->pacedFlushLoop()V

    return-void
.end method

.method static synthetic access$2300(Lcn/workbuddy/r1client/SessionController;)J
    .registers 3

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->resumeWaitedMs:J

    return-wide v0
.end method

.method static synthetic access$2314(Lcn/workbuddy/r1client/SessionController;J)J
    .registers 5

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->resumeWaitedMs:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->resumeWaitedMs:J

    return-wide v0
.end method

.method static synthetic access$2402(Lcn/workbuddy/r1client/SessionController;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    return p1
.end method

.method static synthetic access$2500(Lcn/workbuddy/r1client/SessionController;)J
    .registers 3

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->lastTtsFrameMs:J

    return-wide v0
.end method

.method static synthetic access$300(Lcn/workbuddy/r1client/SessionController;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lcn/workbuddy/r1client/SessionController;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/SessionController;->endCloseReason:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$402(Lcn/workbuddy/r1client/SessionController;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController;->endCloseReason:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/XiaoZhiWs;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    return-object p0
.end method

.method static synthetic access$600(Lcn/workbuddy/r1client/SessionController;Ljava/lang/String;[BILjava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcn/workbuddy/r1client/SessionController;->writeWavFile(Ljava/lang/String;[BILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcn/workbuddy/r1client/SessionController;)Z
    .registers 1

    iget-boolean p0, p0, Lcn/workbuddy/r1client/SessionController;->probeArmed:Z

    return p0
.end method

.method static synthetic access$702(Lcn/workbuddy/r1client/SessionController;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcn/workbuddy/r1client/SessionController;->probeArmed:Z

    return p1
.end method

.method static synthetic access$800(Lcn/workbuddy/r1client/SessionController;)V
    .registers 1

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->clearShadow()V

    return-void
.end method

.method static synthetic access$900(Lcn/workbuddy/r1client/SessionController;)I
    .registers 1

    iget p0, p0, Lcn/workbuddy/r1client/SessionController;->shadowPeak:I

    return p0
.end method

.method private acquireMicLoop()V
    .registers 9

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->mic:Lcn/workbuddy/r1client/AudioCapture;

    invoke-virtual {v0}, Lcn/workbuddy/r1client/AudioCapture;->isRunning()Z

    move-result v0

    const-string v1, "R1CLIENT"

    if-eqz v0, :cond_10

    const-string v0, "mic already running, skip acquire"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_10
    iget-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->alwaysOnRequested:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x4e20

    add-long/2addr v2, v4

    const/4 v4, 0x0

    :goto_1a
    if-nez v0, :cond_22

    iget-object v5, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v6, Lcn/workbuddy/r1client/SessionController$State;->IDLE:Lcn/workbuddy/r1client/SessionController$State;

    if-eq v5, v6, :cond_a7

    :cond_22
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    cmp-long v7, v5, v2

    if-gez v7, :cond_a7

    add-int/lit8 v4, v4, 0x1

    const-wide/16 v5, 0x5dc

    invoke-direct {p0, v5, v6}, Lcn/workbuddy/r1client/SessionController;->tryStartMic(J)Z

    move-result v5

    if-eqz v5, :cond_7d

    const-string v2, ")"

    if-eqz v0, :cond_54

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "always-on mic ACQUIRED (attempt="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ") -> KWS on duty, unisound starved"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_6f

    :cond_54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "mic ACQUIRED (attempt="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ") -> unisound KWS paused, session owns the mic"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_6f
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_7d
    if-nez v0, :cond_86

    iget-object v5, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v6, Lcn/workbuddy/r1client/SessionController$State;->IDLE:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v5, v6, :cond_86

    goto :goto_a7

    :cond_86
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "mic acquire attempt "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " failed (device busy? unisound ASR holding) -> retry in 250ms"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v5}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const-wide/16 v5, 0xfa

    :try_start_a1
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_a4
    .catch Ljava/lang/InterruptedException; {:try_start_a1 .. :try_end_a4} :catch_a6

    goto/16 :goto_1a

    :catch_a6
    return-void

    :cond_a7
    :goto_a7
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mic acquire gave up (state="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " attempts="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") -- session continues without mic, no TTS watchdog will clean up"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    if-eqz v0, :cond_d5

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->micHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->alwaysOnRetry:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_d5
    return-void
.end method

.method private armEchoGate()V
    .registers 3

    sget-boolean v0, Lcn/workbuddy/r1client/SessionController;->echoGateEnabled:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->echoGateArmedMs:J

    const/4 v0, 0x0

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->echoGateArmedMs:J

    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->echoProbeLastMs:J

    return-void
.end method

.method private armNoTtsWatchdog()V
    .registers 3

    const-wide/16 v0, 0x61a8

    invoke-direct {p0, v0, v1}, Lcn/workbuddy/r1client/SessionController;->armNoTtsWatchdog(J)V

    return-void
.end method

.method private armNoTtsWatchdog(J)V
    .registers 5

    iput-wide p1, p0, Lcn/workbuddy/r1client/SessionController;->watchdogMs:J

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->noTtsWatchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->noTtsWatchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private armWakeProbe()V
    .registers 8

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->clearShadow()V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    monitor-enter v0

    :try_start_6
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_20

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    array-length v4, v3

    invoke-direct {p0, v3, v4}, Lcn/workbuddy/r1client/SessionController;->shadowAdd([BI)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_6 .. :try_end_21} :catchall_6b

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->probeArmed:Z

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->wakeProbeTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->wakeProbeTask:Ljava/lang/Runnable;

    sget v3, Lcn/workbuddy/r1client/SessionController;->wakeProbeSec:I

    int-to-long v3, v3

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    if-lez v2, :cond_6a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "wake probe armed ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcn/workbuddy/r1client/SessionController;->wakeProbeSec:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "s), shadow pre-seeded with "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " preWake frames ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 v2, v2, 0x3c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "ms)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "R1CLIENT"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_6a
    return-void

    :catchall_6b
    move-exception v1

    :try_start_6c
    monitor-exit v0
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_6b

    throw v1
.end method

.method private autoDisconnectOn()Z
    .registers 4

    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "auto_disconnect"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_15

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    return v0

    :catchall_15
    :cond_15
    const/4 v0, 0x0

    return v0
.end method

.method private bargeInAllowed()Z
    .registers 7

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->TTS_PLAYING:Lcn/workbuddy/r1client/SessionController$State;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1b

    sget-boolean v0, Lcn/workbuddy/r1client/SessionController;->bargeInUplink:Z

    if-eqz v0, :cond_1b

    iget-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->echoDisabled:Z

    if-eqz v0, :cond_10

    goto :goto_1b

    :cond_10
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->bargeVoiceUntilMs:J

    cmp-long v5, v0, v3

    if-gez v5, :cond_1b

    const/4 v2, 0x1

    :cond_1b
    :goto_1b
    return v2
.end method

.method public static bargeVoiceRaw()I
    .registers 1

    sget v0, Lcn/workbuddy/r1client/SessionController;->bargeVoiceRaw:I

    return v0
.end method

.method private static buildCuePcm()[B
    .registers 16

    const/16 v0, 0x497

    const/16 v1, 0x370

    const/4 v2, 0x0

    filled-new-array {v1, v2, v0}, [I

    move-result-object v0

    const/16 v1, 0xdc

    const/16 v3, 0xaa

    const/16 v4, 0x50

    filled-new-array {v3, v4, v1}, [I

    move-result-object v1

    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_15
    const/16 v6, 0x3e80

    const/4 v7, 0x3

    if-ge v3, v7, :cond_24

    aget v7, v1, v3

    mul-int v6, v6, v7

    div-int/lit16 v6, v6, 0x3e8

    add-int/2addr v5, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :cond_24
    mul-int/lit8 v5, v5, 0x2

    new-array v3, v5, [B

    const/4 v5, 0x0

    const/4 v8, 0x0

    :goto_2a
    if-ge v5, v7, :cond_8e

    aget v9, v1, v5

    mul-int v9, v9, v6

    div-int/lit16 v9, v9, 0x3e8

    const/4 v10, 0x0

    :goto_33
    if-ge v10, v9, :cond_88

    aget v11, v0, v5

    if-nez v11, :cond_3c

    const-wide/16 v11, 0x0

    goto :goto_4d

    :cond_3c
    const-wide v12, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v14, v11

    mul-double v14, v14, v12

    int-to-double v11, v10

    mul-double v14, v14, v11

    int-to-double v11, v6

    div-double/2addr v14, v11

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    :goto_4d
    if-ge v10, v4, :cond_53

    int-to-double v13, v10

    int-to-double v6, v4

    div-double/2addr v13, v6

    goto :goto_60

    :cond_53
    add-int/lit8 v6, v9, -0x50

    if-le v10, v6, :cond_5e

    sub-int v6, v9, v10

    int-to-double v6, v6

    int-to-double v13, v4

    div-double v13, v6, v13

    goto :goto_60

    :cond_5e
    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    :goto_60
    mul-double v11, v11, v13

    const-wide v6, 0x3fd6666666666666L    # 0.35

    mul-double v11, v11, v6

    const-wide v6, 0x40dfffc000000000L    # 32767.0

    mul-double v11, v11, v6

    double-to-int v6, v11

    int-to-short v6, v6

    add-int/lit8 v7, v8, 0x1

    and-int/lit16 v11, v6, 0xff

    int-to-byte v11, v11

    aput-byte v11, v3, v8

    add-int/lit8 v8, v7, 0x1

    shr-int/lit8 v6, v6, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v3, v7

    add-int/lit8 v10, v10, 0x1

    const/16 v6, 0x3e80

    const/4 v7, 0x3

    goto :goto_33

    :cond_88
    add-int/lit8 v5, v5, 0x1

    const/16 v6, 0x3e80

    const/4 v7, 0x3

    goto :goto_2a

    :cond_8e
    return-object v3
.end method

.method private static buildWakeAckPcm()[B
    .registers 9

    const/16 v0, 0x2080

    new-array v0, v0, [B

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    const/16 v3, 0xa00

    if-ge v1, v3, :cond_50

    int-to-double v3, v1

    const-wide v5, 0x40b9ac363a93a410L    # 6572.211831309847

    mul-double v5, v5, v3

    const/16 v7, 0x3e80

    int-to-double v7, v7

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    const/16 v7, 0x50

    if-ge v1, v7, :cond_21

    :goto_1e
    int-to-double v7, v7

    div-double/2addr v3, v7

    goto :goto_2b

    :cond_21
    const/16 v3, 0x9b0

    if-le v1, v3, :cond_29

    rsub-int v3, v1, 0xa00

    int-to-double v3, v3

    goto :goto_1e

    :cond_29
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    :goto_2b
    mul-double v5, v5, v3

    const-wide v3, 0x3fd3333333333333L    # 0.3

    mul-double v5, v5, v3

    const-wide v3, 0x40dfffc000000000L    # 32767.0

    mul-double v5, v5, v3

    double-to-int v3, v5

    int-to-short v3, v3

    add-int/lit8 v4, v2, 0x1

    and-int/lit16 v5, v3, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v2

    add-int/lit8 v2, v4, 0x1

    shr-int/lit8 v3, v3, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_50
    return-object v0
.end method

.method private clearPending()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->stereoPending:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method private clearShadow()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->shadowBuf:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->shadowBuf:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_d

    const/4 v0, 0x0

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->shadowPeak:I

    return-void

    :catchall_d
    move-exception v1

    :try_start_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw v1
.end method

.method private continuousOn()Z
    .registers 4

    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "continuous_off"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_15

    if-eqz v0, :cond_15

    const/4 v0, 0x0

    return v0

    :catchall_15
    :cond_15
    const/4 v0, 0x1

    return v0
.end method

.method private disarmWakeProbe()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->probeArmed:Z

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->wakeProbeTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private dropWakeAudio()V
    .registers 4

    sget-boolean v0, Lcn/workbuddy/r1client/SessionController;->dropWakeWordAudio:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->mic:Lcn/workbuddy/r1client/AudioCapture;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcn/workbuddy/r1client/AudioCapture;->drainPreroll()[B

    :cond_c
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    monitor-enter v0

    :try_start_f
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_47

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    if-eq v0, v1, :cond_25

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->TTS_PLAYING:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v0, v1, :cond_27

    :cond_25
    const/4 v0, 0x1

    goto :goto_28

    :cond_27
    const/4 v0, 0x0

    :goto_28
    if-eqz v0, :cond_36

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    const-string v2, "wake_word_detected"

    invoke-virtual {v1, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendAbort(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendStartListening()V

    :cond_36
    if-eqz v0, :cond_3b

    const-string v0, ", abort + listen re-sent)"

    goto :goto_3d

    :cond_3b
    const-string v0, ")"

    :goto_3d
    const-string v1, "wake audio dropped (preroll+preWake cleared"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :catchall_47
    move-exception v1

    :try_start_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    throw v1
.end method

.method private dumpUplinkPcm([B)V
    .registers 5

    sget-boolean v0, Lcn/workbuddy/r1client/SessionController;->dumpEnabled:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->uplinkDump:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_8
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->uplinkDump:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v2, 0x320

    if-ge v1, v2, :cond_1d

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->uplinkDump:Ljava/util/ArrayList;

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1d
    monitor-exit v0

    return-void

    :catchall_1f
    move-exception p1

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_1f

    throw p1
.end method

.method private enterIdle()V
    .registers 8

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->noTtsWatchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->idleAlertTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->ttsStaleCheck:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->wakeProbeTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->probeArmed:Z

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->farewellEndTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->serverFarewell:Z

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v2, Lcn/workbuddy/r1client/SessionController$State;->IDLE:Lcn/workbuddy/r1client/SessionController$State;

    const/4 v3, 0x1

    if-eq v1, v2, :cond_33

    const/4 v1, 0x1

    goto :goto_34

    :cond_33
    const/4 v1, 0x0

    :goto_34
    const-string v4, "R1CLIENT"

    if-eqz v1, :cond_55

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "session end voice:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->voiceStats()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " (voicedFrames=0 & maxRms \u4f4e = \u5168\u7a0b\u6ca1\u4eba\u8bf4\u8bdd)"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v5}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_55
    iget-boolean v5, p0, Lcn/workbuddy/r1client/SessionController;->cueOnDisconnect:Z

    if-eqz v5, :cond_76

    if-eqz v1, :cond_76

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->cueOnDisconnect:Z

    iget-boolean v5, p0, Lcn/workbuddy/r1client/SessionController;->restartPending:Z

    if-eqz v5, :cond_67

    const-string v5, "disconnect cue skipped (\u4f1a\u8bdd\u6b63\u5728\u786c\u91cd\u542f\uff0c\u4e0d\u662f\u6389\u7ebf)"

    invoke-static {v5}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    goto :goto_76

    :cond_67
    const-string v5, "disconnect cue played (\u4f1a\u8bdd\u7a7a\u95f2\u6302\u65ad)"

    invoke-static {v5}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v5, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    new-instance v6, Lcn/workbuddy/r1client/SessionController$10;

    invoke-direct {v6, p0}, Lcn/workbuddy/r1client/SessionController$10;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_76
    :goto_76
    invoke-direct {p0, v2}, Lcn/workbuddy/r1client/SessionController;->setState(Lcn/workbuddy/r1client/SessionController$State;)V

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->clearPending()V

    iget-boolean v2, p0, Lcn/workbuddy/r1client/SessionController;->restartPending:Z

    if-eqz v2, :cond_86

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->keepListening()V

    goto :goto_89

    :cond_86
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->allOff()V

    :goto_89
    const-string v2, "session-end"

    invoke-static {v2}, Lcn/workbuddy/r1client/MusicResume;->onTurnEnded(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->kws:Lcn/workbuddy/r1client/KwsEngine;

    if-eqz v2, :cond_a3

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->mic:Lcn/workbuddy/r1client/AudioCapture;

    invoke-virtual {v2}, Lcn/workbuddy/r1client/AudioCapture;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_b5

    const-string v2, "mic KEPT (always-on, KWS on duty)"

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    goto :goto_b5

    :cond_a3
    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->mic:Lcn/workbuddy/r1client/AudioCapture;

    invoke-virtual {v2}, Lcn/workbuddy/r1client/AudioCapture;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_b5

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->micHandler:Landroid/os/Handler;

    new-instance v5, Lcn/workbuddy/r1client/SessionController$11;

    invoke-direct {v5, p0}, Lcn/workbuddy/r1client/SessionController$11;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    invoke-virtual {v2, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_b5
    :goto_b5
    if-eqz v1, :cond_e0

    const-string v1, "back to IDLE"

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->writeUplinkDump()V

    iget-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->restartPending:Z

    if-nez v1, :cond_e0

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->uscUnmute:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->uscMuted:Z

    if-nez v1, :cond_d6

    const-string v1, "usc error prompt cover"

    invoke-direct {p0, v3, v1}, Lcn/workbuddy/r1client/SessionController;->setMediaMute(ZLjava/lang/String;)V

    :cond_d6
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->uscUnmute:Ljava/lang/Runnable;

    const-wide/32 v5, 0xafc8

    invoke-virtual {v1, v2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_e0
    iget-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->restartPending:Z

    if-eqz v1, :cond_f1

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->restartPending:Z

    const-string v0, "restart pending -> starting fresh session"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->startSession()V

    :cond_f1
    return-void
.end method

.method private filesIdleMs()J
    .registers 12

    const-wide/16 v0, 0x0

    :try_start_2
    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->appContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_f

    return-wide v0

    :cond_f
    const/4 v3, 0x0

    move-wide v4, v0

    :goto_11
    array-length v6, v2

    if-ge v3, v6, :cond_42

    aget-object v6, v2, v3

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_3f

    const-string v7, "idle"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7
    :try_end_22
    .catchall {:try_start_2 .. :try_end_22} :catchall_43

    if-nez v7, :cond_25

    goto :goto_3f

    :cond_25
    const/4 v7, 0x4

    :try_start_26
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_2e
    .catchall {:try_start_26 .. :try_end_2e} :catchall_3f

    const-wide/16 v8, 0x14

    cmp-long v10, v6, v8

    if-ltz v10, :cond_3f

    const-wide/16 v8, 0x258

    cmp-long v10, v6, v8

    if-gtz v10, :cond_3f

    const-wide/16 v4, 0x3e8

    mul-long v6, v6, v4

    move-wide v4, v6

    :catchall_3f
    :cond_3f
    :goto_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    :cond_42
    return-wide v4

    :catchall_43
    return-wide v0
.end method

.method private flushPending()V
    .registers 5

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_19

    const-string v1, "R1CLIENT"

    const-string v2, "flush pending: empty (mic opened after handshake?)"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "flush pending: empty"

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :cond_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_30

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->flushing:Z

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/workbuddy/r1client/SessionController$12;

    invoke-direct {v2, p0}, Lcn/workbuddy/r1client/SessionController$12;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    const-string v3, "pending-flush"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void

    :catchall_30
    move-exception v1

    :try_start_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw v1
.end method

.method private flushPreroll()V
    .registers 8

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->mic:Lcn/workbuddy/r1client/AudioCapture;

    invoke-virtual {v0}, Lcn/workbuddy/r1client/AudioCapture;->drainPreroll()[B

    move-result-object v0

    array-length v1, v0

    if-nez v1, :cond_a

    return-void

    :cond_a
    array-length v1, v0

    const/16 v2, 0x780

    div-int/2addr v1, v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "flush preroll "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " frames ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 v4, v1, 0x3c

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "ms)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "R1CLIENT"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_32
    if-ge v4, v1, :cond_4b

    new-array v5, v2, [B

    mul-int/lit16 v6, v4, 0x780

    invoke-static {v0, v6, v5, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v6, p0, Lcn/workbuddy/r1client/SessionController;->opus:Lcn/workbuddy/r1client/OpusCodec;

    invoke-virtual {v6, v5, v2}, Lcn/workbuddy/r1client/OpusCodec;->encode([BI)[B

    move-result-object v5

    if-eqz v5, :cond_48

    iget-object v6, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v6, v5}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendAudio([B)Z

    :cond_48
    add-int/lit8 v4, v4, 0x1

    goto :goto_32

    :cond_4b
    return-void
.end method

.method private static frameRms([BI)I
    .registers 8

    div-int/lit8 v0, p1, 0x2

    const/4 v1, 0x0

    if-gtz v0, :cond_6

    return v1

    :cond_6
    const-wide/16 v2, 0x0

    :goto_8
    add-int/lit8 v4, v1, 0x1

    if-ge v4, p1, :cond_1d

    aget-byte v5, p0, v1

    and-int/lit16 v5, v5, 0xff

    aget-byte v4, p0, v4

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v4, v5

    int-to-short v4, v4

    int-to-long v4, v4

    mul-long v4, v4, v4

    add-long/2addr v2, v4

    add-int/lit8 v1, v1, 0x2

    goto :goto_8

    :cond_1d
    long-to-double p0, v2

    int-to-double v0, v0

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-int p0, p0

    return p0
.end method

.method public static getFarewellIdleSec()I
    .registers 1

    sget v0, Lcn/workbuddy/r1client/SessionController;->farewellIdleSec:I

    return v0
.end method

.method public static getPrewakeFrames()I
    .registers 1

    sget v0, Lcn/workbuddy/r1client/SessionController;->prewakeFrames:I

    return v0
.end method

.method public static getWakeAckEchoDropMs()J
    .registers 2

    sget-wide v0, Lcn/workbuddy/r1client/SessionController;->wakeAckEchoDropMs:J

    return-wide v0
.end method

.method public static getWakeProbeSec()I
    .registers 1

    sget v0, Lcn/workbuddy/r1client/SessionController;->wakeProbeSec:I

    return v0
.end method

.method private handleWakeup(Ljava/lang/String;Z)V
    .registers 12

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->lastWakeupMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x320

    const-string v6, " state="

    const-string v7, "R1CLIENT"

    cmp-long v8, v2, v4

    if-gez v8, :cond_2c

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "wakeup ignored (debounce) src="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_28
    invoke-static {v7, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2c
    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->lastWakeupMs:J

    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->wakeMs:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->latFirstUplinkMs:J

    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->latSttMs:J

    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->latFirstTtsMs:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "wakeup src="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancel()V

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->onWakeup()V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->dropWakeAudio()V

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->uscUnmute:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean p1, p0, Lcn/workbuddy/r1client/SessionController;->uscMuted:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_82

    const-string p1, "wakeup"

    invoke-direct {p0, v0, p1}, Lcn/workbuddy/r1client/SessionController;->setMediaMute(ZLjava/lang/String;)V

    :cond_82
    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->IDLE:Lcn/workbuddy/r1client/SessionController$State;

    if-ne p1, v1, :cond_9a

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->playWakeAck()V

    sget-boolean p1, Lcn/workbuddy/r1client/SessionController;->detectEnabled:Z

    if-eqz p1, :cond_92

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->lastWakeWord:Ljava/lang/String;

    goto :goto_93

    :cond_92
    const/4 p1, 0x0

    :goto_93
    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController;->pendingWakeReport:Ljava/lang/String;

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->startSession()V

    goto/16 :goto_1df

    :cond_9a
    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->TTS_PLAYING:Lcn/workbuddy/r1client/SessionController$State;

    const-string v2, "ms)"

    if-ne p1, v1, :cond_13d

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, p0, Lcn/workbuddy/r1client/SessionController;->lastTtsFrameMs:J

    sub-long/2addr v3, v5

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    const-wide/16 v5, 0x7d0

    cmp-long v1, v3, v5

    if-ltz v1, :cond_df

    if-eqz p1, :cond_ba

    invoke-virtual {p1}, Lcn/workbuddy/r1client/TtsPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_ba

    goto :goto_df

    :cond_ba
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->lastDownlinkMs:J

    sub-long/2addr p1, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "wake during stalled TTS (downlink idle="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "ms) -> hard restart session"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v7, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->hardRestart()V

    goto/16 :goto_1df

    :cond_df
    :goto_df
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "barge-in during TTS (playing, sinceTts="

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "barge-in during TTS (playing)"

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    if-eqz p1, :cond_fd

    invoke-virtual {p1}, Lcn/workbuddy/r1client/TtsPlayer;->abort()V

    :cond_fd
    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->farewellEndTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->serverFarewell:Z

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->ttsStaleCheck:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p1, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    invoke-direct {p0, p1}, Lcn/workbuddy/r1client/SessionController;->setState(Lcn/workbuddy/r1client/SessionController$State;)V

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendStartListening()V

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->resumeUplinkTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->idleWindowMs()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcn/workbuddy/r1client/SessionController;->armNoTtsWatchdog(J)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->scheduleIdleAlert()V

    if-eqz p2, :cond_139

    sget-boolean p1, Lcn/workbuddy/r1client/SessionController;->dropWakeWordAudio:Z

    if-nez p1, :cond_139

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->flushPreroll()V

    :cond_139
    const-string p1, "barge-in: uplink resumed at once (AudioTrack flushed, wake audio dropped)"

    goto/16 :goto_1d9

    :cond_13d
    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    if-ne p1, v1, :cond_1df

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, p0, Lcn/workbuddy/r1client/SessionController;->lastTtsFrameMs:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x3e8

    cmp-long p1, v3, v5

    if-gez p1, :cond_163

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "wake ignored (TTS still streaming, sinceTts="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_28

    :cond_163
    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->resumeUplinkTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean p1, p0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    if-eqz p1, :cond_18a

    const-string p1, "one-shot"

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->endCloseReason:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18a

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->farewellEndTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    const-string p1, "farewell"

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController;->endCloseReason:Ljava/lang/String;

    const-string p1, "one-shot end cancelled by wakeup (turn continues)"

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_18a
    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    iput v0, p0, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->idleAlertTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->idleWindowMs()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcn/workbuddy/r1client/SessionController;->armNoTtsWatchdog(J)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->scheduleIdleAlert()V

    if-eqz p2, :cond_1aa

    sget-boolean p1, Lcn/workbuddy/r1client/SessionController;->dropWakeWordAudio:Z

    if-nez p1, :cond_1aa

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->flushPreroll()V

    :cond_1aa
    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->armWakeProbe()V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "wake during LISTENING (downlink idle="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v5, p0, Lcn/workbuddy/r1client/SessionController;->lastDownlinkMs:J

    sub-long/2addr v0, v5

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "ms, sinceTts="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "ms) -> continue session, probe "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p2, Lcn/workbuddy/r1client/SessionController;->wakeProbeSec:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1d9
    invoke-static {v7, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_1df
    :goto_1df
    return-void
.end method

.method private hardRestart()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->restartPending:Z

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    const-string v1, "wake-restart"

    invoke-virtual {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->close(Ljava/lang/String;)V

    return-void
.end method

.method private idleWindowMs()J
    .registers 12

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->filesIdleMs()J

    move-result-wide v0

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->autoDisconnectOn()Z

    move-result v2

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_10

    move-wide v3, v0

    goto :goto_19

    :cond_10
    if-eqz v2, :cond_16

    const-wide/32 v3, 0xea60

    goto :goto_19

    :cond_16
    const-wide/32 v3, 0x15f90

    :goto_19
    iput-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->listenIdleMs:J

    iget-object v6, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    if-eqz v6, :cond_25

    const-wide/32 v7, 0x5265c00

    invoke-virtual {v6, v7, v8}, Lcn/workbuddy/r1client/XiaoZhiWs;->setIdleCloseDelayMs(J)V

    :cond_25
    iget-wide v6, p0, Lcn/workbuddy/r1client/SessionController;->lastWinMs:J

    cmp-long v8, v3, v6

    if-eqz v8, :cond_68

    iput-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->lastWinMs:J

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "idle window="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-wide/16 v7, 0x3e8

    div-long v9, v3, v7

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, "s (auto_disconnect="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " filesIdle="

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v5, :cond_5d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-long/2addr v0, v7

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "s"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5f

    :cond_5d
    const-string v0, "none"

    :goto_5f
    const-string v1, ")"

    .line 0
    invoke-static {v6, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 0
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_68
    return-wide v3
.end method

.method private noteRawLevel(I)V
    .registers 9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput p1, p0, Lcn/workbuddy/r1client/SessionController;->rawLast:I

    iget v2, p0, Lcn/workbuddy/r1client/SessionController;->rawPeak:I

    if-gt p1, v2, :cond_14

    iget-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->rawPeakMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xbb8

    cmp-long v6, v2, v4

    if-lez v6, :cond_18

    :cond_14
    iput p1, p0, Lcn/workbuddy/r1client/SessionController;->rawPeak:I

    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->rawPeakMs:J

    :cond_18
    return-void
.end method

.method private pacedFlushLoop()V
    .registers 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v4, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    const/4 v5, 0x0

    if-ne v3, v4, :cond_7f

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    monitor-enter v3

    :try_start_d
    iget-object v4, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-le v4, v1, :cond_16

    move v1, v4

    :cond_16
    const/16 v6, 0xc

    const/4 v7, 0x1

    if-le v4, v6, :cond_1d

    const/4 v4, 0x3

    goto :goto_23

    :cond_1d
    const/4 v6, 0x2

    if-le v4, v6, :cond_22

    const/4 v4, 0x2

    goto :goto_23

    :cond_22
    const/4 v4, 0x1

    :goto_23
    monitor-exit v3
    :try_end_24
    .catchall {:try_start_d .. :try_end_24} :catchall_7c

    const/4 v3, 0x0

    :goto_25
    if-ge v3, v4, :cond_70

    iget-object v6, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    monitor-enter v6

    :try_start_2a
    iget-object v8, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_34

    move-object v8, v5

    goto :goto_3c

    :cond_34
    iget-object v8, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    :goto_3c
    iget-object v9, p0, Lcn/workbuddy/r1client/SessionController;->stereoPending:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_46

    move-object v9, v5

    goto :goto_4e

    :cond_46
    iget-object v9, p0, Lcn/workbuddy/r1client/SessionController;->stereoPending:Ljava/util/ArrayList;

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    :goto_4e
    monitor-exit v6
    :try_end_4f
    .catchall {:try_start_2a .. :try_end_4f} :catchall_6d

    if-nez v8, :cond_52

    goto :goto_71

    :cond_52
    invoke-direct {p0, v8}, Lcn/workbuddy/r1client/SessionController;->dumpUplinkPcm([B)V

    if-eqz v9, :cond_5a

    invoke-direct {p0, v9}, Lcn/workbuddy/r1client/SessionController;->probeStereo([B)V

    :cond_5a
    iget-object v6, p0, Lcn/workbuddy/r1client/SessionController;->opus:Lcn/workbuddy/r1client/OpusCodec;

    array-length v9, v8

    invoke-virtual {v6, v8, v9}, Lcn/workbuddy/r1client/OpusCodec;->encode([BI)[B

    move-result-object v6

    if-eqz v6, :cond_68

    iget-object v8, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v8, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendAudio([B)Z

    :cond_68
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    :catchall_6d
    move-exception v0

    :try_start_6e
    monitor-exit v6
    :try_end_6f
    .catchall {:try_start_6e .. :try_end_6f} :catchall_6d

    throw v0

    :cond_70
    const/4 v7, 0x0

    :goto_71
    if-eqz v7, :cond_74

    goto :goto_7f

    :cond_74
    const-wide/16 v3, 0x3c

    :try_start_76
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_79
    .catch Ljava/lang/InterruptedException; {:try_start_76 .. :try_end_79} :catch_7a

    goto :goto_3

    :catch_7a
    nop

    goto :goto_7f

    :catchall_7c
    move-exception v0

    :try_start_7d
    monitor-exit v3
    :try_end_7e
    .catchall {:try_start_7d .. :try_end_7e} :catchall_7c

    throw v0

    :cond_7f
    :goto_7f
    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v4, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    if-eq v3, v4, :cond_97

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    monitor-enter v3

    :try_start_88
    iget-object v4, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    iget-object v4, p0, Lcn/workbuddy/r1client/SessionController;->stereoPending:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    monitor-exit v3

    goto :goto_97

    :catchall_94
    move-exception v0

    monitor-exit v3
    :try_end_96
    .catchall {:try_start_88 .. :try_end_96} :catchall_94

    throw v0

    :cond_97
    :goto_97
    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    monitor-enter v3

    :goto_9a
    :try_start_9a
    iget-object v4, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d5

    iget-object v4, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    iget-object v6, p0, Lcn/workbuddy/r1client/SessionController;->stereoPending:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_b4

    move-object v6, v5

    goto :goto_bc

    :cond_b4
    iget-object v6, p0, Lcn/workbuddy/r1client/SessionController;->stereoPending:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    :goto_bc
    invoke-direct {p0, v4}, Lcn/workbuddy/r1client/SessionController;->dumpUplinkPcm([B)V

    if-eqz v6, :cond_c4

    invoke-direct {p0, v6}, Lcn/workbuddy/r1client/SessionController;->probeStereo([B)V

    :cond_c4
    iget-object v6, p0, Lcn/workbuddy/r1client/SessionController;->opus:Lcn/workbuddy/r1client/OpusCodec;

    array-length v7, v4

    invoke-virtual {v6, v4, v7}, Lcn/workbuddy/r1client/OpusCodec;->encode([BI)[B

    move-result-object v4

    if-eqz v4, :cond_d2

    iget-object v6, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v6, v4}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendAudio([B)Z

    :cond_d2
    add-int/lit8 v2, v2, 0x1

    goto :goto_9a

    :cond_d5
    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->flushing:Z

    monitor-exit v3
    :try_end_d8
    .catchall {:try_start_9a .. :try_end_d8} :catchall_110

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "paced flush done: sent "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " frames ("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 v2, v2, 0x3c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "ms audio), maxBacklog="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " frames ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 v1, v1, 0x3c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "ms backlog cap)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "R1CLIENT"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :catchall_110
    move-exception v0

    :try_start_111
    monitor-exit v3
    :try_end_112
    .catchall {:try_start_111 .. :try_end_112} :catchall_110

    throw v0
.end method

.method private playLocalCue()V
    .registers 3

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->soundOff()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    if-nez v0, :cond_c

    return-void

    :cond_c
    invoke-static {}, Lcn/workbuddy/r1client/SessionController;->buildCuePcm()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/workbuddy/r1client/TtsPlayer;->push([B)V

    return-void
.end method

.method private playWakeAck()V
    .registers 8

    sget-boolean v0, Lcn/workbuddy/r1client/SessionController;->wakeAckEnabled:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->soundOff()Z

    move-result v0

    if-eqz v0, :cond_c

    return-void

    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcn/workbuddy/r1client/SessionController;->wakeAckEchoDropMs:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_1c

    sget-wide v2, Lcn/workbuddy/r1client/SessionController;->wakeAckEchoDropMs:J

    add-long v4, v0, v2

    :cond_1c
    iput-wide v4, p0, Lcn/workbuddy/r1client/SessionController;->micDropUntilMs:J

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    const-string v1, "R1CLIENT"

    const-string v2, "ms"

    if-nez v0, :cond_3d

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "wake ack skipped (no player), mic echo drop "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v3, Lcn/workbuddy/r1client/SessionController;->wakeAckEchoDropMs:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_3d
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->noteWakeCue()V

    invoke-static {}, Lcn/workbuddy/r1client/SessionController;->buildWakeAckPcm()[B

    move-result-object v3

    invoke-virtual {v0, v3}, Lcn/workbuddy/r1client/TtsPlayer;->push([B)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "wake ack cue played (260ms), mic echo dropped "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v3, Lcn/workbuddy/r1client/SessionController;->wakeAckEchoDropMs:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method private probeStereo([B)V
    .registers 5

    sget-boolean v0, Lcn/workbuddy/r1client/SessionController;->probeEnabled:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->stereoProbe:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_8
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->stereoProbe:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v2, 0x12c

    if-ge v1, v2, :cond_1d

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->stereoProbe:Ljava/util/ArrayList;

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1d
    monitor-exit v0

    return-void

    :catchall_1f
    move-exception p1

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_1f

    throw p1
.end method

.method private releaseEchoGate(Ljava/lang/String;)V
    .registers 6

    iget-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->echoGateArmedMs:J

    sub-long/2addr v0, v2

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    iput v2, p0, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "echoGate OPEN ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", held "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "ms)"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "R1CLIENT"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method private scheduleIdleAlert()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->idleAlertTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->autoDisconnectOn()Z

    move-result v0

    if-eqz v0, :cond_13

    sget-boolean v0, Lcn/workbuddy/r1client/SessionController;->idleAlertEnabled:Z

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->cueOnDisconnect:Z

    return-void
.end method

.method private serverBargeIn(Ljava/lang/String;)V
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "barge-in by SERVER: stt="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ttsPlayed="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->ttsStartElapsed:J

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "ms"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "R1CLIENT"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    if-eqz p1, :cond_31

    invoke-virtual {p1}, Lcn/workbuddy/r1client/TtsPlayer;->abort()V

    :cond_31
    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->farewellEndTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcn/workbuddy/r1client/SessionController;->serverFarewell:Z

    iput-boolean p1, p0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->ttsStaleCheck:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    invoke-direct {p0, v0}, Lcn/workbuddy/r1client/SessionController;->setState(Lcn/workbuddy/r1client/SessionController$State;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->mic:Lcn/workbuddy/r1client/AudioCapture;

    if-eqz v0, :cond_50

    invoke-virtual {v0}, Lcn/workbuddy/r1client/AudioCapture;->drainPreroll()[B

    :cond_50
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    monitor-enter v0

    :try_start_53
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    monitor-exit v0
    :try_end_59
    .catchall {:try_start_53 .. :try_end_59} :catchall_76

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->resumeUplinkTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-boolean p1, p0, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    iput-boolean p1, p0, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    iput p1, p0, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->idleWindowMs()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcn/workbuddy/r1client/SessionController;->armNoTtsWatchdog(J)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->scheduleIdleAlert()V

    const-string p1, "barge-in by server: local playback flushed, uplink live"

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :catchall_76
    move-exception p1

    :try_start_77
    monitor-exit v0
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_76

    throw p1
.end method

.method public static setBargeVoiceRaw(I)V
    .registers 2

    const/16 v0, 0x28

    if-ge p0, v0, :cond_6

    const/16 p0, 0x28

    :cond_6
    const/16 v0, 0x190

    if-le p0, v0, :cond_c

    const/16 p0, 0x190

    :cond_c
    sput p0, Lcn/workbuddy/r1client/SessionController;->bargeVoiceRaw:I

    return-void
.end method

.method public static setDropWakeWordAudio(Z)V
    .registers 1

    sput-boolean p0, Lcn/workbuddy/r1client/SessionController;->dropWakeWordAudio:Z

    return-void
.end method

.method public static setFarewellIdleSec(I)V
    .registers 2

    const/16 v0, 0xa

    if-lt p0, v0, :cond_a

    const/16 v0, 0x78

    if-gt p0, v0, :cond_a

    sput p0, Lcn/workbuddy/r1client/SessionController;->farewellIdleSec:I

    :cond_a
    return-void
.end method

.method private setMediaMute(ZLjava/lang/String;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "media mute skip="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") [usc TTS shorted]"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "R1CLIENT"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static setPrewakeFrames(I)V
    .registers 2

    const/4 v0, 0x2

    if-lt p0, v0, :cond_9

    const/16 v0, 0x3c

    if-gt p0, v0, :cond_9

    sput p0, Lcn/workbuddy/r1client/SessionController;->prewakeFrames:I

    :cond_9
    return-void
.end method

.method private setState(Lcn/workbuddy/r1client/SessionController$State;)V
    .registers 5

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v0, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p1, v0, :cond_c

    sget-object v0, Lcn/workbuddy/r1client/SessionController$State;->CONNECTING:Lcn/workbuddy/r1client/SessionController$State;

    if-ne p1, v0, :cond_12

    :cond_c
    iget-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    if-nez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->setListening(Z)V

    sget-object v0, Lcn/workbuddy/r1client/SessionController$State;->IDLE:Lcn/workbuddy/r1client/SessionController$State;

    if-eq p1, v0, :cond_1c

    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    sput-boolean v0, Lcn/workbuddy/r1client/KwsEngine;->sessionActive:Z

    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->setSessionActive(Z)V

    sget-object v0, Lcn/workbuddy/r1client/SessionController$State;->TTS_PLAYING:Lcn/workbuddy/r1client/SessionController$State;

    if-ne p1, v0, :cond_27

    goto :goto_28

    :cond_27
    const/4 v1, 0x0

    :goto_28
    sput-boolean v1, Lcn/workbuddy/r1client/KwsEngine;->ttsPlaying:Z

    sget-boolean v0, Lcn/workbuddy/r1client/KwsEngine;->pauseInTts:Z

    if-eqz v0, :cond_5f

    sget-boolean v0, Lcn/workbuddy/r1client/KwsEngine;->ttsPlaying:Z

    iget-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->ttsLatch:Z

    if-eq v0, v1, :cond_5f

    sget-boolean v0, Lcn/workbuddy/r1client/KwsEngine;->ttsPlaying:Z

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->ttsLatch:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "kws "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->ttsLatch:Z

    if-eqz v1, :cond_46

    const-string v1, "PAUSE(tts)"

    goto :goto_48

    :cond_46
    const-string v1, "RESUME(tts)"

    :goto_48
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_5f
    return-void
.end method

.method public static setVadBargeIn(Z)V
    .registers 1

    sput-boolean p0, Lcn/workbuddy/r1client/SessionController;->vadBargeIn:Z

    sput-boolean p0, Lcn/workbuddy/r1client/SessionController;->bargeInUplink:Z

    return-void
.end method

.method public static setVadRms(I)V
    .registers 1

    if-ltz p0, :cond_4

    sput p0, Lcn/workbuddy/r1client/SessionController;->vadBargeInRms:I

    :cond_4
    return-void
.end method

.method public static setWakeAckEchoDropMs(J)V
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_e

    const-wide/16 v0, 0x258

    cmp-long v2, p0, v0

    if-gtz v2, :cond_e

    sput-wide p0, Lcn/workbuddy/r1client/SessionController;->wakeAckEchoDropMs:J

    :cond_e
    return-void
.end method

.method public static setWakeProbeSec(I)V
    .registers 2

    const/4 v0, 0x2

    if-lt p0, v0, :cond_9

    const/16 v0, 0x14

    if-gt p0, v0, :cond_9

    sput p0, Lcn/workbuddy/r1client/SessionController;->wakeProbeSec:I

    :cond_9
    return-void
.end method

.method private shadowAdd([BI)V
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    add-int/lit8 v3, v1, 0x1

    if-ge v3, p2, :cond_1a

    aget-byte v4, p1, v1

    and-int/lit16 v4, v4, 0xff

    aget-byte v3, p1, v3

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v3, v4

    int-to-short v3, v3

    if-gez v3, :cond_14

    neg-int v3, v3

    :cond_14
    if-le v3, v2, :cond_17

    move v2, v3

    :cond_17
    add-int/lit8 v1, v1, 0x2

    goto :goto_3

    :cond_1a
    iget v1, p0, Lcn/workbuddy/r1client/SessionController;->shadowPeak:I

    if-le v2, v1, :cond_20

    iput v2, p0, Lcn/workbuddy/r1client/SessionController;->shadowPeak:I

    :cond_20
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->shadowBuf:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_23
    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->shadowBuf:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0xc8

    if-lt v2, v3, :cond_2f

    monitor-exit v1

    return-void

    :cond_2f
    new-array v2, p2, [B

    invoke-static {p1, v0, v2, v0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->shadowBuf:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v1

    return-void

    :catchall_3b
    move-exception p1

    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_23 .. :try_end_3d} :catchall_3b

    throw p1
.end method

.method private soundOff()Z
    .registers 4

    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "sound_off"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    return v0

    :catchall_12
    const/4 v0, 0x0

    return v0
.end method

.method private startSession()V
    .registers 9

    iget-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->replayShadow:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->replayShadow:Z

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_1e

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->shadowBuf:Ljava/util/ArrayList;

    monitor-enter v3

    :try_start_f
    iget-object v4, p0, Lcn/workbuddy/r1client/SessionController;->shadowBuf:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v4, p0, Lcn/workbuddy/r1client/SessionController;->shadowBuf:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    monitor-exit v3

    goto :goto_2c

    :catchall_1b
    move-exception v0

    monitor-exit v3
    :try_end_1d
    .catchall {:try_start_f .. :try_end_1d} :catchall_1b

    throw v0

    :cond_1e
    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    monitor-enter v3

    :try_start_21
    iget-object v4, p0, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v4, p0, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->clear()V

    monitor-exit v3
    :try_end_2c
    .catchall {:try_start_21 .. :try_end_2c} :catchall_ff

    :goto_2c
    iput v1, p0, Lcn/workbuddy/r1client/SessionController;->shadowPeak:I

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_92

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    monitor-enter v3

    :try_start_37
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_58

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    iget-object v6, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/16 v7, 0xfa

    if-lt v6, v7, :cond_52

    goto :goto_58

    :cond_52
    iget-object v6, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    :cond_58
    :goto_58
    monitor-exit v3
    :try_end_59
    .catchall {:try_start_37 .. :try_end_59} :catchall_8f

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_63

    const-string v0, "probe replay: "

    goto :goto_65

    :cond_63
    const-string v0, "prewake tail queued: "

    :goto_65
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " frames ("

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3c

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "ms)"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "R1CLIENT"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    goto :goto_92

    :catchall_8f
    move-exception v0

    :try_start_90
    monitor-exit v3
    :try_end_91
    .catchall {:try_start_90 .. :try_end_91} :catchall_8f

    throw v0

    :cond_92
    :goto_92
    iput v1, p0, Lcn/workbuddy/r1client/SessionController;->sessionMaxRms:I

    iput v1, p0, Lcn/workbuddy/r1client/SessionController;->sessionVoicedFrames:I

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->bargeVoiceUntilMs:J

    iput v1, p0, Lcn/workbuddy/r1client/SessionController;->bargeVoiceTriggers:I

    iput v1, p0, Lcn/workbuddy/r1client/SessionController;->bargeVoiceLastRaw:I

    iput v1, p0, Lcn/workbuddy/r1client/SessionController;->sessRawMax:I

    iput v1, p0, Lcn/workbuddy/r1client/SessionController;->sessRawTtsMax:I

    iput v1, p0, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceMax:I

    iput-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->sessRawTtsSum:J

    iput v1, p0, Lcn/workbuddy/r1client/SessionController;->sessRawTtsN:I

    iput-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceSum:J

    iput v1, p0, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceN:I

    iput-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->sessUpTtsSum:J

    iput-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->sessUpVoiceSum:J

    iput-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->rawProbeLastMs:J

    iput-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    iput v1, p0, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->lastUserVoiceMs:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->lastTtsStopMs:J

    iput-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->sttThisTurn:Z

    iput-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->serverFarewell:Z

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->farewellEndTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    sget-object v0, Lcn/workbuddy/r1client/SessionController$State;->CONNECTING:Lcn/workbuddy/r1client/SessionController$State;

    invoke-direct {p0, v0}, Lcn/workbuddy/r1client/SessionController;->setState(Lcn/workbuddy/r1client/SessionController$State;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->uplinkDump:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_d7
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->uplinkDump:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    monitor-exit v0
    :try_end_dd
    .catchall {:try_start_d7 .. :try_end_dd} :catchall_fc

    const-string v0, "R1CLIENT"

    const-string v1, "session start -> CONNECTING (mic acquire + ws connect in parallel)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "session start -> CONNECTING"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->micHandler:Landroid/os/Handler;

    new-instance v1, Lcn/workbuddy/r1client/SessionController$7;

    invoke-direct {v1, p0}, Lcn/workbuddy/r1client/SessionController$7;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->connect()V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->armNoTtsWatchdog()V

    return-void

    :catchall_fc
    move-exception v1

    :try_start_fd
    monitor-exit v0
    :try_end_fe
    .catchall {:try_start_fd .. :try_end_fe} :catchall_fc

    throw v1

    :catchall_ff
    move-exception v0

    :try_start_100
    monitor-exit v3
    :try_end_101
    .catchall {:try_start_100 .. :try_end_101} :catchall_ff

    throw v0
.end method

.method private stashPending([BI[B)V
    .registers 7

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v2, 0xfa

    if-lt v1, v2, :cond_f

    monitor-exit v0

    return-void

    :cond_f
    new-array v1, p2, [B

    const/4 v2, 0x0

    invoke-static {p1, v2, v1, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->pending:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->stereoPending:Ljava/util/ArrayList;

    if-nez p3, :cond_20

    const/4 p2, 0x0

    goto :goto_26

    :cond_20
    invoke-virtual {p3}, [B->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    :goto_26
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_2b
    move-exception p1

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_2b

    throw p1
.end method

.method private touchDownlink()V
    .registers 3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->lastDownlinkMs:J

    return-void
.end method

.method private tryStartMic(J)Z
    .registers 8

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcn/workbuddy/r1client/SessionController$9;

    invoke-direct {v4, p0, v2, v0}, Lcn/workbuddy/r1client/SessionController$9;-><init>(Lcn/workbuddy/r1client/SessionController;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    const-string v0, "mic-acquire"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    :try_start_1e
    invoke-virtual {v3, p1, p2}, Ljava/lang/Thread;->join(J)V
    :try_end_21
    .catch Ljava/lang/InterruptedException; {:try_start_1e .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    nop

    :goto_23
    invoke-virtual {v3}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_42

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mic.start TIMEOUT after "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "ms (binder stuck)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "R1CLIENT"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_42
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    return p1
.end method

.method public static vadRms()I
    .registers 1

    sget v0, Lcn/workbuddy/r1client/SessionController;->vadBargeInRms:I

    return v0
.end method

.method private voiceStats()Ljava/lang/String;
    .registers 15

    iget v0, p0, Lcn/workbuddy/r1client/SessionController;->sessRawTtsN:I

    if-gtz v0, :cond_d

    iget v1, p0, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceN:I

    if-lez v1, :cond_9

    goto :goto_d

    :cond_9
    const-string v0, ""

    goto/16 :goto_a2

    :cond_d
    :goto_d
    const-wide/16 v1, 0x0

    if-lez v0, :cond_16

    iget-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->sessRawTtsSum:J

    int-to-long v5, v0

    div-long/2addr v3, v5

    goto :goto_17

    :cond_16
    move-wide v3, v1

    :goto_17
    iget v5, p0, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceN:I

    if-lez v5, :cond_20

    iget-wide v6, p0, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceSum:J

    int-to-long v8, v5

    div-long/2addr v6, v8

    goto :goto_21

    :cond_20
    move-wide v6, v1

    :goto_21
    if-lez v0, :cond_28

    iget-wide v8, p0, Lcn/workbuddy/r1client/SessionController;->sessUpTtsSum:J

    int-to-long v10, v0

    div-long/2addr v8, v10

    goto :goto_29

    :cond_28
    move-wide v8, v1

    :goto_29
    if-lez v5, :cond_30

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->sessUpVoiceSum:J

    int-to-long v10, v5

    div-long v1, v0, v10

    :cond_30
    iget v0, p0, Lcn/workbuddy/r1client/SessionController;->sessRawTtsMax:I

    if-lez v0, :cond_3c

    iget v0, p0, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceMax:I

    int-to-double v10, v0

    iget v0, p0, Lcn/workbuddy/r1client/SessionController;->sessRawTtsMax:I

    int-to-double v12, v0

    div-double/2addr v10, v12

    goto :goto_3e

    :cond_3c
    const-wide/16 v10, 0x0

    :goto_3e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, " | rawTts="

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lcn/workbuddy/r1client/SessionController;->sessRawTtsMax:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "(n="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcn/workbuddy/r1client/SessionController;->sessRawTtsN:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ") rawVoice="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceMax:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceN:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") upTts="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " upVoice="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ratio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v2, v3

    const-string v3, "%.2f"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_a2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " | bargeTrig="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcn/workbuddy/r1client/SessionController;->bargeVoiceTriggers:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "(lastRaw="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcn/workbuddy/r1client/SessionController;->bargeVoiceLastRaw:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",thr="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lcn/workbuddy/r1client/SessionController;->bargeVoiceRaw:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " maxRms="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/workbuddy/r1client/SessionController;->sessionMaxRms:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " voicedFrames="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcn/workbuddy/r1client/SessionController;->sessionVoicedFrames:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private writeUplinkDump()V
    .registers 9

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->uplinkDump:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->uplinkDump:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    monitor-exit v0

    return-void

    :cond_d
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->uplinkDump:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    array-length v4, v4

    add-int/2addr v3, v4

    goto :goto_15

    :cond_24
    new-array v1, v3, [B

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->uplinkDump:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_2d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_40

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    array-length v6, v5

    invoke-static {v5, v2, v1, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v5, v5

    add-int/2addr v4, v5

    goto :goto_2d

    :cond_40
    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->uplinkDump:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    monitor-exit v0
    :try_end_46
    .catchall {:try_start_3 .. :try_end_46} :catchall_a2

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->stereoProbe:Ljava/util/ArrayList;

    monitor-enter v3

    :try_start_49
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->stereoProbe:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_53

    const/4 v0, 0x0

    goto :goto_8a

    :cond_53
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->stereoProbe:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    :goto_5a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_69

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    array-length v5, v5

    add-int/2addr v4, v5

    goto :goto_5a

    :cond_69
    new-array v0, v4, [B

    iget-object v4, p0, Lcn/workbuddy/r1client/SessionController;->stereoProbe:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :goto_72
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_85

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    array-length v7, v6

    invoke-static {v6, v2, v0, v5, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v6, v6

    add-int/2addr v5, v6

    goto :goto_72

    :cond_85
    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->stereoProbe:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    :goto_8a
    monitor-exit v3
    :try_end_8b
    .catchall {:try_start_49 .. :try_end_8b} :catchall_9f

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcn/workbuddy/r1client/SessionController$2;

    invoke-direct {v3, p0, v1, v0}, Lcn/workbuddy/r1client/SessionController$2;-><init>(Lcn/workbuddy/r1client/SessionController;[B[B)V

    const-string v0, "uplink-dump"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void

    :catchall_9f
    move-exception v0

    :try_start_a0
    monitor-exit v3
    :try_end_a1
    .catchall {:try_start_a0 .. :try_end_a1} :catchall_9f

    throw v0

    :catchall_a2
    move-exception v1

    :try_start_a3
    monitor-exit v0
    :try_end_a4
    .catchall {:try_start_a3 .. :try_end_a4} :catchall_a2

    throw v1
.end method

.method private writeWavFile(Ljava/lang/String;[BILjava/lang/String;)V
    .registers 15

    const-string v0, "R1CLIENT"

    const-string v1, "wav write failed: "

    const/4 v2, 0x0

    :try_start_5
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcn/workbuddy/r1client/SessionController;->appContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_c6

    :try_start_15
    array-length v3, p2

    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-instance v6, Ljava/io/DataOutputStream;

    invoke-direct {v6, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const-string v7, "RIFF"

    invoke-virtual {v6, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    add-int/lit8 v7, v3, 0x24

    invoke-static {v7}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/io/DataOutputStream;->writeInt(I)V

    const-string v7, "WAVE"

    invoke-virtual {v6, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    const-string v7, "fmt "

    invoke-virtual {v6, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    const/16 v7, 0x10

    invoke-static {v7}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/io/DataOutputStream;->writeInt(I)V

    const/4 v8, 0x1

    invoke-static {v8}, Ljava/lang/Short;->reverseBytes(S)S

    move-result v8

    invoke-virtual {v6, v8}, Ljava/io/DataOutputStream;->writeShort(I)V

    int-to-short v8, p3

    invoke-static {v8}, Ljava/lang/Short;->reverseBytes(S)S

    move-result v8

    invoke-virtual {v6, v8}, Ljava/io/DataOutputStream;->writeShort(I)V

    const/16 v8, 0x3e80

    invoke-static {v8}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/io/DataOutputStream;->writeInt(I)V

    const/16 v8, 0x7d00

    mul-int v8, v8, p3

    invoke-static {v8}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v9

    invoke-virtual {v6, v9}, Ljava/io/DataOutputStream;->writeInt(I)V

    mul-int/lit8 v9, p3, 0x2

    int-to-short v9, v9

    invoke-static {v9}, Ljava/lang/Short;->reverseBytes(S)S

    move-result v9

    invoke-virtual {v6, v9}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-static {v7}, Ljava/lang/Short;->reverseBytes(S)S

    move-result v7

    invoke-virtual {v6, v7}, Ljava/io/DataOutputStream;->writeShort(I)V

    const-string v7, "data"

    invoke-virtual {v6, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    invoke-static {v3}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/io/DataOutputStream;->writeInt(I)V

    invoke-virtual {v6}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v4, p2}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_92
    .catchall {:try_start_15 .. :try_end_92} :catchall_c3

    :try_start_92
    div-int/2addr v3, v8

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ": "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " ("

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, "s pcm, "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "ch)"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_c2
    .catchall {:try_start_92 .. :try_end_c2} :catchall_c6

    goto :goto_db

    :catchall_c3
    move-exception p2

    move-object v2, v4

    goto :goto_c7

    :catchall_c6
    move-exception p2

    :goto_c7
    :try_start_c7
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_d6
    .catchall {:try_start_c7 .. :try_end_d6} :catchall_dc

    if-eqz v2, :cond_db

    :try_start_d8
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_db
    .catchall {:try_start_d8 .. :try_end_db} :catchall_db

    :catchall_db
    :cond_db
    :goto_db
    return-void

    :catchall_dc
    move-exception p1

    if-eqz v2, :cond_e2

    :try_start_df
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_e2
    .catchall {:try_start_df .. :try_end_e2} :catchall_e2

    :catchall_e2
    :cond_e2
    throw p1
.end method


# virtual methods
.method public debugWakeup()V
    .registers 3

    const-string v0, "\u5c0f\u667a\u5c0f\u667a"

    iput-object v0, p0, Lcn/workbuddy/r1client/SessionController;->lastWakeWord:Ljava/lang/String;

    const-string v0, "debug:adb"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcn/workbuddy/r1client/SessionController;->handleWakeup(Ljava/lang/String;Z)V

    return-void
.end method

.method public getState()Lcn/workbuddy/r1client/SessionController$State;
    .registers 2

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    return-object v0
.end method

.method public onClosed(Ljava/lang/String;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ws closed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "R1CLIENT"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    if-eqz p1, :cond_36

    const-string v0, "user-quit"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_36

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcn/workbuddy/r1client/SessionController;->cueOnDisconnect:Z

    iget-object p1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->idleAlertTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_36
    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->enterIdle()V

    return-void
.end method

.method public onConnected()V
    .registers 3

    const-string v0, "R1CLIENT"

    const-string v1, "ws connected"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ws error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "R1CLIENT"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onFrame([BI[B)V
    .registers 22

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    iget-object v4, v1, Lcn/workbuddy/r1client/SessionController;->kws:Lcn/workbuddy/r1client/KwsEngine;

    if-eqz v4, :cond_11

    iget-object v4, v1, Lcn/workbuddy/r1client/SessionController;->kws:Lcn/workbuddy/r1client/KwsEngine;

    invoke-virtual {v4, v0, v2}, Lcn/workbuddy/r1client/KwsEngine;->feed([BI)V

    :cond_11
    iget-wide v4, v1, Lcn/workbuddy/r1client/SessionController;->micDropUntilMs:J

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-eqz v8, :cond_24

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v8, v1, Lcn/workbuddy/r1client/SessionController;->micDropUntilMs:J

    cmp-long v10, v4, v8

    if-gez v10, :cond_24

    return-void

    :cond_24
    iget-object v4, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v5, Lcn/workbuddy/r1client/SessionController$State;->IDLE:Lcn/workbuddy/r1client/SessionController$State;

    const/4 v8, 0x0

    if-ne v4, v5, :cond_2d

    const/4 v4, 0x0

    goto :goto_31

    :cond_2d
    invoke-static/range {p1 .. p2}, Lcn/workbuddy/r1client/SessionController;->frameRms([BI)I

    move-result v4

    :goto_31
    iget-object v9, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    if-eq v9, v5, :cond_59

    iget v9, v1, Lcn/workbuddy/r1client/SessionController;->sessionMaxRms:I

    if-le v4, v9, :cond_3b

    iput v4, v1, Lcn/workbuddy/r1client/SessionController;->sessionMaxRms:I

    :cond_3b
    const/16 v9, 0x190

    if-le v4, v9, :cond_59

    iget v9, v1, Lcn/workbuddy/r1client/SessionController;->sessionVoicedFrames:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v1, Lcn/workbuddy/r1client/SessionController;->sessionVoicedFrames:I

    iget-object v9, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v10, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v9, v10, :cond_59

    iget-boolean v9, v1, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    if-nez v9, :cond_59

    iget-boolean v9, v1, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    if-nez v9, :cond_59

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    iput-wide v9, v1, Lcn/workbuddy/r1client/SessionController;->lastUserVoiceMs:J

    :cond_59
    iget-object v9, v1, Lcn/workbuddy/r1client/SessionController;->mic:Lcn/workbuddy/r1client/AudioCapture;

    if-eqz v9, :cond_62

    invoke-virtual {v9}, Lcn/workbuddy/r1client/AudioCapture;->rawFrameRms()I

    move-result v9

    goto :goto_63

    :cond_62
    move v9, v4

    :goto_63
    invoke-direct {v1, v9}, Lcn/workbuddy/r1client/SessionController;->noteRawLevel(I)V

    iget-object v10, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v11, Lcn/workbuddy/r1client/SessionController$State;->TTS_PLAYING:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v10, v11, :cond_b9

    sget-boolean v10, Lcn/workbuddy/r1client/SessionController;->bargeInUplink:Z

    if-eqz v10, :cond_b9

    iget-boolean v10, v1, Lcn/workbuddy/r1client/SessionController;->echoDisabled:Z

    if-nez v10, :cond_b9

    sget v10, Lcn/workbuddy/r1client/SessionController;->bargeVoiceRaw:I

    if-lt v9, v10, :cond_b9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    iget-wide v14, v1, Lcn/workbuddy/r1client/SessionController;->bargeVoiceUntilMs:J

    cmp-long v10, v12, v14

    if-ltz v10, :cond_b2

    iget v10, v1, Lcn/workbuddy/r1client/SessionController;->bargeVoiceTriggers:I

    add-int/lit8 v10, v10, 0x1

    iput v10, v1, Lcn/workbuddy/r1client/SessionController;->bargeVoiceTriggers:I

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v14, "barge-trigger #"

    invoke-direct {v10, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v14, v1, Lcn/workbuddy/r1client/SessionController;->bargeVoiceTriggers:I

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " raw="

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " (>= "

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v14, Lcn/workbuddy/r1client/SessionController;->bargeVoiceRaw:I

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ") -> uplink open 1500ms"

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_b2
    iput v9, v1, Lcn/workbuddy/r1client/SessionController;->bargeVoiceLastRaw:I

    const-wide/16 v14, 0x5dc

    add-long/2addr v12, v14

    iput-wide v12, v1, Lcn/workbuddy/r1client/SessionController;->bargeVoiceUntilMs:J

    :cond_b9
    iget-object v10, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    if-eq v10, v5, :cond_174

    iget v10, v1, Lcn/workbuddy/r1client/SessionController;->sessRawMax:I

    if-le v9, v10, :cond_c3

    iput v9, v1, Lcn/workbuddy/r1client/SessionController;->sessRawMax:I

    :cond_c3
    iget-object v10, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v10, v11, :cond_e0

    iget v10, v1, Lcn/workbuddy/r1client/SessionController;->sessRawTtsMax:I

    if-le v9, v10, :cond_cd

    iput v9, v1, Lcn/workbuddy/r1client/SessionController;->sessRawTtsMax:I

    :cond_cd
    iget-wide v12, v1, Lcn/workbuddy/r1client/SessionController;->sessRawTtsSum:J

    int-to-long v14, v9

    add-long/2addr v12, v14

    iput-wide v12, v1, Lcn/workbuddy/r1client/SessionController;->sessRawTtsSum:J

    iget v10, v1, Lcn/workbuddy/r1client/SessionController;->sessRawTtsN:I

    add-int/lit8 v10, v10, 0x1

    iput v10, v1, Lcn/workbuddy/r1client/SessionController;->sessRawTtsN:I

    iget-wide v12, v1, Lcn/workbuddy/r1client/SessionController;->sessUpTtsSum:J

    int-to-long v14, v4

    add-long/2addr v12, v14

    iput-wide v12, v1, Lcn/workbuddy/r1client/SessionController;->sessUpTtsSum:J

    goto :goto_102

    :cond_e0
    iget-object v10, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v12, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v10, v12, :cond_102

    iget-boolean v10, v1, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    if-nez v10, :cond_102

    iget v10, v1, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceMax:I

    if-le v9, v10, :cond_f0

    iput v9, v1, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceMax:I

    :cond_f0
    iget-wide v12, v1, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceSum:J

    int-to-long v14, v9

    add-long/2addr v12, v14

    iput-wide v12, v1, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceSum:J

    iget v10, v1, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceN:I

    add-int/lit8 v10, v10, 0x1

    iput v10, v1, Lcn/workbuddy/r1client/SessionController;->sessRawVoiceN:I

    iget-wide v12, v1, Lcn/workbuddy/r1client/SessionController;->sessUpVoiceSum:J

    int-to-long v14, v4

    add-long/2addr v12, v14

    iput-wide v12, v1, Lcn/workbuddy/r1client/SessionController;->sessUpVoiceSum:J

    :cond_102
    :goto_102
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    iget-wide v14, v1, Lcn/workbuddy/r1client/SessionController;->rawProbeLastMs:J

    cmp-long v10, v14, v6

    if-eqz v10, :cond_116

    iget-wide v14, v1, Lcn/workbuddy/r1client/SessionController;->rawProbeLastMs:J

    sub-long v14, v12, v14

    const-wide/16 v16, 0x96

    cmp-long v10, v14, v16

    if-ltz v10, :cond_174

    :cond_116
    iput-wide v12, v1, Lcn/workbuddy/r1client/SessionController;->rawProbeLastMs:J

    iget-object v10, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v10, v11, :cond_128

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/SessionController;->bargeInAllowed()Z

    move-result v10

    if-eqz v10, :cond_125

    const-string v10, "TTS-voice"

    goto :goto_13a

    :cond_125
    const-string v10, "TTS-sup"

    goto :goto_13a

    :cond_128
    iget-object v10, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v11, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v10, v11, :cond_138

    iget-boolean v10, v1, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    if-eqz v10, :cond_135

    const-string v10, "LIS-sup"

    goto :goto_13a

    :cond_135
    const-string v10, "LIS"

    goto :goto_13a

    :cond_138
    const-string v10, "oth"

    :goto_13a
    iget-object v11, v1, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    if-eqz v11, :cond_145

    iget-object v11, v1, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    invoke-virtual {v11}, Lcn/workbuddy/r1client/TtsPlayer;->bufferMsNow()I

    move-result v11

    goto :goto_146

    :cond_145
    const/4 v11, -0x2

    :goto_146
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "raw probe "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " raw="

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " up="

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " buf="

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "R1CLIENT"

    invoke-static {v10, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v9}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_174
    iget-boolean v9, v1, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    if-eqz v9, :cond_219

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    iget-wide v11, v1, Lcn/workbuddy/r1client/SessionController;->echoGateArmedMs:J

    sub-long v11, v9, v11

    iget-object v13, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v13, v5, :cond_189

    iput-boolean v8, v1, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    :cond_186
    :goto_186
    iput v8, v1, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    goto :goto_1be

    :cond_189
    sget-wide v13, Lcn/workbuddy/r1client/SessionController;->echoGateHoldMs:J

    cmp-long v15, v11, v13

    if-gez v15, :cond_190

    goto :goto_186

    :cond_190
    sget v13, Lcn/workbuddy/r1client/SessionController;->echoRms:I

    if-ge v4, v13, :cond_186

    iget v13, v1, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    add-int/lit8 v13, v13, 0x1

    iput v13, v1, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    sget v14, Lcn/workbuddy/r1client/SessionController;->echoClearFrames:I

    if-lt v13, v14, :cond_1be

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "quiet "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v14, v1, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " frames @held"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v14, "ms"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v13}, Lcn/workbuddy/r1client/SessionController;->releaseEchoGate(Ljava/lang/String;)V

    :cond_1be
    :goto_1be
    iget-boolean v13, v1, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    if-eqz v13, :cond_1e0

    sget-wide v13, Lcn/workbuddy/r1client/SessionController;->echoGateMaxMs:J

    cmp-long v15, v11, v13

    if-ltz v15, :cond_1e0

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "timeout "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v14, Lcn/workbuddy/r1client/SessionController;->echoGateMaxMs:J

    invoke-virtual {v13, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v14, "ms (mic still loud)"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v13}, Lcn/workbuddy/r1client/SessionController;->releaseEchoGate(Ljava/lang/String;)V

    :cond_1e0
    iget-boolean v13, v1, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    if-eqz v13, :cond_219

    iget-wide v2, v1, Lcn/workbuddy/r1client/SessionController;->echoProbeLastMs:J

    sub-long v2, v9, v2

    const-wide/16 v5, 0x1f4

    cmp-long v0, v2, v5

    if-ltz v0, :cond_218

    iput-wide v9, v1, Lcn/workbuddy/r1client/SessionController;->echoProbeLastMs:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "echoGate probe rms="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " held="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms quietRun="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "R1CLIENT"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_218
    return-void

    :cond_219
    iget-object v4, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v9, Lcn/workbuddy/r1client/SessionController$State;->CONNECTING:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v4, v9, :cond_226

    invoke-direct/range {p0 .. p3}, Lcn/workbuddy/r1client/SessionController;->stashPending([BI[B)V

    invoke-direct {v1, v3}, Lcn/workbuddy/r1client/SessionController;->probeStereo([B)V

    return-void

    :cond_226
    iget-boolean v4, v1, Lcn/workbuddy/r1client/SessionController;->alwaysOnRequested:Z

    if-eqz v4, :cond_24f

    iget-object v4, v1, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    monitor-enter v4

    :try_start_22d
    iget-object v9, v1, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    invoke-virtual {v9}, Ljava/util/ArrayDeque;->size()I

    move-result v9

    sget v10, Lcn/workbuddy/r1client/SessionController;->prewakeFrames:I

    if-lt v9, v10, :cond_23c

    iget-object v9, v1, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    invoke-virtual {v9}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    :cond_23c
    new-array v9, v2, [B

    invoke-static {v0, v8, v9, v8, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v8, v1, Lcn/workbuddy/r1client/SessionController;->preWake:Ljava/util/ArrayDeque;

    invoke-virtual {v8, v9}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    monitor-exit v4
    :try_end_247
    .catchall {:try_start_22d .. :try_end_247} :catchall_24c

    iget-object v4, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v4, v5, :cond_24f

    return-void

    :catchall_24c
    move-exception v0

    :try_start_24d
    monitor-exit v4
    :try_end_24e
    .catchall {:try_start_24d .. :try_end_24e} :catchall_24c

    throw v0

    :cond_24f
    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/SessionController;->bargeInAllowed()Z

    move-result v4

    iget-boolean v5, v1, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    if-nez v5, :cond_2ca

    iget-object v5, v1, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v8, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    if-eq v5, v8, :cond_260

    if-nez v4, :cond_260

    goto :goto_2ca

    :cond_260
    iget-boolean v4, v1, Lcn/workbuddy/r1client/SessionController;->flushing:Z

    if-eqz v4, :cond_268

    invoke-direct/range {p0 .. p3}, Lcn/workbuddy/r1client/SessionController;->stashPending([BI[B)V

    return-void

    :cond_268
    invoke-direct/range {p0 .. p1}, Lcn/workbuddy/r1client/SessionController;->dumpUplinkPcm([B)V

    iget-boolean v4, v1, Lcn/workbuddy/r1client/SessionController;->probeArmed:Z

    if-eqz v4, :cond_272

    invoke-direct/range {p0 .. p2}, Lcn/workbuddy/r1client/SessionController;->shadowAdd([BI)V

    :cond_272
    invoke-direct {v1, v3}, Lcn/workbuddy/r1client/SessionController;->probeStereo([B)V

    iget-object v3, v1, Lcn/workbuddy/r1client/SessionController;->opus:Lcn/workbuddy/r1client/OpusCodec;

    invoke-virtual {v3, v0, v2}, Lcn/workbuddy/r1client/OpusCodec;->encode([BI)[B

    move-result-object v0

    if-eqz v0, :cond_2ca

    iget-object v2, v1, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v2, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendAudio([B)Z

    move-result v0

    if-eqz v0, :cond_2ca

    iget-wide v2, v1, Lcn/workbuddy/r1client/SessionController;->latFirstUplinkMs:J

    cmp-long v0, v2, v6

    if-nez v0, :cond_2ca

    iget-wide v2, v1, Lcn/workbuddy/r1client/SessionController;->wakeMs:J

    cmp-long v0, v2, v6

    if-lez v0, :cond_2ca

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v1, Lcn/workbuddy/r1client/SessionController;->latFirstUplinkMs:J

    iget-wide v2, v1, Lcn/workbuddy/r1client/SessionController;->latFirstUplinkMs:J

    iget-wide v4, v1, Lcn/workbuddy/r1client/SessionController;->wakeMs:J

    sub-long/2addr v2, v4

    const-string v0, "R1CLIENT"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "lat: wake->first-uplink = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "ms"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "lat: wake->first-uplink = "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_2ca
    :goto_2ca
    return-void
.end method

.method public onHandshakeDone()V
    .registers 7

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->IDLE:Lcn/workbuddy/r1client/SessionController$State;

    const-string v2, "R1CLIENT"

    if-ne v0, v1, :cond_18

    const-string v0, "handshake while IDLE (server probe, no session waiting) -> keep IDLE, close probe socket; next wake = fresh session"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    const-string v1, "ipp-probe-done"

    invoke-virtual {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->close(Ljava/lang/String;)V

    return-void

    :cond_18
    const-string v0, "handshake done -> LISTENING"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->touchDownlink()V

    sget-object v0, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    invoke-direct {p0, v0}, Lcn/workbuddy/r1client/SessionController;->setState(Lcn/workbuddy/r1client/SessionController$State;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendStartListening()V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->pendingWakeReport:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, p0, Lcn/workbuddy/r1client/SessionController;->pendingWakeReport:Ljava/lang/String;

    if-eqz v0, :cond_5b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5b

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v1, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendWakeWordDetected(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "wake word reported (listen/detect text=\""

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_5b
    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->wakeMs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_92

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->wakeMs:J

    sub-long/2addr v0, v3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "lat: wake->handshake = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "ms"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_92
    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->flushPending()V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->armNoTtsWatchdog()V

    return-void
.end method

.method public onKeyword(Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController;->lastWakeWord:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "kws:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcn/workbuddy/r1client/SessionController;->handleWakeup(Ljava/lang/String;Z)V

    return-void
.end method

.method public onStt(Ljava/lang/String;)V
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "STT: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "R1CLIENT"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {p1}, Lcn/workbuddy/r1client/PlayerBridge;->noteUtterance(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->disarmWakeProbe()V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->clearShadow()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->sttThisTurn:Z

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->busyOn()V

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancel()V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->touchDownlink()V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->TTS_PLAYING:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v0, v1, :cond_40

    invoke-direct {p0, p1}, Lcn/workbuddy/r1client/SessionController;->serverBargeIn(Ljava/lang/String;)V

    :cond_40
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->latSttMs:J

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->wakeMs:J

    const-wide/16 v3, 0x0

    cmp-long p1, v0, v3

    if-lez p1, :cond_7b

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->latSttMs:J

    iget-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->wakeMs:J

    sub-long/2addr v0, v3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "lat: wake->STT = "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "ms"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_7b
    return-void
.end method

.method public onTtsAudio([B)V
    .registers 11

    if-eqz p1, :cond_cc

    array-length v0, p1

    if-nez v0, :cond_7

    goto/16 :goto_cc

    :cond_7
    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->touchDownlink()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->lastTtsFrameMs:J

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->latFirstTtsMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_bb

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->latFirstTtsMs:J

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->latSttMs:J

    const-string v4, "R1CLIENT"

    const-string v5, "ms"

    cmp-long v6, v0, v2

    if-lez v6, :cond_53

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->latFirstTtsMs:J

    iget-wide v6, p0, Lcn/workbuddy/r1client/SessionController;->latSttMs:J

    sub-long/2addr v0, v6

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "lat: STT->tts-frame1 = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_53
    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->wakeMs:J

    cmp-long v6, v0, v2

    if-lez v6, :cond_88

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->latFirstTtsMs:J

    iget-wide v6, p0, Lcn/workbuddy/r1client/SessionController;->wakeMs:J

    sub-long/2addr v0, v6

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "lat: wake->tts-frame1 = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, "ms (first-turn total)"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iput-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->wakeMs:J

    :cond_88
    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->lastTtsStopMs:J

    cmp-long v6, v0, v2

    if-lez v6, :cond_bb

    iget-wide v0, p0, Lcn/workbuddy/r1client/SessionController;->latFirstTtsMs:J

    iget-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->lastTtsStopMs:J

    sub-long/2addr v0, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "lat: tts-stop->tts-frame1 = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "ms (turnaround)"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_bb
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    if-nez v0, :cond_c0

    return-void

    :cond_c0
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->opus:Lcn/workbuddy/r1client/OpusCodec;

    array-length v2, p1

    invoke-virtual {v1, p1, v2}, Lcn/workbuddy/r1client/OpusCodec;->decode([BI)[B

    move-result-object p1

    if-eqz p1, :cond_cc

    invoke-virtual {v0, p1}, Lcn/workbuddy/r1client/TtsPlayer;->push([B)V

    :cond_cc
    :goto_cc
    return-void
.end method

.method public onTtsStart()V
    .registers 18

    move-object/from16 v0, p0

    const-string v1, "TTS start"

    const-string v2, "R1CLIENT"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "TTS start (heard:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/SessionController;->voiceStats()Ljava/lang/String;

    move-result-object v3

    const-string v4, ")"

    .line 0
    invoke-static {v1, v3, v4}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 0
    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->noteServerTts()V

    iget-object v1, v0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v3, v0, Lcn/workbuddy/r1client/SessionController;->noTtsWatchdog:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, v0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v3, v0, Lcn/workbuddy/r1client/SessionController;->idleAlertTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/SessionController;->disarmWakeProbe()V

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/SessionController;->clearShadow()V

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/SessionController;->touchDownlink()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-object v1, v0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v5, v0, Lcn/workbuddy/r1client/SessionController;->farewellEndTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    iget-wide v5, v0, Lcn/workbuddy/r1client/SessionController;->lastTtsStopMs:J

    const-wide/16 v7, -0x1

    const-wide/16 v9, 0x0

    cmp-long v11, v5, v9

    if-lez v11, :cond_54

    iget-wide v5, v0, Lcn/workbuddy/r1client/SessionController;->lastTtsStopMs:J

    sub-long v5, v3, v5

    goto :goto_55

    :cond_54
    move-wide v5, v7

    :goto_55
    iget-wide v11, v0, Lcn/workbuddy/r1client/SessionController;->lastUserVoiceMs:J

    cmp-long v13, v11, v9

    if-lez v13, :cond_5f

    iget-wide v7, v0, Lcn/workbuddy/r1client/SessionController;->lastUserVoiceMs:J

    sub-long v7, v3, v7

    :cond_5f
    iget-boolean v11, v0, Lcn/workbuddy/r1client/SessionController;->sttThisTurn:Z

    const/4 v12, 0x1

    if-nez v11, :cond_95

    sget v11, Lcn/workbuddy/r1client/SessionController;->farewellIdleSec:I

    int-to-long v13, v11

    const-wide/16 v15, 0x3e8

    mul-long v13, v13, v15

    cmp-long v11, v5, v13

    if-ltz v11, :cond_95

    iput-boolean v12, v0, Lcn/workbuddy/r1client/SessionController;->serverFarewell:Z

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "TTS start with NO stt this turn, "

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    div-long/2addr v5, v15

    invoke-virtual {v11, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "s after last tts stop (mic quiet "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-long/2addr v7, v15

    invoke-virtual {v11, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "s) -> treated as server idle-farewell (session ends after playback)"

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v5}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    goto :goto_97

    :cond_95
    iput-boolean v1, v0, Lcn/workbuddy/r1client/SessionController;->serverFarewell:Z

    :goto_97
    iput-wide v3, v0, Lcn/workbuddy/r1client/SessionController;->lastTtsFrameMs:J

    iget-object v5, v0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v6, v0, Lcn/workbuddy/r1client/SessionController;->ttsStaleCheck:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v5, v0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v6, v0, Lcn/workbuddy/r1client/SessionController;->ttsStaleCheck:Ljava/lang/Runnable;

    const-wide/16 v7, 0x7d0

    invoke-virtual {v5, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sget-object v5, Lcn/workbuddy/r1client/SessionController$State;->TTS_PLAYING:Lcn/workbuddy/r1client/SessionController$State;

    invoke-direct {v0, v5}, Lcn/workbuddy/r1client/SessionController;->setState(Lcn/workbuddy/r1client/SessionController$State;)V

    iput-wide v3, v0, Lcn/workbuddy/r1client/SessionController;->ttsStartElapsed:J

    iput-wide v9, v0, Lcn/workbuddy/r1client/SessionController;->latFirstTtsMs:J

    iput-boolean v1, v0, Lcn/workbuddy/r1client/SessionController;->echoGateOn:Z

    iput v1, v0, Lcn/workbuddy/r1client/SessionController;->echoQuietRun:I

    iget-object v3, v0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v4, v0, Lcn/workbuddy/r1client/SessionController;->resumeUplinkTask:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-boolean v3, Lcn/workbuddy/r1client/SessionController;->bargeInUplink:Z

    if-eqz v3, :cond_c7

    iget-boolean v3, v0, Lcn/workbuddy/r1client/SessionController;->echoDisabled:Z

    if-eqz v3, :cond_c6

    goto :goto_c7

    :cond_c6
    const/4 v12, 0x0

    :cond_c7
    :goto_c7
    iput-boolean v12, v0, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    iput v1, v0, Lcn/workbuddy/r1client/SessionController;->vadRun:I

    iput-wide v9, v0, Lcn/workbuddy/r1client/SessionController;->vadProbeLastMs:J

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancel()V

    iget-object v1, v0, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    if-eqz v1, :cond_da

    iget-object v1, v0, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    invoke-virtual {v1}, Lcn/workbuddy/r1client/TtsPlayer;->onTtsStart()V

    goto :goto_df

    :cond_da
    const-string v1, "TTS start but player is null (degraded), skip"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_df
    return-void
.end method

.method public onTtsStop()V
    .registers 11

    const-string v0, "R1CLIENT"

    const-string v1, "TTS stop"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->busyOff()V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->ttsStaleCheck:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->touchDownlink()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcn/workbuddy/r1client/SessionController;->lastTtsStopMs:J

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->sttThisTurn:Z

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->armEchoGate()V

    sget-boolean v2, Lcn/workbuddy/r1client/SessionController;->bargeInUplink:Z

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_85

    iget-wide v6, p0, Lcn/workbuddy/r1client/SessionController;->ttsStartElapsed:J

    cmp-long v2, v6, v3

    if-lez v2, :cond_85

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iget-wide v8, p0, Lcn/workbuddy/r1client/SessionController;->ttsStartElapsed:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x7d0

    cmp-long v2, v6, v8

    if-ltz v2, :cond_5d

    iget-boolean v2, p0, Lcn/workbuddy/r1client/SessionController;->echoDisabled:Z

    if-nez v2, :cond_45

    iget v2, p0, Lcn/workbuddy/r1client/SessionController;->echoLoopStrikes:I

    if-eqz v2, :cond_85

    :cond_45
    iput v1, p0, Lcn/workbuddy/r1client/SessionController;->echoLoopStrikes:I

    iput-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->echoDisabled:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v8, "echo-loop watchdog reset (tts lasted "

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "ms)"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_82

    :cond_5d
    iget v2, p0, Lcn/workbuddy/r1client/SessionController;->echoLoopStrikes:I

    add-int/2addr v2, v5

    iput v2, p0, Lcn/workbuddy/r1client/SessionController;->echoLoopStrikes:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v8, "echo-loop? short tts "

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "ms (strike "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcn/workbuddy/r1client/SessionController;->echoLoopStrikes:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "/3) \u2014 v1.3.126 log-only, barge-in kept ON"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_82
    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_85
    iput-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->ttsStartElapsed:J

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    if-eqz v2, :cond_90

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    invoke-virtual {v2}, Lcn/workbuddy/r1client/TtsPlayer;->onTtsEnd()V

    :cond_90
    iget-boolean v2, p0, Lcn/workbuddy/r1client/SessionController;->serverFarewell:Z

    const-string v6, "s listen idle)"

    const-wide/16 v7, 0x3e8

    if-eqz v2, :cond_dc

    iput-boolean v1, p0, Lcn/workbuddy/r1client/SessionController;->serverFarewell:Z

    iput-boolean v5, p0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    iput-boolean v5, p0, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    invoke-direct {p0, v1}, Lcn/workbuddy/r1client/SessionController;->setState(Lcn/workbuddy/r1client/SessionController$State;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->noTtsWatchdog:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->idleAlertTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->farewellEndTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController;->farewellEndTask:Ljava/lang/Runnable;

    const-wide/16 v3, 0x320

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "server farewell -> end session after playback (skip "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->listenIdleMs:J

    div-long/2addr v2, v7

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_dc
    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->continuousOn()Z

    move-result v1

    const-string v2, "tts-stop"

    if-nez v1, :cond_134

    iput-boolean v5, p0, Lcn/workbuddy/r1client/SessionController;->farewellActive:Z

    const-string v1, "one-shot"

    iput-object v1, p0, Lcn/workbuddy/r1client/SessionController;->endCloseReason:Ljava/lang/String;

    iput-boolean v5, p0, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    invoke-direct {p0, v1}, Lcn/workbuddy/r1client/SessionController;->setState(Lcn/workbuddy/r1client/SessionController$State;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->resumeUplinkTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->noTtsWatchdog:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->idleAlertTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->farewellEndTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->farewellEndTask:Ljava/lang/Runnable;

    const-wide/16 v4, 0x12c

    invoke-virtual {v1, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "one-shot mode (\u8fde\u7eed\u5bf9\u8bdd\u5df2\u5173) -> end session after playback (skip "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->listenIdleMs:J

    div-long/2addr v3, v7

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {v2}, Lcn/workbuddy/r1client/MusicResume;->onTurnEnded(Ljava/lang/String;)V

    return-void

    :cond_134
    iput-boolean v5, p0, Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    invoke-direct {p0, v1}, Lcn/workbuddy/r1client/SessionController;->setState(Lcn/workbuddy/r1client/SessionController$State;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendStartListening()V

    const-string v1, "TTS stop -> re-arm listening (listen start re-sent)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iput-wide v3, p0, Lcn/workbuddy/r1client/SessionController;->resumeWaitedMs:J

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->resumeUplinkTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-boolean v1, Lcn/workbuddy/r1client/SessionController;->halfDuplex:Z

    if-eqz v1, :cond_158

    const-string v1, "half-duplex(strict): uplink muted until wake word (STT disabled)"

    goto :goto_163

    :cond_158
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController;->resumeUplinkTask:Ljava/lang/Runnable;

    const-wide/16 v4, 0x96

    invoke-virtual {v1, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-string v1, "TTS stop -> uplink auto-resume armed (no wake word needed)"

    :goto_163
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->idleWindowMs()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcn/workbuddy/r1client/SessionController;->armNoTtsWatchdog(J)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/SessionController;->scheduleIdleAlert()V

    invoke-static {v2}, Lcn/workbuddy/r1client/MusicResume;->onTurnEnded(Ljava/lang/String;)V

    return-void
.end method

.method public onWakeup(Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController;->lastWakeWord:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bus:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcn/workbuddy/r1client/SessionController;->handleWakeup(Ljava/lang/String;Z)V

    return-void
.end method

.method public rawLevel()I
    .registers 2

    iget v0, p0, Lcn/workbuddy/r1client/SessionController;->rawLast:I

    return v0
.end method

.method public rawPeakLevel()I
    .registers 6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcn/workbuddy/r1client/SessionController;->rawPeakMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v4, v0, v2

    if-lez v4, :cond_f

    const/4 v0, 0x0

    goto :goto_11

    :cond_f
    iget v0, p0, Lcn/workbuddy/r1client/SessionController;->rawPeak:I

    :goto_11
    return v0
.end method

.method public release()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController;->uscUnmute:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->uscMuted:Z

    if-eqz v0, :cond_11

    const/4 v0, 0x0

    const-string v1, "service release"

    invoke-direct {p0, v0, v1}, Lcn/workbuddy/r1client/SessionController;->setMediaMute(ZLjava/lang/String;)V

    :cond_11
    return-void
.end method

.method public setKws(Lcn/workbuddy/r1client/KwsEngine;)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController;->kws:Lcn/workbuddy/r1client/KwsEngine;

    if-nez p1, :cond_7

    const-string p1, "disabled"

    goto :goto_9

    :cond_7
    const-string p1, "enabled"

    :goto_9
    const-string v0, "setKws: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "R1CLIENT"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setListenIdleMs(J)V
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_8

    iput-wide p1, p0, Lcn/workbuddy/r1client/SessionController;->listenIdleMs:J

    :cond_8
    return-void
.end method

.method public setPlayer(Lcn/workbuddy/r1client/TtsPlayer;)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;

    if-nez p1, :cond_7

    const-string p1, "null"

    goto :goto_9

    :cond_7
    const-string p1, "attached"

    :goto_9
    const-string v0, "setPlayer: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "R1CLIENT"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public startAlwaysOnMic()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/workbuddy/r1client/SessionController;->alwaysOnRequested:Z

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController;->micHandler:Landroid/os/Handler;

    new-instance v1, Lcn/workbuddy/r1client/SessionController$6;

    invoke-direct {v1, p0}, Lcn/workbuddy/r1client/SessionController$6;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
