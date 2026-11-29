.class public final Lcn/workbuddy/r1client/TtsPlayer;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final DRAIN_TIMEOUT_MS:I = 0x258

.field private static final MIN_RESERVE_MS:J = 0x3cL

.field private static final SAMPLE_RATE:I = 0x3e80

.field private static final SILENT_MARGIN_MS:J = 0x50L

.field private static final START_WATERMARK_MS:I = 0xb4

.field private static final STARVE_COOLDOWN_MS:J = 0x1f4L

.field private static final STARVE_MS:I = 0x64

.field private static final TAG:Ljava/lang/String; = "R1CLIENT"

.field public static volatile holdSilenceMs:I = 0xfa0


# instance fields
.field private volatile expectAudio:Z

.field private firstPushMs:J

.field private frameCount:J

.field private volatile holdUntilMs:J

.field private lastFrameMs:J

.field private lastPushTime:J

.field private volatile lastRealWrittenMs:J

.field private final lock:Ljava/lang/Object;

.field private maxGapMs:J

.field private playStartMs:J

.field private player:Ljava/lang/Thread;

.field private volatile playing:Z

.field private final queue:Ljava/util/concurrent/LinkedBlockingQueue;

.field private volatile running:Z

.field private silenceMs:J

.field private volatile starveHoldUntilMs:J

.field private volatile streamBufferMs:I

.field private track:Landroid/media/AudioTrack;

.field private writtenMs:J


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->lock:Ljava/lang/Object;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->holdUntilMs:J

    const/4 v2, 0x0

    iput v2, p0, Lcn/workbuddy/r1client/TtsPlayer;->streamBufferMs:I

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->starveHoldUntilMs:J

    return-void
.end method

.method static synthetic access$000(Lcn/workbuddy/r1client/TtsPlayer;)V
    .registers 1

    invoke-direct {p0}, Lcn/workbuddy/r1client/TtsPlayer;->loop()V

    return-void
.end method

.method private bufferedMs()I
    .registers 4

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    array-length v2, v2

    add-int/2addr v1, v2

    goto :goto_7

    :cond_16
    mul-int/lit16 v1, v1, 0x3e8

    div-int/lit16 v1, v1, 0x7d00

    return v1
.end method

