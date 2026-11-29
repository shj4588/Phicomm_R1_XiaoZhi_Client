.class public final Lcn/workbuddy/r1client/OpusCodec;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "R1CLIENT"

.field public static volatile overrideLibPath:Ljava/lang/String;


# instance fields
.field private decPtr:J

.field private encPtr:J


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "/data/data/com.phicomm.speaker.device/files/libr1opus.so"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "/data/local/tmp/libr1opus.so"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "/data/local/libr1opus.so"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "/data/data/com.phicomm.speaker.device/cache/libr1opus.so"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    const/4 v2, 0x1

    :goto_1b
    const/4 v3, 0x4

    if-gt v2, v3, :cond_4b

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "/data/app/cn.workbuddy.r1client-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/lib/arm/libr1opus.so"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/lib/armeabi-v7a/libr1opus.so"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    :cond_4b
    sget-object v2, Lcn/workbuddy/r1client/OpusCodec;->overrideLibPath:Ljava/lang/String;

    if-eqz v2, :cond_54

    sget-object v2, Lcn/workbuddy/r1client/OpusCodec;->overrideLibPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_54
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    :goto_59
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "R1CLIENT"

    if-eqz v3, :cond_e2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :try_start_67
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_73

    goto :goto_59

    :cond_73
    invoke-static {v3}, Ljava/lang/System;->load(Ljava/lang/String;)V
    :try_end_76
    .catchall {:try_start_67 .. :try_end_76} :catchall_a4

    :try_start_76
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "loaded r1opus from "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8a
    .catchall {:try_start_76 .. :try_end_8a} :catchall_a1

    :try_start_8a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "so load OK: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_9e
    .catchall {:try_start_8a .. :try_end_9e} :catchall_9f

    goto :goto_e3

    :catchall_9f
    nop

    goto :goto_e3

    :catchall_a1
    move-exception v2

    const/4 v5, 0x1

    goto :goto_a8

    :catchall_a4
    move-exception v5

    move-object v8, v5

    move v5, v2

    move-object v2, v8

    :goto_a8
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "load "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " failed: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_c1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "so load FAIL "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_dd
    .catchall {:try_start_c1 .. :try_end_dd} :catchall_de

    goto :goto_df

    :catchall_de
    nop

    :goto_df
    move v2, v5

    goto/16 :goto_59

    :cond_e2
    move v1, v2

    :goto_e3
    if-nez v1, :cond_114

    :try_start_e5
    const-string v0, "r1opus"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_ea
    .catchall {:try_start_e5 .. :try_end_ea} :catchall_f0

    :try_start_ea
    const-string v0, "so load OK: loadLibrary(r1opus)"

    :goto_ec
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_ef
    .catchall {:try_start_ea .. :try_end_ef} :catchall_114

    goto :goto_114

    :catchall_f0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "load r1opus failed (all paths): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_102
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "so load FAILED (all paths): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_113
    .catchall {:try_start_102 .. :try_end_113} :catchall_114

    goto :goto_ec

    :catchall_114
    :cond_114
    :goto_114
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native nativeDecode(J[BI)[B
.end method

.method private static native nativeDecoderCreate(II)J
.end method

.method private static native nativeDecoderDestroy(J)V
.end method

.method private static native nativeEncode(J[BI)[B
.end method

.method private static native nativeEncoderCreate(III)J
.end method

.method private static native nativeEncoderDestroy(J)V
.end method


# virtual methods
.method public declared-synchronized closeDecoder()V
    .registers 6

    monitor-enter p0

    :try_start_1
    iget-wide v0, p0, Lcn/workbuddy/r1client/OpusCodec;->decPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_e

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/OpusCodec;->nativeDecoderDestroy(J)V

    iput-wide v2, p0, Lcn/workbuddy/r1client/OpusCodec;->decPtr:J
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    :cond_e
    monitor-exit p0

    return-void

    :catchall_10
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized closeEncoder()V
    .registers 6

    monitor-enter p0

    :try_start_1
    iget-wide v0, p0, Lcn/workbuddy/r1client/OpusCodec;->encPtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_e

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/OpusCodec;->nativeEncoderDestroy(J)V

    iput-wide v2, p0, Lcn/workbuddy/r1client/OpusCodec;->encPtr:J
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    :cond_e
    monitor-exit p0

    return-void

    :catchall_10
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized decode([BI)[B
    .registers 8

    monitor-enter p0

    :try_start_1
    iget-wide v0, p0, Lcn/workbuddy/r1client/OpusCodec;->decPtr:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_12

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_c

    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    :cond_c
    :try_start_c
    invoke-static {v0, v1, p1, p2}, Lcn/workbuddy/r1client/OpusCodec;->nativeDecode(J[BI)[B

    move-result-object p1
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_12

    monitor-exit p0

    return-object p1

    :catchall_12
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized encode([BI)[B
    .registers 8

    monitor-enter p0

    :try_start_1
    iget-wide v0, p0, Lcn/workbuddy/r1client/OpusCodec;->encPtr:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_12

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_c

    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    :cond_c
    :try_start_c
    invoke-static {v0, v1, p1, p2}, Lcn/workbuddy/r1client/OpusCodec;->nativeEncode(J[BI)[B

    move-result-object p1
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_12

    monitor-exit p0

    return-object p1

    :catchall_12
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized openDecoder()Z
    .registers 9

    const-string v0, "opus decoder = "

    monitor-enter p0

    :try_start_3
    iget-wide v1, p0, Lcn/workbuddy/r1client/OpusCodec;->decPtr:J
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_33

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    cmp-long v6, v1, v3

    if-eqz v6, :cond_e

    monitor-exit p0

    return v5

    :cond_e
    const/16 v1, 0x3e80

    :try_start_10
    invoke-static {v1, v5}, Lcn/workbuddy/r1client/OpusCodec;->nativeDecoderCreate(II)J

    move-result-wide v1

    iput-wide v1, p0, Lcn/workbuddy/r1client/OpusCodec;->decPtr:J

    const-string v1, "R1CLIENT"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v6, p0, Lcn/workbuddy/r1client/OpusCodec;->decPtr:J

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-wide v0, p0, Lcn/workbuddy/r1client/OpusCodec;->decPtr:J
    :try_end_2b
    .catchall {:try_start_10 .. :try_end_2b} :catchall_33

    cmp-long v2, v0, v3

    if-eqz v2, :cond_30

    goto :goto_31

    :cond_30
    const/4 v5, 0x0

    :goto_31
    monitor-exit p0

    return v5

    :catchall_33
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized openEncoder()Z
    .registers 9

    const-string v0, "opus encoder = "

    monitor-enter p0

    :try_start_3
    iget-wide v1, p0, Lcn/workbuddy/r1client/OpusCodec;->encPtr:J
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_37

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    cmp-long v6, v1, v4

    if-eqz v6, :cond_e

    monitor-exit p0

    return v3

    :cond_e
    const/16 v1, 0x5dc0

    const/16 v2, 0x3c

    const/16 v6, 0x3e80

    :try_start_14
    invoke-static {v6, v1, v2}, Lcn/workbuddy/r1client/OpusCodec;->nativeEncoderCreate(III)J

    move-result-wide v1

    iput-wide v1, p0, Lcn/workbuddy/r1client/OpusCodec;->encPtr:J

    const-string v1, "R1CLIENT"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v6, p0, Lcn/workbuddy/r1client/OpusCodec;->encPtr:J

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-wide v0, p0, Lcn/workbuddy/r1client/OpusCodec;->encPtr:J
    :try_end_2f
    .catchall {:try_start_14 .. :try_end_2f} :catchall_37

    cmp-long v2, v0, v4

    if-eqz v2, :cond_34

    goto :goto_35

    :cond_34
    const/4 v3, 0x0

    :goto_35
    monitor-exit p0

    return v3

    :catchall_37
    move-exception v0

    monitor-exit p0

    throw v0
.end method
