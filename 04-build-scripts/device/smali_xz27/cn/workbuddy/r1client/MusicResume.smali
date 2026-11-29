.class public final Lcn/workbuddy/r1client/MusicResume;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final PROBE_DEADLINE_MS:J = 0xbb8L

.field private static final RESUME:Ljava/lang/Runnable;

.field private static final RESUME_DELAY_MS:J = 0x0L

.field private static final RESUME_MAX_TTS_WAIT_MS:J = 0x3a98L

.field private static final RESUME_TTS_POLL_MS:J = 0xc8L

.field private static final TAG:Ljava/lang/String; = "R1CLIENT/Music"

.field private static volatile deferMusicActive:Z = false

.field private static volatile deferPending:Z = false

.field private static volatile enabled:Z = true

.field private static volatile fired:Z = false

.field private static h:Landroid/os/Handler; = null

.field private static volatile pending:Z = false

.field private static volatile resumeWaitMs:J = 0x0L

.field private static volatile selfPause:Z = false

.field private static volatile selfPaused:Z = false

.field private static volatile serverTtsSeen:Z = false

.field private static volatile sessionActive:Z = false

.field private static volatile ttsPause:Z = false

.field private static volatile ttsRef:Lcn/workbuddy/r1client/TtsPlayer; = null

.field private static volatile userPaused:Z = false

.field private static volatile wakeCueTs:J = 0x0L

.field private static volatile yieldTrusted:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcn/workbuddy/r1client/MusicResume$1;

    invoke-direct {v0}, Lcn/workbuddy/r1client/MusicResume$1;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/MusicResume;->RESUME:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->enabled:Z

    return v0
.end method

.method static synthetic access$100()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    return v0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    sput-boolean p0, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    return p0
.end method

.method static synthetic access$200()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->userPaused:Z

    return v0
.end method

.method static synthetic access$300()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->fired:Z

    return v0
.end method

.method static synthetic access$302(Z)Z
    .registers 1

    sput-boolean p0, Lcn/workbuddy/r1client/MusicResume;->fired:Z

    return p0
.end method

.method static synthetic access$400()Z
    .registers 1

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->ttsAudible()Z

    move-result v0

    return v0
.end method

.method static synthetic access$500()J
    .registers 2

    sget-wide v0, Lcn/workbuddy/r1client/MusicResume;->resumeWaitMs:J

    return-wide v0
.end method

.method static synthetic access$502(J)J
    .registers 2

    sput-wide p0, Lcn/workbuddy/r1client/MusicResume;->resumeWaitMs:J

    return-wide p0
.end method

.method static synthetic access$514(J)J
    .registers 4

    sget-wide v0, Lcn/workbuddy/r1client/MusicResume;->resumeWaitMs:J

    add-long/2addr v0, p0

    sput-wide v0, Lcn/workbuddy/r1client/MusicResume;->resumeWaitMs:J

    return-wide v0
.end method

.method static synthetic access$600()Landroid/os/Handler;
    .registers 1

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->handler()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method public static bindTtsPlayer(Lcn/workbuddy/r1client/TtsPlayer;)V
    .registers 1

    sput-object p0, Lcn/workbuddy/r1client/MusicResume;->ttsRef:Lcn/workbuddy/r1client/TtsPlayer;

    return-void
.end method

.method public static cancel()V
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/MusicResume;->h:Landroid/os/Handler;

    if-eqz v0, :cond_9

    sget-object v1, Lcn/workbuddy/r1client/MusicResume;->RESUME:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_9
    const-wide/16 v0, 0x0

    sput-wide v0, Lcn/workbuddy/r1client/MusicResume;->resumeWaitMs:J

    return-void
.end method

.method static cancelDefer()V
    .registers 1

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->deferPending:Z

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->yieldTrusted:Z

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->deferMusicActive:Z

    return-void
.end method

