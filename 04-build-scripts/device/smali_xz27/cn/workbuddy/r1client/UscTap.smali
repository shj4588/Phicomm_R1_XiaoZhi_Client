.class public final Lcn/workbuddy/r1client/UscTap;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final ASR_ENTER_DELAY_MS:I = 0x190

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX_BLOCKS:I = 0x50

.field private static final Q:Ljava/util/ArrayDeque;

.field public static volatile droppedBlocks:J

.field public static volatile enabled:Z

.field public static volatile fedBytes:J

.field private static volatile lastCtx:Ljava/lang/Object;

.field public static volatile lastFeedMs:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/UscTap;->LOCK:Ljava/lang/Object;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/UscTap;->Q:Ljava/util/ArrayDeque;

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/UscTap;->enabled:Z

    const-wide/16 v0, 0x0

    sput-wide v0, Lcn/workbuddy/r1client/UscTap;->lastFeedMs:J

    sput-wide v0, Lcn/workbuddy/r1client/UscTap;->fedBytes:J

    sput-wide v0, Lcn/workbuddy/r1client/UscTap;->droppedBlocks:J

    const/4 v0, 0x0

    sput-object v0, Lcn/workbuddy/r1client/UscTap;->lastCtx:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static depth()I
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/UscTap;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcn/workbuddy/r1client/UscTap;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public static enterAsr(Ljava/lang/Object;)Z
    .registers 5

    if-nez p0, :cond_4

    sget-object p0, Lcn/workbuddy/r1client/UscTap;->lastCtx:Ljava/lang/Object;

    :cond_4
    const/4 v0, 0x0

    if-nez p0, :cond_a

    const-string p0, "usc enterASR: no ctx"

    goto :goto_43

    :cond_a
    :try_start_a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "engine"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_24

    const-string p0, "usc enterASR: engine()==null"

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return v0

    :cond_24
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "enterASR"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "usc enterASR issued (delay 400ms)"

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_3a
    .catchall {:try_start_a .. :try_end_3a} :catchall_3c

    const/4 p0, 0x1

    return p0

    :catchall_3c
    move-exception p0

    const-string v1, "usc enterASR failed: "

    .line 0
    invoke-static {v1, p0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    .line 0
    :goto_43
    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return v0
.end method

.method public static feed([BI)V
    .registers 8

    sget-boolean v0, Lcn/workbuddy/r1client/UscTap;->enabled:Z

    if-eqz v0, :cond_3e

    if-eqz p0, :cond_3e

    if-gtz p1, :cond_9

    goto :goto_3e

    :cond_9
    array-length v0, p0

    if-le p1, v0, :cond_d

    array-length p1, p0

    :cond_d
    new-array v0, p1, [B

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sget-object p0, Lcn/workbuddy/r1client/UscTap;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    :try_start_16
    sget-object v1, Lcn/workbuddy/r1client/UscTap;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v2

    const/16 v3, 0x50

    if-lt v2, v3, :cond_2a

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    sget-wide v2, Lcn/workbuddy/r1client/UscTap;->droppedBlocks:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcn/workbuddy/r1client/UscTap;->droppedBlocks:J

    :cond_2a
    invoke-virtual {v1, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    sget-wide v0, Lcn/workbuddy/r1client/UscTap;->fedBytes:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    sput-wide v0, Lcn/workbuddy/r1client/UscTap;->fedBytes:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcn/workbuddy/r1client/UscTap;->lastFeedMs:J

    monitor-exit p0

    return-void

    :catchall_3b
    move-exception p1

    monitor-exit p0
    :try_end_3d
    .catchall {:try_start_16 .. :try_end_3d} :catchall_3b

    throw p1

    :cond_3e
    :goto_3e
    return-void
.end method

.method public static onWakeup(Ljava/lang/Object;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    sput-object p0, Lcn/workbuddy/r1client/UscTap;->lastCtx:Ljava/lang/Object;

    invoke-static {p0}, Lcn/workbuddy/r1client/R1Lights;->onWakeup(Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/workbuddy/r1client/UscTap$1;

    invoke-direct {v1, p0}, Lcn/workbuddy/r1client/UscTap$1;-><init>(Ljava/lang/Object;)V

    const-string p0, "xz-enter-asr"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static poll([B)I
    .registers 5

    sget-object v0, Lcn/workbuddy/r1client/UscTap;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcn/workbuddy/r1client/UscTap;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_1a

    const/4 v0, 0x0

    if-nez v1, :cond_10

    return v0

    :cond_10
    array-length v2, v1

    array-length v3, p0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v0, p0, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return v2

    :catchall_1a
    move-exception p0

    :try_start_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw p0
.end method

.method public static reset()V
    .registers 3

    sget-object v0, Lcn/workbuddy/r1client/UscTap;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcn/workbuddy/r1client/UscTap;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sput-wide v1, Lcn/workbuddy/r1client/UscTap;->lastFeedMs:J

    monitor-exit v0

    return-void

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method
