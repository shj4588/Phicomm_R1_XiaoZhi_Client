.class public final Lcn/workbuddy/r1client/TopKey;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "R1TopKey"


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static notifyPlayer()V
    .registers 1

    const-string v0, "topkey"

    invoke-static {v0}, Lcn/workbuddy/r1client/TopKey;->notifyPlayer(Ljava/lang/String;)V

    return-void
.end method

.method private static notifyPlayer(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://127.0.0.1:8080/api/act?op="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/workbuddy/r1client/TopKey$1;

    invoke-direct {v2, v0, p0}, Lcn/workbuddy/r1client/TopKey$1;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "r1-topkey-notify"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static onClick()V
    .registers 3

    const-string v0, "R1TopKey"

    :try_start_2
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->ringId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_21

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_21

    const-string v1, "dismiss"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v1, v2}, Lcn/workbuddy/r1client/Alarm;->mcp(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    const-string v1, "\u5355\u51fb\uff1a\u95f9\u949f\u54cd\u94c3\u4e2d \u2192 \u505c\u6b62\u95f9\u949f"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcn/workbuddy/r1client/TopKey;->notifyPlayer()V

    return-void

    :cond_21
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isSoftPlaying()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->pauseMusic()Z

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->noteUserPause()V

    const-string v1, "\u5355\u51fb\uff1a\u97f3\u4e50\u5728\u64ad \u2192 \u6682\u505c"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "toppause"

    goto :goto_42

    :cond_35
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->resumeMusic()Z

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->noteUserPlay()V

    const-string v1, "\u5355\u51fb\uff1a\u97f3\u4e50\u6682\u505c/\u7a7a\u95f2 \u2192 \u7ee7\u7eed\u64ad\u653e"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "topresume"

    :goto_42
    invoke-static {v1}, Lcn/workbuddy/r1client/TopKey;->notifyPlayer(Ljava/lang/String;)V
    :try_end_45
    .catchall {:try_start_2 .. :try_end_45} :catchall_46

    goto :goto_4f

    :catchall_46
    move-exception v1

    const-string v2, "onClick failed: "

    .line 0
    invoke-static {v2, v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    invoke-static {}, Lcn/workbuddy/r1client/TopKey;->notifyPlayer()V

    :goto_4f
    return-void
.end method

.method public static onDoubleClick()V
    .registers 4

    const-string v0, "R1TopKey"

    const-string v1, "\u53cc\u51fb\uff1a\u8bed\u97f3\u52a9\u624b "

    :try_start_4
    invoke-static {}, Lcn/workbuddy/r1client/VoicePower;->isOff()Z

    move-result v2

    if-nez v2, :cond_c

    const/4 v2, 0x1

    goto :goto_d

    :cond_c
    const/4 v2, 0x0

    :goto_d
    invoke-static {v2}, Lcn/workbuddy/r1client/VoicePower;->set(Z)Ljava/lang/String;

    invoke-static {v2}, Lcn/workbuddy/r1client/R1Lights;->setDormant(Z)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v2, :cond_1d

    const-string v1, "\u5173\u95ed(\u7701\u7535)"

    goto :goto_1f

    :cond_1d
    const-string v1, "\u5f00\u542f"

    :goto_1f
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff0c\u95ed\u9ea6\u706f "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_2c

    const-string v1, "\u4eae"

    goto :goto_2e

    :cond_2c
    const-string v1, "\u706d"

    :goto_2e
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcn/workbuddy/r1client/TopKey;->notifyPlayer()V
    :try_end_3b
    .catchall {:try_start_4 .. :try_end_3b} :catchall_3c

    goto :goto_45

    :catchall_3c
    move-exception v1

    const-string v2, "onDoubleClick failed: "

    .line 0
    invoke-static {v2, v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    invoke-static {}, Lcn/workbuddy/r1client/TopKey;->notifyPlayer()V

    :goto_45
    return-void
.end method