.method private static clearStaleUserPause(Ljava/lang/String;)V
    .registers 3

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->userPaused:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isSoftPlayingFresh()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    :cond_c
    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->userPaused:Z

    const-string v0, "music \u8ba9\u8def("

    const-string v1, "): \u5a92\u4f53\u786e\u5b9e\u5728\u64ad \u21d2 \u65e7\u7684\u300c\u663e\u5f0f\u6682\u505c\u300d\u6807\u8bb0\u5df2\u8fc7\u671f\uff0c\u6e05\u6389\u540e\u7167\u5e38\u8ba9\u8def"

    .line 0
    invoke-static {v0, p0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 0
    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static deferPause()V
    .registers 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->deferPause(Z)V

    return-void
.end method

.method public static deferPause(Z)V
    .registers 5

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->enabled:Z

    if-nez v0, :cond_19

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->pauseMusic()Z

    move-result p0

    if-eqz p0, :cond_d

    const-string p0, "sent"

    goto :goto_f

    :cond_d
    const-string p0, "msgcenter FAIL"

    :goto_f
    const-string v0, "music deferPause: \u603b\u5f00\u5173\u5173 \u21d2 \u7acb\u5373\u6682\u505c\uff08\u539f\u5382\u884c\u4e3a\uff09: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_19
    const-string v0, "defer"

    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->clearStaleUserPause(Ljava/lang/String;)V

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->userPaused:Z

    if-eqz v0, :cond_28

    const-string p0, "music deferPause skip: \u7528\u6237\u663e\u5f0f\u6682\u505c\u8fc7\uff0c\u4e0d\u6302\u8d77\u8ba9\u8def"

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_28
    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->ttsPause:Z

    if-nez v0, :cond_35

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    const-string p0, "music deferPause skip: \u8bf4\u8bdd\u6682\u505c\u5f00\u5173\u5173\u7740 \u21d2 \u5524\u9192\u4e0d\u8ba9\u8def\uff08\u97f3\u4e50\u7ee7\u7eed\u64ad\uff0c\u5c0f\u667a\u58f0\u97f3\u53e0\u5728\u4e0a\u9762\uff09"

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_35
    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->deferPending:Z

    const-string v1, "R1CLIENT/Music"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_67

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->yieldTrusted:Z

    if-nez v0, :cond_43

    if-eqz p0, :cond_44

    :cond_43
    const/4 v2, 0x1

    :cond_44
    sput-boolean v2, Lcn/workbuddy/r1client/MusicResume;->yieldTrusted:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "deferPause: \u5df2\u6709\u6302\u8d77\uff0c\u5408\u5e76 trusted="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "\uff08\u4fdd\u7559\u5524\u9192\u77ac\u95f4 musicActive="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p0, Lcn/workbuddy/r1client/MusicResume;->deferMusicActive:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "\uff09"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_67
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isMusicActive()Z

    move-result v0

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->deferMusicActive:Z

    sput-boolean v3, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    sput-boolean v2, Lcn/workbuddy/r1client/MusicResume;->fired:Z

    sput-boolean v3, Lcn/workbuddy/r1client/MusicResume;->deferPending:Z

    sput-boolean p0, Lcn/workbuddy/r1client/MusicResume;->yieldTrusted:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "deferPause: \u97f3\u4e50\u7ee7\u7eed\u64ad\uff0c\u5c0f\u667a\u5f00\u53e3\u624d\u6682\u505c (trusted="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " musicActive="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcn/workbuddy/r1client/MusicResume;->deferMusicActive:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "music deferPause (\u5524\u9192\u8ba9\u8def\u6302\u8d77\uff1a\u97f3\u4e50\u7ee7\u7eed\u64ad\uff0c\u5c0f\u667a\u5f00\u53e3\u5373\u6682\u505c\uff1btrusted="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " \u5524\u9192\u77ac\u95f4\u771f\u72b6\u6001musicActive="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p0, Lcn/workbuddy/r1client/MusicResume;->deferMusicActive:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method private static handler()Landroid/os/Handler;
    .registers 3

    sget-object v0, Lcn/workbuddy/r1client/MusicResume;->h:Landroid/os/Handler;

    if-nez v0, :cond_1b

    const-class v0, Lcn/workbuddy/r1client/MusicResume;

    monitor-enter v0

    :try_start_7
    sget-object v1, Lcn/workbuddy/r1client/MusicResume;->h:Landroid/os/Handler;

    if-nez v1, :cond_16

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcn/workbuddy/r1client/MusicResume;->h:Landroid/os/Handler;

    :cond_16
    monitor-exit v0

    goto :goto_1b

    :catchall_18
    move-exception v1

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_18

    throw v1

    :cond_1b
    :goto_1b
    sget-object v0, Lcn/workbuddy/r1client/MusicResume;->h:Landroid/os/Handler;

    return-object v0
.end method

.method private static inWakeCue()Z
    .registers 5

    sget-wide v0, Lcn/workbuddy/r1client/MusicResume;->wakeCueTs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1b

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->serverTtsSeen:Z

    if-nez v0, :cond_1b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcn/workbuddy/r1client/MusicResume;->wakeCueTs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long v4, v0, v2

    if-gez v4, :cond_1b

    const/4 v0, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    :goto_1c
    return v0
.end method

.method static isEnabled()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->enabled:Z

    return v0
.end method

.method public static isPending()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    return v0
.end method

.method static isSelfPause()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->selfPause:Z

    return v0
.end method

.method public static isSessionActive()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->sessionActive:Z

    return v0
.end method

.method static isTtsPause()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->ttsPause:Z

    return v0
.end method

.method public static markPaused()V
    .registers 1

    const-string v0, "wakeup"

    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->markPaused(Ljava/lang/String;)V

    return-void
.end method

.method public static markPaused(Ljava/lang/String;)V
    .registers 2

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/MusicResume;->markPaused(Ljava/lang/String;Z)V

    return-void
.end method

.method public static markPaused(Ljava/lang/String;Z)V
    .registers 4

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->enabled:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->fired:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "markPaused("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "): \u97f3\u4e50\u8ba9\u8def\uff0c\u5c0f\u667a\u8bf4\u5b8c\u8bdd\u7531\u6211\u4eec\u63a5\u56de"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_1f

    const-string v1, ""

    goto :goto_21

    :cond_1f
    const-string v1, "  \u2605 pause \u672a\u53d1\u51fa(msgcenter \u672a\u5c31\u7eea)"

    :goto_21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "R1CLIENT/Music"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "music markPaused("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ") \u2192 pause "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_41

    const-string p0, "sent"

    goto :goto_43

    :cond_41
    const-string p0, "\u2605FAIL(msgcenter \u672a\u5c31\u7eea\uff0c\u97f3\u4e50\u5176\u5b9e\u6ca1\u505c)"

    :goto_43
    const-string p1, " + \u5f85\u6062\u590d"

    .line 0
    invoke-static {v0, p0, p1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 0
    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static markResumed()V
    .registers 2

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->fired:Z

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->selfPaused:Z

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancel()V

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    const-string v0, "R1CLIENT/Music"

    const-string v1, "markResumed: \u539f\u5382\u5df2\u81ea\u884c\u6062\u590d"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "music markResumed (\u539f\u5382 doResume \u2192 startPlay, \u6211\u4eec\u4e0d\u7528\u7ba1)"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static markStopped()V
    .registers 2

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->selfPaused:Z

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancel()V

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    const-string v0, "R1CLIENT/Music"

    const-string v1, "markStopped: \u97f3\u4e50\u88ab\u505c\u6b62\uff0c\u4e0d\u6062\u590d"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "music markStopped (doFinishAllInterrupt \u2192 stop, \u4e0d\u6062\u590d)"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static noteServerTts()V
    .registers 1

    const/4 v0, 0x1

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->serverTtsSeen:Z

    return-void
.end method

.method public static noteUserPause()V
    .registers 2

    const/4 v0, 0x1

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->userPaused:Z

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->selfPaused:Z

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancel()V

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    const-string v0, "R1CLIENT/Music"

    const-string v1, "noteUserPause: \u7528\u6237\u663e\u5f0f\u6682\u505c/\u505c\u6b62 \u21d2 \u4e0d\u81ea\u52a8\u6062\u590d"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "music noteUserPause (\u7528\u6237\u8bf4\u4e86\u6682\u505c/\u505c\u6b62 \u21d2 \u672c\u8f6e\u4e0d\u81ea\u52a8\u6062\u590d)"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static noteUserPlay()V
    .registers 1

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->userPaused:Z

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->fired:Z

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->selfPaused:Z

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancel()V

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    const-string v0, "music noteUserPlay (\u7528\u6237\u8981\u653e\u65b0\u5185\u5bb9 \u21d2 \u6e05\u6389\u6682\u505c\u6807\u8bb0)"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static noteWakeCue()V
    .registers 2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcn/workbuddy/r1client/MusicResume;->wakeCueTs:J

    return-void
.end method

.method public static onTtsAudioStart()V
    .registers 5

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->enabled:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-string v0, "tts"

    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->clearStaleUserPause(Ljava/lang/String;)V

    sget-boolean v1, Lcn/workbuddy/r1client/MusicResume;->userPaused:Z

    if-eqz v1, :cond_17

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    const-string v0, "music onTtsAudioStart skip: \u7528\u6237\u663e\u5f0f\u6682\u505c\u8fc7\uff0c\u4e0d\u8ba9\u8def"

    :goto_13
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_17
    sget-boolean v1, Lcn/workbuddy/r1client/MusicResume;->selfPaused:Z

    if-eqz v1, :cond_21

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    const-string v0, "music onTtsAudioStart skip: \u5524\u9192\u65f6\u5df2\u6309\u300c\u4e3a\u672c\u4eba\u8ba9\u8def\u300d\u6682\u505c\u8fc7\uff0c\u672c\u8f6e\u4e0d\u91cd\u590d"

    goto :goto_13

    :cond_21
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->inWakeCue()Z

    move-result v1

    if-eqz v1, :cond_2a

    const-string v0, "music onTtsAudioStart: \u5524\u9192\u5e94\u7b54\u97f3\uff08\u53ee\uff09\u4e0d\u7b97\u5f00\u53e3 \u21d2 \u4fdd\u6301\u6302\u8d77\uff0c\u97f3\u4e50\u7ee7\u7eed\u64ad"

    goto :goto_13

    :cond_2a
    sget-boolean v1, Lcn/workbuddy/r1client/MusicResume;->sessionActive:Z

    if-nez v1, :cond_31

    const-string v0, "music onTtsAudioStart skip: \u4f1a\u8bdd\u5df2\u7ed3\u675f\uff08\u6b64\u523b\u662f\u65ad\u8fde\u63d0\u793a\u97f3\uff0c\u4e0d\u662f\u5c0f\u667a\u8bf4\u8bdd\uff09\u21d2 \u4e0d\u8ba9\u8def\uff0c\u97f3\u4e50\u7ee7\u7eed\u64ad"

    goto :goto_13

    :cond_31
    sget-boolean v1, Lcn/workbuddy/r1client/MusicResume;->deferPending:Z

    sget-boolean v2, Lcn/workbuddy/r1client/MusicResume;->deferMusicActive:Z

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    sget-boolean v3, Lcn/workbuddy/r1client/MusicResume;->ttsPause:Z

    if-nez v3, :cond_44

    if-eqz v1, :cond_43

    const-string v0, "music onTtsAudioStart: \u8bf4\u8bdd\u6682\u505c\u5f00\u5173\u5173\u7740 \u21d2 \u5524\u9192\u8f6e\u4e5f\u4e0d\u8ba9\u8def"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_43
    return-void

    :cond_44
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isSoftPlayingFresh()Z

    move-result v3

    if-eqz v1, :cond_89

    const-string v0, "wakeup"

    if-nez v3, :cond_81

    sget-boolean v1, Lcn/workbuddy/r1client/MusicResume;->yieldTrusted:Z

    if-nez v1, :cond_81

    if-eqz v2, :cond_55

    goto :goto_81

    :cond_55
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "music onTtsAudioStart: \u4e09\u9879\u5224\u636e\u5168\u5047\uff08fresh="

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " trusted="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v3, Lcn/workbuddy/r1client/MusicResume;->yieldTrusted:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " musicActive="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "\uff09\u21d2 \u8ba4\u4e3a\u6ca1\u5728\u64ad\uff0c\u4e0d\u8ba9\u8def"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->probeYield(Ljava/lang/String;)V

    goto :goto_88

    :cond_81
    :goto_81
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->pauseMusic()Z

    move-result v1

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/MusicResume;->markPaused(Ljava/lang/String;Z)V

    :goto_88
    return-void

    :cond_89
    if-nez v3, :cond_b4

    sget-boolean v1, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    if-eqz v1, :cond_90

    goto :goto_b4

    :cond_90
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "music onTtsAudioStart: \u8fde\u7eed\u8f6e\u5224\u636e\u5168\u5047\uff08fresh="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " pending="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "\uff09\u21d2 \u4e0d\u8ba9\u8def"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->probeYield(Ljava/lang/String;)V

    goto :goto_bb

    :cond_b4
    :goto_b4
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->pauseMusic()Z

    move-result v1

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/MusicResume;->markPaused(Ljava/lang/String;Z)V

    :goto_bb
    return-void
.end method

.method public static onTurnEnded(Ljava/lang/String;)V
    .registers 7

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->deferPending:Z

    const-string v1, "music onTurnEnded("

    const/4 v2, 0x0

    if-eqz v0, :cond_28

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->serverTtsSeen:Z

    if-nez v0, :cond_28

    const-string v0, "session-end"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    sput-boolean v2, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    const-string p0, "music onTurnEnded(session-end): \u5524\u9192\u540e\u5c0f\u667a\u4e00\u76f4\u6ca1\u8bf4\u8bdd \u21d2 \u64a4\u6389\u6302\u8d77\uff0c\u97f3\u4e50\u5168\u7a0b\u6ca1\u505c\uff0c\u65e0\u9700\u6062\u590d"

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_1e
    const-string v0, "): \u5524\u9192\u5e94\u7b54\u97f3\u6536\u5c3e\uff0c\u6302\u8d77\u4fdd\u7559\uff08\u7b49\u5c0f\u667a\u771f\u6b63\u56de\u7b54\u90a3\u4e00\u523b\u624d\u8ba9\u8def\uff09\uff0c\u4e0d\u6062\u590d"

    .line 0
    invoke-static {v1, p0, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 0
    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_28
    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->deferPending:Z

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    if-eqz v0, :cond_3b

    sput-boolean v2, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    const-string v0, ") skip: \u5524\u9192\u540e\u97f3\u4e50\u4ece\u672a\u6682\u505c\uff08\u8ba9\u8def\u6302\u8d77\u5df2\u64a4\u9500\uff09\uff0c\u65e0\u9700\u6062\u590d"

    .line 0
    invoke-static {v1, p0, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 0
    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_3b
    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->enabled:Z

    if-eqz v0, :cond_89

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    if-eqz v0, :cond_89

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->userPaused:Z

    if-nez v0, :cond_89

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->fired:Z

    if-eqz v0, :cond_4c

    goto :goto_89

    :cond_4c
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->handler()Landroid/os/Handler;

    move-result-object v0

    sget-object v3, Lcn/workbuddy/r1client/MusicResume;->RESUME:Ljava/lang/Runnable;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v4, 0x0

    sput-wide v4, Lcn/workbuddy/r1client/MusicResume;->resumeWaitMs:J

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sput-boolean v2, Lcn/workbuddy/r1client/MusicResume;->selfPaused:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onTurnEnded("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") -> resume as soon as TTS goes silent"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "R1CLIENT/Music"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_89
    :goto_89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ") skip: enabled="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p0, Lcn/workbuddy/r1client/MusicResume;->enabled:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " pending="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p0, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " userPaused="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p0, Lcn/workbuddy/r1client/MusicResume;->userPaused:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " fired="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p0, Lcn/workbuddy/r1client/MusicResume;->fired:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    sput-boolean v2, Lcn/workbuddy/r1client/MusicResume;->selfPaused:Z

    return-void
.end method

.method public static onWakeup()V
    .registers 5

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->enabled:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->ttsPause:Z

    if-nez v0, :cond_d

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    return-void

    :cond_d
    const-string v0, "wakeup"

    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->clearStaleUserPause(Ljava/lang/String;)V

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->userPaused:Z

    if-eqz v0, :cond_17

    return-void

    :cond_17
    const-wide/16 v0, 0x0

    sput-wide v0, Lcn/workbuddy/r1client/MusicResume;->wakeCueTs:J

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->serverTtsSeen:Z

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->selfPaused:Z

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isMusicActive()Z

    move-result v1

    sput-boolean v1, Lcn/workbuddy/r1client/MusicResume;->deferMusicActive:Z

    const/4 v2, 0x1

    sput-boolean v2, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->fired:Z

    sget-boolean v3, Lcn/workbuddy/r1client/MusicResume;->selfPause:Z

    const-string v4, "R1CLIENT/Music"

    if-eqz v3, :cond_91

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isSoftPlayingFresh()Z

    move-result v1

    sget-boolean v3, Lcn/workbuddy/r1client/KwsEngine;->ttsPlaying:Z

    if-eqz v3, :cond_3b

    const/4 v3, 0x0

    goto :goto_3f

    :cond_3b
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isMusicActive()Z

    move-result v3

    :goto_3f
    if-nez v3, :cond_4f

    if-eqz v1, :cond_44

    goto :goto_4f

    :cond_44
    sput-boolean v0, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    const-string v0, "onWakeup: \u4e3a\u672c\u4eba\u8ba9\u8def\u4f46\u5a92\u4f53\u6ca1\u5728\u64ad\uff08active=false fresh=false\uff09\uff0c\u4e0d\u505c\u4e5f\u4e0d\u8bb0\u8d26"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "music \u4e3a\u672c\u4eba\u8ba9\u8def\uff1a\u5524\u9192\u77ac\u95f4\u5a92\u4f53\u6ca1\u5728\u64ad \u21d2 \u4e0d\u6682\u505c\u3001\u4e0d\u8bb0\u8d26"

    goto/16 :goto_e7

    :cond_4f
    :goto_4f
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->pauseMusic()Z

    move-result v0

    sput-boolean v2, Lcn/workbuddy/r1client/MusicResume;->selfPaused:Z

    const-string v2, "wakeup-now"

    invoke-static {v2, v0}, Lcn/workbuddy/r1client/MusicResume;->markPaused(Ljava/lang/String;Z)V

    const-string v2, "onWakeup: \u4e3a\u672c\u4eba\u8ba9\u8def \u21d2 \u5524\u9192\u5373\u6682\u505c\u5a92\u4f53"

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "music \u4e3a\u672c\u4eba\u8ba9\u8def\uff1a\u5524\u9192\u5373\u6682\u505c\u5a92\u4f53\uff08musicActive="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " ttsLive="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v3, Lcn/workbuddy/r1client/KwsEngine;->ttsPlaying:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " soft-fresh="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " pause "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_88

    const-string v0, "sent"

    goto :goto_8a

    :cond_88
    const-string v0, "\u2605FAIL"

    :goto_8a
    const-string v1, "\uff09\uff0c\u5c0f\u667a\u8bf4\u5b8c\u8bdd\u7531\u6211\u4eec\u63a5\u56de"

    .line 0
    invoke-static {v2, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e7

    .line 0
    :cond_91
    sput-boolean v2, Lcn/workbuddy/r1client/MusicResume;->deferPending:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onWakeup: yield armed musicActive="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " soft="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isSoftPlaying()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " fresh="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isSoftPlayingFresh()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "music wakeup-yield armed: \u5524\u9192\u77ac\u95f4\u771f\u72b6\u6001 musicActive="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\uff08\u8f6f\u72b6\u6001 soft="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isSoftPlaying()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "/fresh="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isSoftPlayingFresh()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\uff09\u21d2 \u97f3\u4e50\u7ee7\u7eed\u64ad\uff0c\u7b49\u5c0f\u667a\u5f00\u53e3\u7b2c\u4e00\u5e27\u624d\u505c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_e7
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method private static probeYield(Ljava/lang/String;)V
    .registers 5

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->enabled:Z

    if-eqz v0, :cond_20

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->userPaused:Z

    if-eqz v0, :cond_9

    goto :goto_20

    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-string v2, "music yield-probe("

    const-string v3, "): \u5185\u5b58\u5224\u636e\u6ca1\u5728\u64ad\uff0c\u5f02\u6b65\u67e5 DLNA \u771f\u72b6\u6001"

    .line 0
    invoke-static {v2, p0, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 0
    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v2, Lcn/workbuddy/r1client/MusicResume$2;

    invoke-direct {v2, p0, v0, v1}, Lcn/workbuddy/r1client/MusicResume$2;-><init>(Ljava/lang/String;J)V

    invoke-static {v2}, Lcn/workbuddy/r1client/PlayerBridge;->queryPlayingStateAsync(Lcn/workbuddy/r1client/PlayerBridge$StateCallback;)V

    :cond_20
    :goto_20
    return-void
.end method

.method static setEnabled(Z)V
    .registers 1

    sput-boolean p0, Lcn/workbuddy/r1client/MusicResume;->enabled:Z

    if-nez p0, :cond_d

    const/4 p0, 0x0

    sput-boolean p0, Lcn/workbuddy/r1client/MusicResume;->pending:Z

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancel()V

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->cancelDefer()V

    :cond_d
    return-void
.end method

.method static setSelfPause(Z)V
    .registers 1

    sput-boolean p0, Lcn/workbuddy/r1client/MusicResume;->selfPause:Z

    if-nez p0, :cond_7

    const/4 p0, 0x0

    sput-boolean p0, Lcn/workbuddy/r1client/MusicResume;->selfPaused:Z

    :cond_7
    return-void
.end method

.method public static setSessionActive(Z)V
    .registers 1

    sput-boolean p0, Lcn/workbuddy/r1client/MusicResume;->sessionActive:Z

    return-void
.end method

.method static setTtsPause(Z)V
    .registers 1

    sput-boolean p0, Lcn/workbuddy/r1client/MusicResume;->ttsPause:Z

    return-void
.end method

.method private static ttsAudible()Z
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/MusicResume;->ttsRef:Lcn/workbuddy/r1client/TtsPlayer;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    :try_start_6
    invoke-virtual {v0}, Lcn/workbuddy/r1client/TtsPlayer;->isAudiblySilent()Z

    move-result v0
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_d

    xor-int/lit8 v0, v0, 0x1

    return v0

    :catchall_d
    return v1
.end method

.method public static ttsAudibleNow()Z
    .registers 1

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->ttsAudible()Z

    move-result v0

    return v0
.end method

.method public static ttsSeenThisTurn()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/MusicResume;->serverTtsSeen:Z

    return v0
.end method