.method private loop()V
    .registers 16

    :goto_0
    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->running:Z

    const-string v1, "R1CLIENT"

    if-eqz v0, :cond_1b1

    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    const-wide/16 v2, -0x1

    if-eqz v0, :cond_34

    iget-wide v4, p0, Lcn/workbuddy/r1client/TtsPlayer;->writtenMs:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Lcn/workbuddy/r1client/TtsPlayer;->playStartMs:J

    sub-long/2addr v6, v8

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x7fffffff

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    long-to-int v0, v6

    iput v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->streamBufferMs:I

    const-wide/16 v6, 0x64

    cmp-long v0, v4, v6

    if-gtz v0, :cond_37

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x1f4

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcn/workbuddy/r1client/TtsPlayer;->starveHoldUntilMs:J

    goto :goto_37

    :cond_34
    const/4 v0, -0x1

    iput v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->streamBufferMs:I

    :cond_37
    :goto_37
    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    const-string v4, "ms"

    const-wide/16 v5, 0xc8

    const-wide/16 v7, 0x0

    if-nez v0, :cond_9b

    invoke-direct {p0}, Lcn/workbuddy/r1client/TtsPlayer;->bufferedMs()I

    move-result v0

    const/16 v9, 0xb4

    if-ge v0, v9, :cond_4b

    goto/16 :goto_148

    :cond_4b
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iput-wide v9, p0, Lcn/workbuddy/r1client/TtsPlayer;->playStartMs:J

    iput-wide v7, p0, Lcn/workbuddy/r1client/TtsPlayer;->writtenMs:J

    iget-wide v9, p0, Lcn/workbuddy/r1client/TtsPlayer;->firstPushMs:J

    cmp-long v0, v9, v7

    if-nez v0, :cond_5d

    goto :goto_64

    :cond_5d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v9, p0, Lcn/workbuddy/r1client/TtsPlayer;->firstPushMs:J

    sub-long/2addr v2, v9

    :goto_64
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v9, "playback started, buffered="

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/TtsPlayer;->bufferedMs()I

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "ms, waited="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v9, "lat: tts-first-frame->play-start = "

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->onTtsAudioStart()V

    :cond_9b
    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    const/4 v2, 0x0

    if-nez v0, :cond_174

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    if-eqz v0, :cond_126

    iget-wide v11, p0, Lcn/workbuddy/r1client/TtsPlayer;->holdUntilMs:J

    cmp-long v0, v11, v7

    if-nez v0, :cond_126

    iget-wide v11, p0, Lcn/workbuddy/r1client/TtsPlayer;->lastPushTime:J

    sub-long v11, v9, v11

    const-wide/16 v13, 0x258

    cmp-long v0, v11, v13

    if-lez v0, :cond_126

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "TTS drained"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/TtsPlayer;->stats()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "tts play summary"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/TtsPlayer;->stats()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/TtsPlayer;->resetStats()V

    sget v0, Lcn/workbuddy/r1client/TtsPlayer;->holdSilenceMs:I

    if-lez v0, :cond_124

    sget v0, Lcn/workbuddy/r1client/TtsPlayer;->holdSilenceMs:I

    int-to-long v11, v0

    add-long/2addr v11, v9

    iput-wide v11, p0, Lcn/workbuddy/r1client/TtsPlayer;->holdUntilMs:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "TTS hold-silence "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v3, Lcn/workbuddy/r1client/TtsPlayer;->holdSilenceMs:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "tts hold-silence start "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v3, Lcn/workbuddy/r1client/TtsPlayer;->holdSilenceMs:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "ms (playback stream kept active -> HAL echo-suppression on)"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    goto :goto_126

    :cond_124
    iput-boolean v2, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    :cond_126
    :goto_126
    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    if-eqz v0, :cond_144

    iget-wide v3, p0, Lcn/workbuddy/r1client/TtsPlayer;->holdUntilMs:J

    cmp-long v0, v3, v7

    if-eqz v0, :cond_144

    iget-wide v3, p0, Lcn/workbuddy/r1client/TtsPlayer;->holdUntilMs:J

    cmp-long v0, v9, v3

    if-ltz v0, :cond_144

    iput-wide v7, p0, Lcn/workbuddy/r1client/TtsPlayer;->holdUntilMs:J

    iput-boolean v2, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    const-string v0, "TTS hold-silence end -> real silence"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "tts hold-silence end -> real silence"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_144
    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    if-nez v0, :cond_14d

    :goto_148
    invoke-direct {p0, v5, v6}, Lcn/workbuddy/r1client/TtsPlayer;->waitForData(J)Z

    goto/16 :goto_0

    :cond_14d
    iget-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->writtenMs:J

    iget-wide v2, p0, Lcn/workbuddy/r1client/TtsPlayer;->playStartMs:J

    sub-long/2addr v9, v2

    sub-long v2, v0, v9

    const-wide/16 v7, 0x3c

    cmp-long v4, v2, v7

    if-lez v4, :cond_164

    sub-long/2addr v2, v7

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcn/workbuddy/r1client/TtsPlayer;->waitForData(J)Z

    goto/16 :goto_0

    :cond_164
    iget-wide v2, p0, Lcn/workbuddy/r1client/TtsPlayer;->silenceMs:J

    const/16 v4, 0x3c

    int-to-long v5, v4

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcn/workbuddy/r1client/TtsPlayer;->silenceMs:J

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->writtenMs:J

    invoke-direct {p0, v4}, Lcn/workbuddy/r1client/TtsPlayer;->writeSilence(I)V

    goto/16 :goto_0

    :cond_174
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcn/workbuddy/r1client/TtsPlayer;->lastFrameMs:J

    cmp-long v9, v5, v7

    if-eqz v9, :cond_188

    sub-long v5, v3, v5

    iget-wide v7, p0, Lcn/workbuddy/r1client/TtsPlayer;->maxGapMs:J

    cmp-long v9, v5, v7

    if-lez v9, :cond_188

    iput-wide v5, p0, Lcn/workbuddy/r1client/TtsPlayer;->maxGapMs:J

    :cond_188
    iput-wide v3, p0, Lcn/workbuddy/r1client/TtsPlayer;->lastFrameMs:J

    iget-wide v3, p0, Lcn/workbuddy/r1client/TtsPlayer;->frameCount:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcn/workbuddy/r1client/TtsPlayer;->frameCount:J

    iget-wide v3, p0, Lcn/workbuddy/r1client/TtsPlayer;->writtenMs:J

    array-length v5, v0

    int-to-long v5, v5

    const-wide/16 v7, 0x3e8

    mul-long v5, v5, v7

    const-wide/16 v7, 0x7d00

    div-long/2addr v5, v7

    add-long/2addr v5, v3

    iput-wide v5, p0, Lcn/workbuddy/r1client/TtsPlayer;->writtenMs:J

    iput-wide v5, p0, Lcn/workbuddy/r1client/TtsPlayer;->lastRealWrittenMs:J

    :try_start_1a1
    iget-object v3, p0, Lcn/workbuddy/r1client/TtsPlayer;->track:Landroid/media/AudioTrack;

    array-length v4, v0

    invoke-virtual {v3, v0, v2, v4}, Landroid/media/AudioTrack;->write([BII)I
    :try_end_1a7
    .catchall {:try_start_1a1 .. :try_end_1a7} :catchall_1a9

    goto/16 :goto_0

    :catchall_1a9
    move-exception v0

    const-string v2, "AudioTrack.write threw"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_0

    :cond_1b1
    const-string v0, "TtsPlayer loop exit"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private resetStats()V
    .registers 3

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->frameCount:J

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->silenceMs:J

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->lastFrameMs:J

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->maxGapMs:J

    return-void
.end method

.method private stats()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " (frames="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->frameCount:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " silenceMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->silenceMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " maxGapMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->maxGapMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private waitForData(J)Z
    .registers 5

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->lock:Ljava/lang/Object;

    invoke-virtual {v1, p1, p2}, Ljava/lang/Object;->wait(J)V
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_8} :catch_b
    .catchall {:try_start_3 .. :try_end_8} :catchall_9

    goto :goto_b

    :catchall_9
    move-exception p1

    goto :goto_e

    :catch_b
    :goto_b
    :try_start_b
    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :goto_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_9

    throw p1
