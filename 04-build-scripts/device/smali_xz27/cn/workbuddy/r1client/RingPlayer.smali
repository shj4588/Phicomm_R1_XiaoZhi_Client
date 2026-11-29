.class final Lcn/workbuddy/r1client/RingPlayer;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "R1RingPlayer"

.field private static sFile:Ljava/lang/String;

.field private static sMp:Landroid/media/MediaPlayer;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/RingPlayer;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static currentFile()Ljava/lang/String;
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/RingPlayer;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcn/workbuddy/r1client/RingPlayer;->sFile:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method static isPlaying()Z
    .registers 3

    sget-object v0, Lcn/workbuddy/r1client/RingPlayer;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcn/workbuddy/r1client/RingPlayer;->sMp:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_12

    return v2

    :cond_a
    :try_start_a
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_10

    :try_start_e
    monitor-exit v0

    return v1

    :catchall_10
    monitor-exit v0

    return v2

    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_e .. :try_end_14} :catchall_12

    throw v1
.end method

.method static play(Ljava/lang/String;)Z
    .registers 9

    const-string v0, "ring player FAILED: "

    const-string v1, "ring player: \u72ec\u7acb\u901a\u9053\u8d77\u64ad "

    const-string v2, "play("

    const/4 v3, 0x0

    if-eqz p0, :cond_aa

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_11

    goto/16 :goto_aa

    :cond_11
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_26

    const-string v0, "ring player: \u6587\u4ef6\u4e0d\u5b58\u5728 "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return v3

    :cond_26
    sget-object v4, Lcn/workbuddy/r1client/RingPlayer;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    :try_start_29
    invoke-static {}, Lcn/workbuddy/r1client/RingPlayer;->stopLocked()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_a7

    const/4 v5, 0x0

    :try_start_2d
    new-instance v6, Landroid/media/MediaPlayer;

    invoke-direct {v6}, Landroid/media/MediaPlayer;-><init>()V
    :try_end_32
    .catchall {:try_start_2d .. :try_end_32} :catchall_77

    const/4 v5, 0x3

    :try_start_33
    invoke-virtual {v6, v5}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    invoke-virtual {v6, p0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    const/4 v5, 0x1

    invoke-virtual {v6, v5}, Landroid/media/MediaPlayer;->setLooping(Z)V

    invoke-virtual {v6}, Landroid/media/MediaPlayer;->prepare()V

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v6, v7, v7}, Landroid/media/MediaPlayer;->setVolume(FF)V

    invoke-virtual {v6}, Landroid/media/MediaPlayer;->start()V

    invoke-virtual {v6}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v7

    if-eqz v7, :cond_6c

    sput-object v6, Lcn/workbuddy/r1client/RingPlayer;->sMp:Landroid/media/MediaPlayer;

    sput-object p0, Lcn/workbuddy/r1client/RingPlayer;->sFile:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_6a
    .catchall {:try_start_33 .. :try_end_6a} :catchall_74

    :try_start_6a
    monitor-exit v4
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_a7

    return v5

    :cond_6c
    :try_start_6c
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v5, "start \u4e86\u4f46 isPlaying=false"

    invoke-direct {v1, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_74
    .catchall {:try_start_6c .. :try_end_74} :catchall_74

    :catchall_74
    move-exception v1

    move-object v5, v6

    goto :goto_78

    :catchall_77
    move-exception v1

    :goto_78
    :try_start_78
    const-string v6, "R1RingPlayer"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "): "

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_a0
    .catchall {:try_start_78 .. :try_end_a0} :catchall_a7

    if-eqz v5, :cond_a5

    :try_start_a2
    invoke-virtual {v5}, Landroid/media/MediaPlayer;->release()V
    :try_end_a5
    .catchall {:try_start_a2 .. :try_end_a5} :catchall_a5

    :catchall_a5
    :cond_a5
    :try_start_a5
    monitor-exit v4

    return v3

    :catchall_a7
    move-exception p0

    monitor-exit v4
    :try_end_a9
    .catchall {:try_start_a5 .. :try_end_a9} :catchall_a7

    throw p0

    :cond_aa
    :goto_aa
    return v3
.end method

.method static stop()V
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/RingPlayer;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcn/workbuddy/r1client/RingPlayer;->stopLocked()V

    monitor-exit v0

    return-void

    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method private static stopLocked()V
    .registers 3

    sget-object v0, Lcn/workbuddy/r1client/RingPlayer;->sMp:Landroid/media/MediaPlayer;

    sget-object v1, Lcn/workbuddy/r1client/RingPlayer;->sFile:Ljava/lang/String;

    const/4 v2, 0x0

    sput-object v2, Lcn/workbuddy/r1client/RingPlayer;->sMp:Landroid/media/MediaPlayer;

    sput-object v2, Lcn/workbuddy/r1client/RingPlayer;->sFile:Ljava/lang/String;

    if-nez v0, :cond_c

    return-void

    :cond_c
    :try_start_c
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_15

    :catchall_15
    :cond_15
    :try_start_15
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_19

    goto :goto_1a

    :catchall_19
    nop

    :goto_1a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ring player: \u505c "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v1, :cond_26

    const-string v1, "?"

    goto :goto_2f

    :cond_26
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    :goto_2f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method
