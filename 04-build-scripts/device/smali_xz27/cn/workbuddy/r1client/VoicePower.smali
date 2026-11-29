.class public final Lcn/workbuddy/r1client/VoicePower;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final FLAG:Ljava/lang/String; = "voice_off"

.field private static final TAG:Ljava/lang/String; = "R1CLIENT"

.field private static volatile ctx:Landroid/content/Context; = null

.field private static volatile sChangedMs:J = 0x0L

.field private static volatile sEngine:Ljava/lang/Object; = null

.field private static volatile sHaveEngine:Z = false

.field private static volatile sLast:Ljava/lang/String; = "-"

.field private static volatile sOff:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcn/workbuddy/r1client/VoicePower;->apply(Ljava/lang/String;)V

    return-void
.end method

.method public static allowStopWakeup()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/VoicePower;->sOff:Z

    return v0
.end method

.method private static apply(Ljava/lang/String;)V
    .registers 5

    const-string v0, "R1CLIENT"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-boolean v2, Lcn/workbuddy/r1client/VoicePower;->sOff:Z

    const-string v3, " ws=ERR:"

    if-eqz v2, :cond_1f

    invoke-static {p0}, Lcn/workbuddy/r1client/VoicePower;->stopVoice(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_14
    const-string v2, "voice-off"

    invoke-static {v2}, Lcn/workbuddy/r1client/XzBootstrap;->dropWs(Ljava/lang/String;)V

    const-string v2, " ws=closed"

    :goto_1b
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1e
    .catchall {:try_start_14 .. :try_end_1e} :catchall_2e

    goto :goto_35

    :cond_1f
    invoke-static {p0}, Lcn/workbuddy/r1client/VoicePower;->startVoice(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_26
    const-string v2, "voice-on"

    invoke-static {v2}, Lcn/workbuddy/r1client/XzBootstrap;->dropWs(Ljava/lang/String;)V

    const-string v2, " ws=rearmed"
    :try_end_2d
    .catchall {:try_start_26 .. :try_end_2d} :catchall_2e

    goto :goto_1b

    :catchall_2e
    move-exception v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_35
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcn/workbuddy/r1client/VoicePower;->sLast:Ljava/lang/String;

    :try_start_3b
    sget-boolean v1, Lcn/workbuddy/r1client/VoicePower;->sOff:Z

    invoke-static {v1}, Lcn/workbuddy/r1client/R1Lights;->setDormant(Z)V
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_41

    goto :goto_47

    :catchall_41
    move-exception v1

    const-string v2, "VoicePower apply: setDormant failed: "

    .line 0
    invoke-static {v2, v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    :goto_47
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "VoicePower.apply("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "): "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcn/workbuddy/r1client/VoicePower;->sLast:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static blockEnterWakeup()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/VoicePower;->sOff:Z

    return v0
.end method

.method public static boot(Landroid/content/Context;Z)V
    .registers 3

    if-nez p0, :cond_5

    sget-object p0, Lcn/workbuddy/r1client/VoicePower;->ctx:Landroid/content/Context;

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :goto_9
    sput-object p0, Lcn/workbuddy/r1client/VoicePower;->ctx:Landroid/content/Context;

    sput-boolean p1, Lcn/workbuddy/r1client/VoicePower;->sOff:Z

    if-nez p1, :cond_10

    return-void

    :cond_10
    const-string p0, "voice power: \u7701\u7535\u6a21\u5f0f\uff08files/voice_off\uff09\u2014\u2014 KWS/\u6536\u97f3/\u5c0f\u667a\u672c\u4f53\u505c\u7528\uff0cweb \u7535\u53f0\u4e0e\u70b9\u64ad\u4e0d\u53d7\u5f71\u54cd"

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const/4 p0, 0x1

    :try_start_16
    invoke-static {p0}, Lcn/workbuddy/r1client/R1Lights;->setDormant(Z)V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1a

    goto :goto_22

    :catchall_1a
    move-exception p0

    const-string p1, "VoicePower boot: setDormant failed: "

    const-string v0, "R1CLIENT"

    .line 0
    invoke-static {p1, p0, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    :goto_22
    sget-boolean p0, Lcn/workbuddy/r1client/VoicePower;->sHaveEngine:Z

    if-eqz p0, :cond_34

    const-wide/16 p0, 0x5dc

    const-string v0, "boot"

    invoke-static {p0, p1, v0}, Lcn/workbuddy/r1client/VoicePower;->delayedApply(JLjava/lang/String;)V

    const-wide/16 p0, 0x1770

    const-string v0, "boot2"

    invoke-static {p0, p1, v0}, Lcn/workbuddy/r1client/VoicePower;->delayedApply(JLjava/lang/String;)V

    :cond_34
    return-void
.end method

.method private static clearFlag()Z
    .registers 4

    sget-object v0, Lcn/workbuddy/r1client/VoicePower;->ctx:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    :try_start_6
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v3, "voice_off"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v0
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_1f

    if-eqz v0, :cond_1e

    :cond_1d
    const/4 v1, 0x1

    :cond_1e
    return v1

    :catchall_1f
    move-exception v0

    const-string v2, "clear voice_off: "

    const-string v3, "R1CLIENT"

    .line 0
    invoke-static {v2, v0, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    return v1
.end method

.method private static delayedApply(JLjava/lang/String;)V
    .registers 5

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/workbuddy/r1client/VoicePower$1;

    invoke-direct {v1, p0, p1, p2}, Lcn/workbuddy/r1client/VoicePower$1;-><init>(JLjava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "vp-"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    :goto_8
    if-eqz v1, :cond_1c

    :try_start_a
    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_17

    return-object p0

    :catchall_17
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_8

    :cond_1c
    return-object v0
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const-string v0, "ok"

    if-nez p0, :cond_7

    const-string p0, "null"

    return-object p0

    :cond_7
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v3, p1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catchall {:try_start_9 .. :try_end_1b} :catchall_1c

    return-object v0

    :catchall_1c
    :try_start_1c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v3, p1, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2e
    .catchall {:try_start_1c .. :try_end_2e} :catchall_2f

    return-object v0

    :catchall_2f
    move-exception p0

    const-string p1, "ERR:"

    .line 0
    invoke-static {p1, p0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isOff()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/VoicePower;->sOff:Z

    return v0
.end method

.method public static json()Lorg/json/JSONObject;
    .registers 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "off"

    sget-boolean v2, Lcn/workbuddy/r1client/VoicePower;->sOff:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "engine"

    sget-boolean v2, Lcn/workbuddy/r1client/VoicePower;->sHaveEngine:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "wakeup"

    invoke-static {}, Lcn/workbuddy/r1client/VoicePower;->safeIsWakeup()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "last"

    sget-object v2, Lcn/workbuddy/r1client/VoicePower;->sLast:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "since"

    sget-wide v2, Lcn/workbuddy/r1client/VoicePower;->sChangedMs:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_2e
    .catchall {:try_start_5 .. :try_end_2e} :catchall_2f

    goto :goto_37

    :catchall_2f
    move-exception v1

    const-string v2, "voice power json: "

    const-string v3, "R1CLIENT"

    .line 0
    invoke-static {v2, v1, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_37
    return-object v0
.end method

.method public static noteEngine(Ljava/lang/Object;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    sput-object p0, Lcn/workbuddy/r1client/VoicePower;->sEngine:Ljava/lang/Object;

    const/4 v0, 0x1

    sput-boolean v0, Lcn/workbuddy/r1client/VoicePower;->sHaveEngine:Z

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "VoicePower: engine captured -> "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "R1CLIENT"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean p0, Lcn/workbuddy/r1client/VoicePower;->sOff:Z

    if-eqz p0, :cond_2d

    const-wide/16 v0, 0x5dc

    const-string p0, "boot"

    invoke-static {v0, v1, p0}, Lcn/workbuddy/r1client/VoicePower;->delayedApply(JLjava/lang/String;)V

    const-wide/16 v0, 0x1770

    const-string p0, "boot2"

    invoke-static {v0, v1, p0}, Lcn/workbuddy/r1client/VoicePower;->delayedApply(JLjava/lang/String;)V

    :cond_2d
    return-void
.end method

.method private static safeIsWakeup()Ljava/lang/String;
    .registers 5

    sget-object v0, Lcn/workbuddy/r1client/VoicePower;->sEngine:Ljava/lang/Object;

    if-nez v0, :cond_7

    const-string v0, "?"

    return-object v0

    :cond_7
    :try_start_7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isWakeup"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_22
    .catchall {:try_start_7 .. :try_end_22} :catchall_23

    return-object v0

    :catchall_23
    const-string v0, "ERR"

    return-object v0
.end method

.method public static set(Z)Ljava/lang/String;
    .registers 3

    sput-boolean p0, Lcn/workbuddy/r1client/VoicePower;->sOff:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcn/workbuddy/r1client/VoicePower;->sChangedMs:J

    if-eqz p0, :cond_11

    const-string v0, "1"

    invoke-static {v0}, Lcn/workbuddy/r1client/VoicePower;->writeFlag(Ljava/lang/String;)Z

    move-result v0

    goto :goto_15

    :cond_11
    invoke-static {}, Lcn/workbuddy/r1client/VoicePower;->clearFlag()Z

    move-result v0

    :goto_15
    if-eqz p0, :cond_1a

    const-string v1, "web-off"

    goto :goto_1c

    :cond_1a
    const-string v1, "web-on"

    :goto_1c
    invoke-static {v1}, Lcn/workbuddy/r1client/VoicePower;->apply(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_29

    const-string p0, "\u7701\u7535\u6a21\u5f0f\u5df2\u5f00\uff1a\u5524\u9192 / \u6536\u97f3 / \u5c0f\u667a\u672c\u4f53\u505c\u7528\uff0cweb \u7535\u53f0\u4e0e\u70b9\u64ad\u7167\u5e38"

    goto :goto_2b

    :cond_29
    const-string p0, "\u8bed\u97f3\u52a9\u624b\u5df2\u542f\u7528\uff1a\u5524\u9192 / \u6536\u97f3 / \u5c0f\u667a\u672c\u4f53\u6062\u590d"

    :goto_2b
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff08flag "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_38

    const-string p0, "\u5df2\u4fdd\u5b58"

    goto :goto_3a

    :cond_38
    const-string p0, "\u4fdd\u5b58\u5931\u8d25"

    :goto_3a
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff09 \uff5c "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcn/workbuddy/r1client/VoicePower;->sLast:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "voice power: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-object p0
.end method

.method private static startVoice(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    sget-object p0, Lcn/workbuddy/r1client/VoicePower;->sEngine:Ljava/lang/Object;

    if-nez p0, :cond_7

    const-string p0, "engine=null(\u8fd8\u6ca1\u62ff\u5230\u5b9e\u4f8b)"

    return-object p0

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "enterWakeup"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-array v2, v3, [Ljava/lang/Object;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v3, v2, v6

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "enterWakeup=ok"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2f
    .catchall {:try_start_c .. :try_end_2f} :catchall_30

    goto :goto_39

    :catchall_30
    move-exception p0

    const-string v1, "enterWakeup=ERR:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static state()Ljava/lang/String;
    .registers 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "voice="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcn/workbuddy/r1client/VoicePower;->sOff:Z

    if-eqz v1, :cond_e

    const-string v1, "OFF(\u7701\u7535)"

    goto :goto_10

    :cond_e
    const-string v1, "ON(\u6b63\u5e38)"

    :goto_10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " engine="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lcn/workbuddy/r1client/VoicePower;->sHaveEngine:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " uscWakeup="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/VoicePower;->safeIsWakeup()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " last="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcn/workbuddy/r1client/VoicePower;->sLast:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static stopVoice(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    sget-object p0, Lcn/workbuddy/r1client/VoicePower;->sEngine:Ljava/lang/Object;

    if-nez p0, :cond_7

    const-string p0, "engine=null(\u8fd8\u6ca1\u62ff\u5230\u5b9e\u4f8b)"

    return-object p0

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "stopWakeup="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "stopWakeup"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/VoicePower;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "j"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/VoicePower;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2b

    const-string v2, " j.b="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "b"

    invoke-static {v1, v2}, Lcn/workbuddy/r1client/VoicePower;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2d

    :cond_2b
    const-string v1, " j=?"

    :goto_2d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " cancelASR="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "cancelASR"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/VoicePower;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " releaseAudioRecord="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "releaseAudioRecord"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/VoicePower;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static writeFlag(Ljava/lang/String;)Z
    .registers 3

    :try_start_0
    const-string v0, "voice_off"

    invoke-static {v0, p0}, Lcn/workbuddy/r1client/XzBootstrap;->writeLineFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return p0

    :catchall_7
    move-exception p0

    const-string v0, "write voice_off: "

    const-string v1, "R1CLIENT"

    .line 0
    invoke-static {v0, p0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method