.end method

.method private writeSilence(I)V
    .registers 5

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->track:Landroid/media/AudioTrack;

    if-nez v0, :cond_5

    return-void

    :cond_5
    mul-int/lit16 p1, p1, 0x7d00

    div-int/lit16 p1, p1, 0x3e8

    new-array v1, p1, [B

    const/4 v2, 0x0

    :try_start_c
    invoke-virtual {v0, v1, v2, p1}, Landroid/media/AudioTrack;->write([BII)I
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_f

    :catchall_f
    return-void
.end method


# virtual methods
.method public abort()V
    .registers 7

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->lock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_9
    iput-boolean v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcn/workbuddy/r1client/TtsPlayer;->holdUntilMs:J

    iget-object v4, p0, Lcn/workbuddy/r1client/TtsPlayer;->lock:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_3f

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->track:Landroid/media/AudioTrack;

    if-eqz v0, :cond_2b

    :try_start_19
    invoke-virtual {v0}, Landroid/media/AudioTrack;->pause()V

    invoke-virtual {v0}, Landroid/media/AudioTrack;->flush()V

    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_23

    goto :goto_2b

    :catchall_23
    move-exception v0

    const-string v4, "R1CLIENT"

    const-string v5, "AudioTrack flush failed"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2b
    :goto_2b
    invoke-direct {p0}, Lcn/workbuddy/r1client/TtsPlayer;->resetStats()V

    iput-wide v2, p0, Lcn/workbuddy/r1client/TtsPlayer;->lastRealWrittenMs:J

    iput-boolean v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->expectAudio:Z

    const-string v0, "R1CLIENT"

    const-string v1, "TTS aborted (queue cleared + AudioTrack flushed)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "TTS aborted (queue + AudioTrack flushed)"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :catchall_3f
    move-exception v1

    :try_start_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    throw v1
.end method

.method public bufferMsNow()I
    .registers 2

    iget v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->streamBufferMs:I

    return v0
.end method

.method public isAudiblySilent()Z
    .registers 8

    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->expectAudio:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    :cond_6
    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    return v1

    :cond_f
    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    const/4 v2, 0x1

    if-nez v0, :cond_1e

    iget-wide v3, p0, Lcn/workbuddy/r1client/TtsPlayer;->firstPushMs:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_1d

    const/4 v1, 0x1

    :cond_1d
    return v1

    :cond_1e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcn/workbuddy/r1client/TtsPlayer;->playStartMs:J

    sub-long/2addr v3, v5

    iget-wide v5, p0, Lcn/workbuddy/r1client/TtsPlayer;->lastRealWrittenMs:J

    sub-long/2addr v5, v3

    const-wide/16 v3, 0x50

    cmp-long v0, v5, v3

    if-gtz v0, :cond_2f

    const/4 v1, 0x1

    :cond_2f
    return v1
.end method

.method public isDrained()Z
    .registers 2

    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public isPlaying()Z
    .registers 6

    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    if-eqz v0, :cond_c

    iget-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->holdUntilMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_14

    :cond_c
    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method

.method public isStarted()Z
    .registers 2

    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->running:Z

    return v0
.end method

.method public isStreamStarving()Z
    .registers 7

    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcn/workbuddy/r1client/TtsPlayer;->starveHoldUntilMs:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_11

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    return v1
.end method

.method public onTtsEnd()V
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TTS end signalled, queued="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "R1CLIENT"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onTtsStart()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->lock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_9
    iput-boolean v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->playing:Z

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_22

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->firstPushMs:J

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->holdUntilMs:J

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->lastRealWrittenMs:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->expectAudio:Z

    invoke-direct {p0}, Lcn/workbuddy/r1client/TtsPlayer;->resetStats()V

    const-string v0, "R1CLIENT"

    const-string v1, "TTS start, buffer cleared"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_22
    move-exception v1

    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw v1
.end method

.method public push([B)V
    .registers 7

    if-eqz p1, :cond_2f

    array-length v0, p1

    if-nez v0, :cond_6

    goto :goto_2f

    :cond_6
    iget-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->firstPushMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->firstPushMs:J

    :cond_14
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->expectAudio:Z

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcn/workbuddy/r1client/TtsPlayer;->lock:Ljava/lang/Object;

    monitor-enter p1

    :try_start_1f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->lastPushTime:J

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->lock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p1

    return-void

    :catchall_2c
    move-exception v0

    monitor-exit p1
    :try_end_2e
    .catchall {:try_start_1f .. :try_end_2e} :catchall_2c

    throw v0

    :cond_2f
    :goto_2f
    return-void
.end method

.method public start()V
    .registers 10

    iget-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->running:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/16 v0, 0x4000

    const/16 v1, 0x3e80

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-instance v1, Landroid/media/AudioTrack;

    const/4 v3, 0x3

    const/16 v4, 0x3e80

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v8, 0x1

    move-object v2, v1

    move v7, v0

    invoke-direct/range {v2 .. v8}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    iput-object v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->track:Landroid/media/AudioTrack;

    invoke-virtual {v1}, Landroid/media/AudioTrack;->getState()I

    move-result v1

    const-string v2, "R1CLIENT"

    const/4 v3, 0x1

    if-eq v1, v3, :cond_33

    const-string v0, "AudioTrack init failed"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->track:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->track:Landroid/media/AudioTrack;

    return-void

    :cond_33
    iput-boolean v3, p0, Lcn/workbuddy/r1client/TtsPlayer;->running:Z

    iget-object v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->track:Landroid/media/AudioTrack;

    invoke-virtual {v1}, Landroid/media/AudioTrack;->play()V

    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcn/workbuddy/r1client/TtsPlayer$1;

    invoke-direct {v3, p0}, Lcn/workbuddy/r1client/TtsPlayer$1;-><init>(Lcn/workbuddy/r1client/TtsPlayer;)V

    const-string v4, "R1TtsPlayer"

    invoke-direct {v1, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->player:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "TtsPlayer started, minBuf=4096(fixed) buf="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public stop()V
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->running:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->holdUntilMs:J

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_a
    iget-object v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_a .. :try_end_10} :catchall_37

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->player:Ljava/lang/Thread;

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    const-wide/16 v2, 0x1f4

    :try_start_17
    invoke-virtual {v0, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_1a
    .catch Ljava/lang/InterruptedException; {:try_start_17 .. :try_end_1a} :catch_1a

    :catch_1a
    iput-object v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->player:Ljava/lang/Thread;

    :cond_1c
    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->track:Landroid/media/AudioTrack;

    if-eqz v0, :cond_2a

    :try_start_20
    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_23

    :catchall_23
    :try_start_23
    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->track:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V
    :try_end_28
    .catchall {:try_start_23 .. :try_end_28} :catchall_28

    :catchall_28
    iput-object v1, p0, Lcn/workbuddy/r1client/TtsPlayer;->track:Landroid/media/AudioTrack;

    :cond_2a
    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    const-string v0, "R1CLIENT"

    const-string v1, "TtsPlayer stopped"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_37
    move-exception v1

    :try_start_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_37

    throw v1
.end method
