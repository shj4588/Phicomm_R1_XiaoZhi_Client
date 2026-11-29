.class final Lcn/workbuddy/r1client/AlarmVol;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field static final STREAM_ALARM:I = 0x4

.field static final STREAM_MUSIC:I = 0x3

.field private static final TAG:Ljava/lang/String; = "R1AlarmVol"

.field private static app:Landroid/content/Context; = null

.field private static sMusicOrig:I = -0x1

.field private static sMusicTouched:Z = false


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static am()Landroid/media/AudioManager;
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/AlarmVol;->app:Landroid/content/Context;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_e

    :cond_6
    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    :goto_e
    return-object v0
.end method

.method static desc()Ljava/lang/String;
    .registers 6

    const/4 v0, 0x4

    invoke-static {v0}, Lcn/workbuddy/r1client/AlarmVol;->get(I)I

    move-result v0

    const/4 v1, 0x3

    invoke-static {v1}, Lcn/workbuddy/r1client/AlarmVol;->get(I)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5a92\u4f53\u6d41 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "?"

    const-string v4, "%"

    if-gez v1, :cond_19

    move-object v1, v3

    goto :goto_28

    :cond_19
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_28
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff08\u7cfb\u7edf\u95f9\u949f\u6d41 "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-gez v0, :cond_33

    goto :goto_42

    :cond_33
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_42
    const-string v0, "\uff0c\u672c\u673a\u5199\u4e0d\u52a8\uff09"

    .line 0
    invoke-static {v2, v3, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static get(I)I
    .registers 5

    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->am()Landroid/media/AudioManager;

    move-result-object v0

    const/4 v1, -0x1

    if-nez v0, :cond_8

    return v1

    :cond_8
    :try_start_8
    invoke-virtual {v0, p0}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v2

    if-gtz v2, :cond_f

    return v1

    :cond_f
    invoke-virtual {v0, p0}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p0
    :try_end_13
    .catchall {:try_start_8 .. :try_end_13} :catchall_22

    if-gez p0, :cond_16

    return v1

    :cond_16
    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p0, p0, v0

    int-to-float v0, v2

    div-float/2addr p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int p0, p0

    return p0

    :catchall_22
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "get("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "): "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "R1AlarmVol"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method static declared-synchronized guard(I)Ljava/lang/String;
    .registers 8

    const-string v0, "alarm vol guard: "

    const-string v1, "guard: "

    const-string v2, "\u5a92\u4f53\u6d41 "

    const-class v3, Lcn/workbuddy/r1client/AlarmVol;

    monitor-enter v3

    const/4 v4, 0x3

    :try_start_a
    invoke-static {v4}, Lcn/workbuddy/r1client/AlarmVol;->get(I)I

    move-result v5

    if-gez v5, :cond_14

    const-string p0, ""
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_74

    monitor-exit v3

    return-object p0

    :cond_14
    if-ne v5, p0, :cond_1a

    :try_start_16
    const-string p0, ""
    :try_end_18
    .catchall {:try_start_16 .. :try_end_18} :catchall_74

    monitor-exit v3

    return-object p0

    :cond_1a
    :try_start_1a
    sget-boolean v6, Lcn/workbuddy/r1client/AlarmVol;->sMusicTouched:Z

    if-nez v6, :cond_20

    sput v5, Lcn/workbuddy/r1client/AlarmVol;->sMusicOrig:I

    :cond_20
    invoke-static {v4, p0}, Lcn/workbuddy/r1client/AlarmVol;->set(II)Z

    move-result v6

    if-nez v6, :cond_2a

    const-string p0, ""
    :try_end_28
    .catchall {:try_start_1a .. :try_end_28} :catchall_74

    monitor-exit v3

    return-object p0

    :cond_2a
    const/4 v6, 0x1

    :try_start_2b
    sput-boolean v6, Lcn/workbuddy/r1client/AlarmVol;->sMusicTouched:Z

    invoke-static {v4}, Lcn/workbuddy/r1client/AlarmVol;->get(I)I

    move-result v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%\u2192"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "%\uff08\u8bfb\u56de "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "%\uff09"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "R1AlarmVol"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_72
    .catchall {:try_start_2b .. :try_end_72} :catchall_74

    monitor-exit v3

    return-object p0

    :catchall_74
    move-exception p0

    monitor-exit v3

    throw p0
.end method

.method static init(Landroid/content/Context;)V
    .registers 1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcn/workbuddy/r1client/AlarmVol;->app:Landroid/content/Context;

    return-void
.end method

.method static declared-synchronized isTouched()Z
    .registers 2

    const-class v0, Lcn/workbuddy/r1client/AlarmVol;

    monitor-enter v0

    :try_start_3
    sget-boolean v1, Lcn/workbuddy/r1client/AlarmVol;->sMusicTouched:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static reset()V
    .registers 1

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/AlarmVol;->sMusicTouched:Z

    const/4 v0, -0x1

    sput v0, Lcn/workbuddy/r1client/AlarmVol;->sMusicOrig:I

    return-void
.end method

.method static declared-synchronized restore()Ljava/lang/String;
    .registers 7

    const-string v0, "alarm vol restore: "

    const-string v1, "restore: "

    const-string v2, "\u5a92\u4f53\u6d41\u8fd8\u539f "

    const-class v3, Lcn/workbuddy/r1client/AlarmVol;

    monitor-enter v3

    :try_start_9
    sget-boolean v4, Lcn/workbuddy/r1client/AlarmVol;->sMusicTouched:Z

    if-eqz v4, :cond_5f

    sget v4, Lcn/workbuddy/r1client/AlarmVol;->sMusicOrig:I

    if-gez v4, :cond_12

    goto :goto_5f

    :cond_12
    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->reset()V

    const/4 v5, 0x3

    invoke-static {v5, v4}, Lcn/workbuddy/r1client/AlarmVol;->set(II)Z

    move-result v6

    if-nez v6, :cond_20

    const-string v0, ""
    :try_end_1e
    .catchall {:try_start_9 .. :try_end_1e} :catchall_66

    monitor-exit v3

    return-object v0

    :cond_20
    :try_start_20
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%\uff08\u8bfb\u56de "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcn/workbuddy/r1client/AlarmVol;->get(I)I

    move-result v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%\uff09"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "R1AlarmVol"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_5d
    .catchall {:try_start_20 .. :try_end_5d} :catchall_66

    monitor-exit v3

    return-object v2

    :cond_5f
    :goto_5f
    :try_start_5f
    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->reset()V

    const-string v0, ""
    :try_end_64
    .catchall {:try_start_5f .. :try_end_64} :catchall_66

    monitor-exit v3

    return-object v0

    :catchall_66
    move-exception v0

    monitor-exit v3

    throw v0
.end method

.method private static set(II)Z
    .registers 6

    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->am()Landroid/media/AudioManager;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    if-gez p1, :cond_b

    const/4 p1, 0x0

    :cond_b
    const/16 v2, 0x64

    if-le p1, v2, :cond_11

    const/16 p1, 0x64

    :cond_11
    :try_start_11
    invoke-virtual {v0, p0}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v2

    if-gtz v2, :cond_18

    return v1

    :cond_18
    mul-int v2, v2, p1

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v0, p0, v2, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_25
    .catchall {:try_start_11 .. :try_end_25} :catchall_27

    const/4 p0, 0x1

    return p0

    :catchall_27
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "set("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ","

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "%): "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "R1AlarmVol"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method static declared-synchronized userMusic()I
    .registers 2

    const-class v0, Lcn/workbuddy/r1client/AlarmVol;

    monitor-enter v0

    :try_start_3
    sget v1, Lcn/workbuddy/r1client/AlarmVol;->sMusicOrig:I

    if-ltz v1, :cond_8

    goto :goto_d

    :cond_8
    const/4 v1, 0x3

    invoke-static {v1}, Lcn/workbuddy/r1client/AlarmVol;->get(I)I

    move-result v1
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_f

    :goto_d
    monitor-exit v0

    return v1

    :catchall_f
    move-exception v1

    monitor-exit v0

    throw v1
.end method
