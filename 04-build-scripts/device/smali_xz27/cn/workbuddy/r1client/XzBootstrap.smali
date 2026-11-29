.class public final Lcn/workbuddy/r1client/XzBootstrap;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final AUDIO_WATCHDOG_MS:J = 0x1f40L

.field private static final TAG:Ljava/lang/String; = "XZ"

.field private static final USC_KWS_ONLY:Z = true

.field public static final VERSION:Ljava/lang/String; = "2.0.7"

.field private static app:Landroid/content/Context;

.field private static final booted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static kws:Lcn/workbuddy/r1client/KwsEngine;

.field private static final mainHandler:Landroid/os/Handler;

.field private static mic:Lcn/workbuddy/r1client/AudioCapture;

.field private static opus:Lcn/workbuddy/r1client/OpusCodec;

.field private static ota:Lcn/workbuddy/r1client/OtaClient;

.field private static player:Lcn/workbuddy/r1client/TtsPlayer;

.field private static r1Apk:Ljava/lang/String;

.field private static r1LibDir:Ljava/lang/String;

.field private static session:Lcn/workbuddy/r1client/SessionController;

.field private static final ttsAttemptDone:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static wakeup:Lcn/workbuddy/r1client/WakeupBridge;

.field private static ws:Lcn/workbuddy/r1client/XiaoZhiWs;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcn/workbuddy/r1client/XzBootstrap;->booted:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ttsAttemptDone:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcn/workbuddy/r1client/XzBootstrap;->mainHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->buildPipeline()V

    return-void
.end method

.method static synthetic access$100()Lcn/workbuddy/r1client/SessionController;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;

    return-object v0
.end method

.method static synthetic access$1000()Lcn/workbuddy/r1client/TtsPlayer;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->player:Lcn/workbuddy/r1client/TtsPlayer;

    return-object v0
.end method

.method static synthetic access$1002(Lcn/workbuddy/r1client/TtsPlayer;)Lcn/workbuddy/r1client/TtsPlayer;
    .registers 1

    sput-object p0, Lcn/workbuddy/r1client/XzBootstrap;->player:Lcn/workbuddy/r1client/TtsPlayer;

    return-object p0
.end method

.method static synthetic access$1100()Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ttsAttemptDone:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$1200()Lcn/workbuddy/r1client/AudioCapture;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->mic:Lcn/workbuddy/r1client/AudioCapture;

    return-object v0
.end method

.method static synthetic access$1300()Lcn/workbuddy/r1client/WakeupBridge;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->wakeup:Lcn/workbuddy/r1client/WakeupBridge;

    return-object v0
.end method

.method static synthetic access$200()Lcn/workbuddy/r1client/XiaoZhiWs;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    return-object v0
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->mainHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->r1LibDir:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcn/workbuddy/r1client/XzBootstrap;->injectNativeLibDir(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->r1Apk:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcn/workbuddy/r1client/XzBootstrap;->injectAssets(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800()Lcn/workbuddy/r1client/KwsEngine;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->kws:Lcn/workbuddy/r1client/KwsEngine;

    return-object v0
.end method

.method static synthetic access$802(Lcn/workbuddy/r1client/KwsEngine;)Lcn/workbuddy/r1client/KwsEngine;
    .registers 1

    sput-object p0, Lcn/workbuddy/r1client/XzBootstrap;->kws:Lcn/workbuddy/r1client/KwsEngine;

    return-object p0
.end method

.method static synthetic access$900()Landroid/content/Context;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    return-object v0
.end method

.method public static applyServerFlags()Ljava/lang/String;
    .registers 6

    const-string v0, "web: server switch -> ota="

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OK \u670d\u52a1\u5668\u5df2\u5207\u6362: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :try_start_9
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->wsOverride()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1b

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    if-eqz v3, :cond_1b

    invoke-virtual {v3, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->setUrl(Ljava/lang/String;)V

    const-string v3, "(ws \u76f4\u8fde) "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1b
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->otaUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    const-string v4, "r1client"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "token"

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "ws_url"

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "ota_url"

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "activation_code"

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->otaUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ws_override="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v2, :cond_5f

    const-string v2, "none"

    :cond_5f
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ota:Lcn/workbuddy/r1client/OtaClient;

    if-eqz v0, :cond_70

    invoke-virtual {v0}, Lcn/workbuddy/r1client/OtaClient;->fetch()V

    :cond_70
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->serverToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_86

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    if-eqz v2, :cond_86

    invoke-virtual {v2, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->setToken(Ljava/lang/String;)V

    const-string v0, "(token \u624b\u52a8) "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_86
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->restartWs()V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_8d
    .catchall {:try_start_9 .. :try_end_8d} :catchall_8e

    return-object v0

    :catchall_8e
    move-exception v0

    const-string v1, "ERR \u670d\u52a1\u5668\u5207\u6362\u5931\u8d25: "

    .line 0
    invoke-static {v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static buildPipeline()V
    .registers 10

    const-string v0, " dec="

    const-string v1, "XZ"

    const-string v2, "opus enc="

    const-string v3, "r1client nativeLibraryDir="

    const-string v4, "r1client not installed: "

    sget-object v5, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-static {v5}, Lcn/workbuddy/r1client/SessionLog;->init(Landroid/content/Context;)V

    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->selfHostLibr1opus()V

    const/4 v5, 0x0

    :try_start_13
    sget-object v6, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    const-string v7, "cn.workbuddy.r1client"

    invoke-virtual {v6, v7, v5}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    if-eqz v6, :cond_6e

    iget-object v7, v6, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    if-eqz v7, :cond_6e

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v6, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/libr1opus.so"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    sput-object v7, Lcn/workbuddy/r1client/OpusCodec;->overrideLibPath:Ljava/lang/String;

    iget-object v7, v6, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    sput-object v7, Lcn/workbuddy/r1client/XzBootstrap;->r1LibDir:Ljava/lang/String;

    iget-object v7, v6, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    sput-object v7, Lcn/workbuddy/r1client/XzBootstrap;->r1Apk:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v6, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " apk="

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v6, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5d
    .catchall {:try_start_13 .. :try_end_5d} :catchall_5e

    goto :goto_6e

    :catchall_5e
    move-exception v3

    :try_start_5f
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6e
    :goto_6e
    new-instance v3, Lcn/workbuddy/r1client/OpusCodec;

    invoke-direct {v3}, Lcn/workbuddy/r1client/OpusCodec;-><init>()V

    sput-object v3, Lcn/workbuddy/r1client/XzBootstrap;->opus:Lcn/workbuddy/r1client/OpusCodec;

    invoke-virtual {v3}, Lcn/workbuddy/r1client/OpusCodec;->openEncoder()Z

    move-result v3

    sget-object v4, Lcn/workbuddy/r1client/XzBootstrap;->opus:Lcn/workbuddy/r1client/OpusCodec;

    invoke-virtual {v4}, Lcn/workbuddy/r1client/OpusCodec;->openDecoder()Z

    move-result v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_a9
    .catchall {:try_start_5f .. :try_end_a9} :catchall_aa

    goto :goto_c4

    :catchall_aa
    move-exception v0

    const-string v2, "opus init failed (will keep building other parts)"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "opus init FAILED: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const/4 v0, 0x0

    sput-object v0, Lcn/workbuddy/r1client/XzBootstrap;->opus:Lcn/workbuddy/r1client/OpusCodec;

    :goto_c4
    new-instance v0, Lcn/workbuddy/r1client/WakeupBridge;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    new-instance v3, Lcn/workbuddy/r1client/XzBootstrap$2;

    invoke-direct {v3}, Lcn/workbuddy/r1client/XzBootstrap$2;-><init>()V

    invoke-direct {v0, v2, v3}, Lcn/workbuddy/r1client/WakeupBridge;-><init>(Landroid/content/Context;Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;)V

    sput-object v0, Lcn/workbuddy/r1client/XzBootstrap;->wakeup:Lcn/workbuddy/r1client/WakeupBridge;

    :try_start_d2
    invoke-virtual {v0}, Lcn/workbuddy/r1client/WakeupBridge;->register()Z

    move-result v0
    :try_end_d6
    .catchall {:try_start_d2 .. :try_end_d6} :catchall_d7

    goto :goto_de

    :catchall_d7
    move-exception v0

    const-string v2, "WakeupBridge.register threw"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    :goto_de
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "WakeupBridge register="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bus wakeup register="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->ensureTts()V

    :try_start_103
    new-instance v0, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "hud_on"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_127

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-static {v0}, Lcn/workbuddy/r1client/ActivationHud;->init(Landroid/content/Context;)V

    const-string v0, "activation hud enabled (files/hud_on)"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_120
    .catchall {:try_start_103 .. :try_end_120} :catchall_121

    goto :goto_127

    :catchall_121
    move-exception v0

    const-string v2, "activation hud init: "

    .line 0
    invoke-static {v2, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    :cond_127
    :goto_127
    new-instance v0, Lcn/workbuddy/r1client/XiaoZhiWs;

    new-instance v2, Lcn/workbuddy/r1client/XzBootstrap$3;

    invoke-direct {v2}, Lcn/workbuddy/r1client/XzBootstrap$3;-><init>()V

    invoke-direct {v0, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs$Listener;)V

    sput-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    new-instance v0, Lcn/workbuddy/r1client/OtaClient;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    new-instance v3, Lcn/workbuddy/r1client/XzBootstrap$4;

    invoke-direct {v3}, Lcn/workbuddy/r1client/XzBootstrap$4;-><init>()V

    invoke-direct {v0, v2, v3}, Lcn/workbuddy/r1client/OtaClient;-><init>(Landroid/content/Context;Lcn/workbuddy/r1client/OtaClient$Callback;)V

    sput-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ota:Lcn/workbuddy/r1client/OtaClient;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v0}, Lcn/workbuddy/r1client/OtaClient;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->setDeviceId(Ljava/lang/String;)V

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->ota:Lcn/workbuddy/r1client/OtaClient;

    invoke-virtual {v2}, Lcn/workbuddy/r1client/OtaClient;->getClientId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->setClientId(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->wsOverride()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_162

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    if-eqz v2, :cond_162

    invoke-virtual {v2, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->setUrl(Ljava/lang/String;)V

    :cond_162
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "xz server: ota="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->otaUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ws_override="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v0, :cond_179

    const-string v0, "none"

    :cond_179
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ota:Lcn/workbuddy/r1client/OtaClient;

    invoke-virtual {v0}, Lcn/workbuddy/r1client/OtaClient;->fetch()V

    :try_start_188
    new-instance v0, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "log_off"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_19e

    const/4 v0, 0x1

    goto :goto_19f

    :cond_19e
    const/4 v0, 0x0

    :goto_19f
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->setEnabled(Z)V

    new-instance v0, Ljava/io/File;

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "aec_on"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    sput-boolean v0, Lcn/workbuddy/r1client/AudioCapture;->aecEnabled:Z

    new-instance v0, Ljava/io/File;

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "src_vrec"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    sput-boolean v0, Lcn/workbuddy/r1client/AudioCapture;->useVoiceRec:Z

    new-instance v0, Ljava/io/File;

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "sess_bind"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    sput-boolean v0, Lcn/workbuddy/r1client/AudioCapture;->sessionBind:Z

    new-instance v0, Ljava/io/File;

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "uplink_dump"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    sput-boolean v0, Lcn/workbuddy/r1client/SessionController;->dumpEnabled:Z

    new-instance v0, Ljava/io/File;

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "stereo_probe"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    sput-boolean v0, Lcn/workbuddy/r1client/SessionController;->probeEnabled:Z

    const/16 v0, 0x8

    const/16 v3, 0x10

    const/16 v4, 0x20

    const/4 v6, 0x4

    filled-new-array {v2, v4, v3, v0, v6}, [I

    move-result-object v2

    const/4 v4, 0x0

    :goto_20d
    const/4 v6, 0x5

    if-ge v4, v6, :cond_23a

    new-instance v6, Ljava/io/File;

    sget-object v7, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "gain"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v9, v2, v4

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_237

    aget v3, v2, v4

    goto :goto_23a

    :cond_237
    add-int/lit8 v4, v4, 0x1

    goto :goto_20d

    :cond_23a
    :goto_23a
    sput v3, Lcn/workbuddy/r1client/AudioCapture;->uplinkGain:I

    new-instance v2, Ljava/io/File;

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "src_uni4mic"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    sput-boolean v2, Lcn/workbuddy/r1client/AudioCapture;->useUni4mic:Z

    sput-boolean v5, Lcn/workbuddy/r1client/AudioCapture;->useBridge:Z

    new-instance v2, Ljava/io/File;

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "no_usc_tap"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_266

    const/4 v2, 0x1

    goto :goto_267

    :cond_266
    const/4 v2, 0x0

    :goto_267
    sput-boolean v2, Lcn/workbuddy/r1client/AudioCapture;->useUscTap:Z

    new-instance v2, Ljava/io/File;

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "no_sess_bind"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    sput-boolean v2, Lcn/workbuddy/r1client/AudioCapture;->noSessBind:Z

    new-instance v2, Ljava/io/File;

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "alc_on"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    sput-boolean v2, Lcn/workbuddy/r1client/AudioCapture;->alcEnabled:Z

    new-instance v2, Ljava/io/File;

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "keep_wake_audio"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2a4

    const/4 v2, 0x1

    goto :goto_2a5

    :cond_2a4
    const/4 v2, 0x0

    :goto_2a5
    invoke-static {v2}, Lcn/workbuddy/r1client/SessionController;->setDropWakeWordAudio(Z)V

    invoke-static {v5}, Lcn/workbuddy/r1client/SessionController;->setVadBargeIn(Z)V

    const/4 v2, 0x7

    new-array v3, v2, [I

    fill-array-data v3, :array_466

    const/4 v4, 0x0

    :goto_2b2
    if-ge v4, v2, :cond_2d8

    new-instance v5, Ljava/io/File;

    sget-object v6, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "vadrms"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v8, v3, v4

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2b2

    :cond_2d8
    new-array v2, v0, [I

    fill-array-data v2, :array_478

    const/4 v3, 0x0

    :goto_2de
    if-ge v3, v0, :cond_304

    new-instance v4, Ljava/io/File;

    sget-object v5, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "barge_raw"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v7, v2, v3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2de

    :cond_304
    new-instance v0, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "vad_on"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "no_music_resume"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_329

    const/4 v0, 0x1

    goto :goto_32a

    :cond_329
    const/4 v0, 0x0

    :goto_32a
    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->setEnabled(Z)V

    new-instance v0, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "music_pause_tts"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->setTtsPause(Z)V

    new-instance v0, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "pause_on_wakeup"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->setSelfPause(Z)V

    new-instance v0, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "my_music_off"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcn/workbuddy/r1client/PlayerBridge;->setMyMusic(Z)V

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->init(Landroid/content/Context;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "xz audio cfg: aec="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcn/workbuddy/r1client/AudioCapture;->aecEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " gain="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcn/workbuddy/r1client/AudioCapture;->uplinkGain:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " src_vrec="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcn/workbuddy/r1client/AudioCapture;->useVoiceRec:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " src_uni4mic="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcn/workbuddy/r1client/AudioCapture;->useUni4mic:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " usc_tap="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcn/workbuddy/r1client/AudioCapture;->useUscTap:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " music_resume="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->isEnabled()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " music_pause_tts="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->isTtsPause()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " my_music="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isMyMusic()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " lights="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->state()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " drop_wake_audio="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcn/workbuddy/r1client/SessionController;->dropWakeWordAudio:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_3eb
    .catchall {:try_start_188 .. :try_end_3eb} :catchall_3ec

    goto :goto_3f2

    :catchall_3ec
    move-exception v0

    const-string v2, "audio cfg flag read failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_3f2
    :try_start_3f2
    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    new-instance v2, Ljava/io/File;

    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "voice_off"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    invoke-static {v0, v2}, Lcn/workbuddy/r1client/VoicePower;->boot(Landroid/content/Context;Z)V
    :try_end_408
    .catchall {:try_start_3f2 .. :try_end_408} :catchall_409

    goto :goto_40f

    :catchall_409
    move-exception v0

    const-string v2, "voice power boot: "

    .line 0
    invoke-static {v2, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    :goto_40f
    new-instance v5, Lcn/workbuddy/r1client/AudioCapture;

    invoke-direct {v5}, Lcn/workbuddy/r1client/AudioCapture;-><init>()V

    sput-object v5, Lcn/workbuddy/r1client/XzBootstrap;->mic:Lcn/workbuddy/r1client/AudioCapture;

    new-instance v0, Lcn/workbuddy/r1client/SessionController;

    sget-object v4, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    sget-object v6, Lcn/workbuddy/r1client/XzBootstrap;->opus:Lcn/workbuddy/r1client/OpusCodec;

    sget-object v7, Lcn/workbuddy/r1client/XzBootstrap;->player:Lcn/workbuddy/r1client/TtsPlayer;

    const/4 v8, 0x0

    sget-object v9, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    move-object v3, v0

    invoke-direct/range {v3 .. v9}, Lcn/workbuddy/r1client/SessionController;-><init>(Landroid/content/Context;Lcn/workbuddy/r1client/AudioCapture;Lcn/workbuddy/r1client/OpusCodec;Lcn/workbuddy/r1client/TtsPlayer;Lcn/workbuddy/r1client/KwsEngine;Lcn/workbuddy/r1client/XiaoZhiWs;)V

    sput-object v0, Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->mic:Lcn/workbuddy/r1client/AudioCapture;

    invoke-virtual {v2, v0}, Lcn/workbuddy/r1client/AudioCapture;->setFrameListener(Lcn/workbuddy/r1client/AudioCapture$FrameListener;)V

    const-string v0, "xz pipeline ready (USC-KWS-ONLY: self sherpa KWS off, mic released in IDLE)"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-static {v0}, Lcn/workbuddy/r1client/PlayerBridge;->init(Landroid/content/Context;)Z

    invoke-static {}, Lcn/workbuddy/r1client/ProgKeeper;->start()V

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-static {v0}, Lcn/workbuddy/r1client/Fav;->init(Landroid/content/Context;)V

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-static {v0}, Lcn/workbuddy/r1client/Prog;->init(Landroid/content/Context;)V

    :try_start_443
    invoke-static {}, Lcn/workbuddy/r1client/ProgProgress;->start()V
    :try_end_446
    .catchall {:try_start_443 .. :try_end_446} :catchall_447

    goto :goto_44d

    :catchall_447
    move-exception v0

    const-string v2, "prog progress: "

    .line 0
    invoke-static {v2, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    :goto_44d
    :try_start_44d
    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-static {v0}, Lcn/workbuddy/r1client/Alarm;->init(Landroid/content/Context;)V
    :try_end_452
    .catchall {:try_start_44d .. :try_end_452} :catchall_453

    goto :goto_459

    :catchall_453
    move-exception v0

    const-string v2, "alarm init: "

    .line 0
    invoke-static {v2, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    :goto_459
    :try_start_459
    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-static {v0}, Lcn/workbuddy/r1client/WebConsole;->init(Landroid/content/Context;)V
    :try_end_45e
    .catchall {:try_start_459 .. :try_end_45e} :catchall_45f

    goto :goto_465

    :catchall_45f
    move-exception v0

    const-string v2, "web console init: "

    .line 0
    invoke-static {v2, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_465
    return-void

    :array_466
    .array-data 4
        0x258
        0x320
        0x3e8
        0x578
        0x708
        0x7d0
        0xbb8
    .end array-data

    :array_478
    .array-data 4
        0x3c
        0x46
        0x50
        0x5a
        0x64
        0x78
        0x96
        0xc8
    .end array-data
.end method

.method public static debugWakeup()Z
    .registers 3

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;

    if-nez v0, :cond_12

    const-string v0, "XZ"

    const-string v1, "debugWakeup: session == null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "web: debug wakeup FAIL (session \u8fd8\u6ca1\u8d77\u6765)"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    :cond_12
    sget-object v1, Lcn/workbuddy/r1client/XzBootstrap;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcn/workbuddy/r1client/XzBootstrap$7;

    invoke-direct {v2, v0}, Lcn/workbuddy/r1client/XzBootstrap$7;-><init>(Lcn/workbuddy/r1client/SessionController;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 v0, 0x1

    return v0
.end method

.method public static dropWs(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-string v1, "web: ws drop ("

    const-string v2, ") \u2014\u2014 \u4e0b\u4e00\u53e5\u91cd\u65b0\u63e1\u624b / \u91cd\u65b0\u4e0a\u62a5 MCP \u5de5\u5177\u8868"

    .line 0
    invoke-static {v1, p0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 0
    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    sget-object v1, Lcn/workbuddy/r1client/XzBootstrap;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcn/workbuddy/r1client/XzBootstrap$6;

    invoke-direct {v2, v0, p0}, Lcn/workbuddy/r1client/XzBootstrap$6;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static ensureTts()V
    .registers 5

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ttsAttemptDone:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcn/workbuddy/r1client/XzBootstrap$9;

    invoke-direct {v3, v0}, Lcn/workbuddy/r1client/XzBootstrap$9;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    const-string v4, "xz-tts-init"

    invoke-direct {v2, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    const-wide/16 v3, 0x1f40

    :try_start_24
    invoke-virtual {v2, v3, v4}, Ljava/lang/Thread;->join(J)V
    :try_end_27
    .catch Ljava/lang/InterruptedException; {:try_start_24 .. :try_end_27} :catch_27

    :catch_27
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "tts init ok="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "XZ"

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static fillStatus(Lorg/json/JSONObject;)V
    .registers 5

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sget-object v1, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    const-string v2, "url"

    if-nez v1, :cond_e

    const-string v3, ""

    goto :goto_12

    :cond_e
    invoke-virtual {v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->getUrl()Ljava/lang/String;

    move-result-object v3

    :goto_12
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "open"

    if-eqz v1, :cond_21

    invoke-virtual {v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_21

    const/4 v1, 0x1

    goto :goto_22

    :cond_21
    const/4 v1, 0x0

    :goto_22
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "ws"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sget-object v1, Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;

    const-string v2, "state"

    if-nez v1, :cond_38

    const-string v3, "-"

    goto :goto_40

    :cond_38
    invoke-virtual {v1}, Lcn/workbuddy/r1client/SessionController;->getState()Lcn/workbuddy/r1client/SessionController$State;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v3

    :goto_40
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v1, :cond_57

    const-string v2, "raw"

    invoke-virtual {v1}, Lcn/workbuddy/r1client/SessionController;->rawLevel()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "rawPeak"

    invoke-virtual {v1}, Lcn/workbuddy/r1client/SessionController;->rawPeakLevel()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_57
    const-string v1, "session"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "music"

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->statusJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "ringVolOn"

    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->isTouched()Z

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "musicVolUser"

    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->userMusic()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "voice"

    invoke-static {}, Lcn/workbuddy/r1client/VoicePower;->json()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_80
    .catchall {:try_start_0 .. :try_end_80} :catchall_81

    goto :goto_89

    :catchall_81
    move-exception p0

    const-string v0, "fill status: "

    const-string v1, "XZ"

    .line 0
    invoke-static {v0, p0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_89
    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .registers 4

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->booted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    const-string v1, "XZ"

    if-nez v0, :cond_12

    const-string p0, "already booted, skip"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_12
    :try_start_12
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;
    :try_end_18
    .catchall {:try_start_12 .. :try_end_18} :catchall_2e

    new-instance p0, Ljava/lang/Thread;

    new-instance v0, Lcn/workbuddy/r1client/XzBootstrap$1;

    invoke-direct {v0}, Lcn/workbuddy/r1client/XzBootstrap$1;-><init>()V

    const-string v1, "xz-boot"

    invoke-direct {p0, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->startLivenessTick()V

    return-void

    :catchall_2e
    move-exception p0

    const-string v0, "app context failed"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static injectAssets(Ljava/lang/String;)V
    .registers 11

    const-string v0, "]"

    const-string v1, "addAssetPath cookie="

    const-string v2, "XZ"

    if-nez p0, :cond_9

    return-void

    :cond_9
    :try_start_9
    sget-object v3, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-class v4, Landroid/content/res/AssetManager;

    const-string v5, "addAssetPath"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v8, v7, v9

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-array v5, v6, [Ljava/lang/Object;

    aput-object p0, v5, v9

    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "kws"

    invoke-virtual {v3, v5}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_47

    array-length v5, v3

    :goto_38
    if-ge v9, v5, :cond_47

    aget-object v6, v3, v9

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x20

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_38

    :cond_47
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " assets/kws=["

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " kws=["

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_91
    .catchall {:try_start_9 .. :try_end_91} :catchall_92

    goto :goto_a9

    :catchall_92
    move-exception p0

    const-string v0, "injectAssets failed"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "injectAssets FAILED: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :goto_a9
    return-void
.end method

.method private static injectNativeLibDir(Ljava/lang/String;)V
    .registers 11

    const-string v0, "XZ"

    const-string v1, "inject nativeLibraryDir="

    const-string v2, "inject nativeLibraryDir(File[]) "

    const-string v3, "inject nativeLibraryDir(List) "

    const-string v4, "unknown nativeLibraryDirectories type: "

    if-nez p0, :cond_d

    return-void

    :cond_d
    :try_start_d
    sget-object v5, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    const-string v6, "dalvik.system.BaseDexClassLoader"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "pathList"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v8, "nativeLibraryDirectories"

    invoke-virtual {v6, v8}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    instance-of v9, v8, [Ljava/io/File;

    if-eqz v9, :cond_5a

    check-cast v8, [Ljava/io/File;

    array-length v3, v8

    add-int/2addr v3, v7

    new-array v3, v3, [Ljava/io/File;

    array-length v4, v8

    const/4 v7, 0x0

    invoke-static {v8, v7, v3, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v4, v8

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    aput-object v7, v3, v4

    invoke-virtual {v6, v5, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_56
    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6d

    :cond_5a
    instance-of v2, v8, Ljava/util/List;

    if-eqz v2, :cond_75

    check-cast v8, Ljava/util/List;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_56

    :goto_6d
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    goto :goto_9c

    :cond_75
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_84
    .catchall {:try_start_d .. :try_end_84} :catchall_85

    return-void

    :catchall_85
    move-exception p0

    const-string v1, "injectNativeLibDir failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "injectNativeLibDir FAILED: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :goto_9c
    return-void
.end method

.method private static mirrorSoToExecDirs(Ljava/io/File;)V
    .registers 13

    const-string v0, "mirror so -> "

    const-string v1, "XZ"

    const-string v2, "/data/local/tmp"

    const-string v3, "/data/local"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_e
    const/4 v5, 0x2

    if-ge v4, v5, :cond_8e

    aget-object v5, v2, v4

    new-instance v6, Ljava/io/File;

    const-string v7, "libr1opus.so"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_1a
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_2e

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v9

    cmp-long v11, v7, v9

    if-nez v11, :cond_2e

    const/4 v7, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v7, 0x0

    :goto_2f
    if-eqz v7, :cond_32

    goto :goto_8b

    :cond_32
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v9, 0x10000

    new-array v9, v9, [B

    :goto_40
    invoke-virtual {v7, v9}, Ljava/io/InputStream;->read([B)I

    move-result v10

    if-lez v10, :cond_4a

    invoke-virtual {v8, v9, v3, v10}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_40

    :cond_4a
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " len="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_72
    .catchall {:try_start_1a .. :try_end_72} :catchall_73

    goto :goto_8b

    :catchall_73
    move-exception v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " failed: "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_8b
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    :cond_8e
    return-void
.end method

.method public static otaUrl()Ljava/lang/String;
    .registers 2

    const-string v0, "ota_url"

    invoke-static {v0}, Lcn/workbuddy/r1client/XzBootstrap;->readLineFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_14

    :cond_e
    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-static {v0}, Lcn/workbuddy/r1client/OtaClient;->otaUrlOf(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    :cond_14
    return-object v0
.end method

.method public static readLineFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_4f

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-eqz p0, :cond_4f

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x1000

    cmp-long p0, v2, v4

    if-lez p0, :cond_27

    goto :goto_4f

    :cond_27
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int p0, v2

    new-array p0, p0, [B

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_33
    .catchall {:try_start_1 .. :try_end_33} :catchall_4f

    :try_start_33
    invoke-virtual {v2, p0}, Ljava/io/InputStream;->read([B)I

    move-result v1
    :try_end_37
    .catchall {:try_start_33 .. :try_end_37} :catchall_4a

    :try_start_37
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    if-gtz v1, :cond_3d

    return-object v0

    :cond_3d
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    const/4 v4, 0x0

    invoke-direct {v2, p0, v4, v1, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_4a
    move-exception p0

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    throw p0
    :try_end_4f
    .catchall {:try_start_37 .. :try_end_4f} :catchall_4f

    :catchall_4f
    :cond_4f
    :goto_4f
    return-object v0
.end method

.method public static restartWs()V
    .registers 3

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-string v1, "web: ws probe restart requested"

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    sget-object v1, Lcn/workbuddy/r1client/XzBootstrap;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcn/workbuddy/r1client/XzBootstrap$5;

    invoke-direct {v2, v0}, Lcn/workbuddy/r1client/XzBootstrap$5;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static selfHostLibr1opus()V
    .registers 26

    const-string v0, " len="

    const-string v1, "XZ"

    const-string v2, "libr1opus.so already self-hosted at files/ ("

    :try_start_6
    new-instance v3, Ljava/io/File;

    sget-object v4, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "libr1opus.so"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4
    :try_end_17
    .catchall {:try_start_6 .. :try_end_17} :catchall_267

    const/16 v6, 0x4c

    const/16 v7, 0x45

    const/16 v8, 0x7f

    const-string v9, "r"

    const/4 v10, 0x2

    const/4 v11, 0x3

    const-wide/16 v12, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-eqz v4, :cond_6f

    :try_start_27
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v16

    cmp-long v4, v16, v12

    if-lez v4, :cond_6f

    new-instance v4, Ljava/io/RandomAccessFile;

    invoke-direct {v4, v3, v9}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v12, 0x8

    new-array v13, v12, [B

    invoke-virtual {v4, v13}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v5

    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V

    if-ne v5, v12, :cond_6f

    aget-byte v4, v13, v15

    if-ne v4, v8, :cond_6f

    aget-byte v4, v13, v14

    if-ne v4, v7, :cond_6f

    aget-byte v4, v13, v10

    if-ne v4, v6, :cond_6f

    aget-byte v4, v13, v11

    const/16 v5, 0x46

    if-ne v4, v5, :cond_6f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "B)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v3}, Lcn/workbuddy/r1client/XzBootstrap;->mirrorSoToExecDirs(Ljava/io/File;)V

    return-void

    :cond_6f
    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/io/RandomAccessFile;

    invoke-direct {v2, v4, v9}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_81
    .catchall {:try_start_27 .. :try_end_81} :catchall_267

    const/16 v5, 0x10

    :try_start_83
    new-array v5, v5, [B

    const-wide/16 v12, 0x0

    invoke-virtual {v2, v12, v13}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v2, v5}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v9

    const/4 v12, 0x4

    if-lt v9, v12, :cond_ab

    aget-byte v9, v5, v15

    const/16 v13, 0x64

    if-ne v9, v13, :cond_ab

    aget-byte v9, v5, v14

    const/16 v13, 0x65

    if-ne v9, v13, :cond_ab

    aget-byte v9, v5, v10

    const/16 v10, 0x78

    if-ne v9, v10, :cond_ab

    aget-byte v5, v5, v11

    const/16 v9, 0xa

    if-ne v5, v9, :cond_ab

    const/4 v5, 0x1

    goto :goto_ac

    :cond_ab
    const/4 v5, 0x0

    :goto_ac
    if-nez v5, :cond_b7

    const-string v0, "base.apk is not janus (no dex prefix), skip self-host"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b3
    .catchall {:try_start_83 .. :try_end_b3} :catchall_25f

    :try_start_b3
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_b6
    .catchall {:try_start_b3 .. :try_end_b6} :catchall_267

    return-void

    :cond_b7
    :try_start_b7
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v9, 0x4000000

    invoke-static {v4, v5, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    const-wide/16 v12, 0x0

    invoke-virtual {v2, v12, v13}, Ljava/io/RandomAccessFile;->seek(J)V

    const/high16 v12, 0x40000

    new-array v13, v12, [B

    const/16 v19, -0x1

    const-wide/16 v6, 0x0

    :goto_cf
    cmp-long v21, v6, v9

    if-gez v21, :cond_12d

    int-to-long v14, v12

    sub-long v11, v9, v6

    invoke-static {v14, v15, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    long-to-int v12, v11

    invoke-virtual {v2, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 v11, 0x0

    invoke-virtual {v2, v13, v11, v12}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v12

    if-gtz v12, :cond_e6

    goto :goto_12d

    :cond_e6
    const/4 v11, 0x0

    :goto_e7
    add-int/lit8 v14, v11, 0x3

    if-ge v14, v12, :cond_118

    aget-byte v15, v13, v11

    if-ne v15, v8, :cond_10d

    add-int/lit8 v15, v11, 0x1

    aget-byte v15, v13, v15

    const/16 v8, 0x45

    if-ne v15, v8, :cond_10d

    add-int/lit8 v15, v11, 0x2

    aget-byte v15, v13, v15

    const/16 v8, 0x4c

    if-ne v15, v8, :cond_10d

    aget-byte v14, v13, v14

    const/16 v15, 0x46

    move-wide/from16 v24, v9

    if-ne v14, v15, :cond_111

    int-to-long v8, v11

    add-long/2addr v8, v6

    long-to-int v9, v8

    move/from16 v19, v9

    goto :goto_11c

    :cond_10d
    move-wide/from16 v24, v9

    const/16 v15, 0x46

    :cond_111
    add-int/lit8 v11, v11, 0x1

    move-wide/from16 v9, v24

    const/16 v8, 0x7f

    goto :goto_e7

    :cond_118
    move-wide/from16 v24, v9

    const/16 v15, 0x46

    :goto_11c
    if-ltz v19, :cond_11f

    goto :goto_12d

    :cond_11f
    add-int/lit8 v12, v12, -0x3

    int-to-long v8, v12

    add-long/2addr v6, v8

    move-wide/from16 v9, v24

    const/16 v8, 0x7f

    const/4 v11, 0x3

    const/high16 v12, 0x40000

    const/4 v14, 0x1

    const/4 v15, 0x0

    goto :goto_cf

    :cond_12d
    :goto_12d
    move/from16 v6, v19

    if-gez v6, :cond_13a

    const-string v0, "no ELF found in base.apk prefix, skip self-host"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_136
    .catchall {:try_start_b7 .. :try_end_136} :catchall_25f

    :try_start_136
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_139
    .catchall {:try_start_136 .. :try_end_139} :catchall_267

    return-void

    :cond_13a
    :try_start_13a
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    int-to-long v8, v6

    invoke-virtual {v2, v8, v9}, Ljava/io/RandomAccessFile;->seek(J)V

    const/high16 v10, 0x20000

    new-array v11, v10, [B
    :try_end_147
    .catchall {:try_start_13a .. :try_end_147} :catchall_25f

    const-wide/16 v12, -0x1

    move-wide v13, v12

    const/4 v12, 0x0

    :goto_14b
    const/16 v15, 0x400

    if-ge v12, v15, :cond_1d0

    move-wide/from16 v19, v13

    int-to-long v13, v12

    move-object/from16 v18, v0

    move-object v15, v1

    int-to-long v0, v10

    mul-long v13, v13, v0

    add-long/2addr v13, v8

    cmp-long v0, v13, v4

    if-ltz v0, :cond_15f

    :goto_15d
    goto/16 :goto_1d3

    :cond_15f
    :try_start_15f
    invoke-virtual {v2, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v2, v11}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v0

    if-gtz v0, :cond_169

    goto :goto_15d

    :cond_169
    const/4 v1, 0x0

    invoke-virtual {v7, v11, v1, v0}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    const/4 v1, 0x0

    :goto_16e
    add-int/lit8 v10, v1, 0x3

    if-ge v10, v0, :cond_19e

    move/from16 v22, v0

    aget-byte v0, v11, v1

    move-wide/from16 v23, v4

    const/16 v4, 0x50

    if-ne v0, v4, :cond_193

    add-int/lit8 v0, v1, 0x1

    aget-byte v0, v11, v0

    const/16 v4, 0x4b

    if-ne v0, v4, :cond_193

    add-int/lit8 v0, v1, 0x2

    aget-byte v0, v11, v0

    const/4 v4, 0x3

    if-ne v0, v4, :cond_194

    aget-byte v0, v11, v10

    const/4 v5, 0x4

    if-ne v0, v5, :cond_195

    int-to-long v0, v1

    add-long/2addr v13, v0

    goto :goto_1a4

    :cond_193
    const/4 v4, 0x3

    :cond_194
    const/4 v5, 0x4

    :cond_195
    add-int/lit8 v1, v1, 0x1

    move/from16 v0, v22

    move-wide/from16 v4, v23

    const/high16 v10, 0x20000

    goto :goto_16e

    :cond_19e
    move-wide/from16 v23, v4

    const/4 v4, 0x3

    const/4 v5, 0x4

    move-wide/from16 v13, v19

    :goto_1a4
    const-wide/16 v0, 0x0

    cmp-long v10, v13, v0

    if-ltz v10, :cond_1c4

    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    sub-long/2addr v13, v8

    cmp-long v5, v13, v0

    if-lez v5, :cond_1c2

    array-length v0, v4

    int-to-long v0, v0

    cmp-long v5, v13, v0

    if-gez v5, :cond_1c2

    long-to-int v0, v13

    new-array v1, v0, [B

    const/4 v10, 0x0

    invoke-static {v4, v10, v1, v10, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v4, v1

    goto :goto_1d5

    :cond_1c2
    const/4 v10, 0x0

    goto :goto_1d5

    :cond_1c4
    const/4 v10, 0x0

    add-int/lit8 v12, v12, 0x1

    move-object v1, v15

    move-object/from16 v0, v18

    move-wide/from16 v4, v23

    const/high16 v10, 0x20000

    goto/16 :goto_14b

    :cond_1d0
    move-object/from16 v18, v0

    move-object v15, v1

    :goto_1d3
    const/4 v10, 0x0

    const/4 v4, 0x0

    :goto_1d5
    if-eqz v4, :cond_1da

    array-length v0, v4

    if-nez v0, :cond_1e5

    :cond_1da
    const v0, 0x4c5e4

    new-array v4, v0, [B

    invoke-virtual {v2, v8, v9}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v2, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    :cond_1e5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "self-host so: start="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v5, v4

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_202
    .catchall {:try_start_15f .. :try_end_202} :catchall_25d

    :try_start_202
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0, v4}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v5

    array-length v0, v4

    int-to-long v7, v0

    cmp-long v0, v5, v7

    if-nez v0, :cond_21c

    const/4 v14, 0x1

    goto :goto_21d

    :cond_21c
    const/4 v14, 0x0

    :goto_21d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "libr1opus.so self-hosted -> files/ ok="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "self-host libr1opus ok="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {v3}, Lcn/workbuddy/r1client/XzBootstrap;->mirrorSoToExecDirs(Ljava/io/File;)V

    goto :goto_26e

    :catchall_25d
    move-exception v0

    goto :goto_261

    :catchall_25f
    move-exception v0

    move-object v15, v1

    :goto_261
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    throw v0
    :try_end_265
    .catchall {:try_start_202 .. :try_end_265} :catchall_265

    :catchall_265
    move-exception v0

    goto :goto_269

    :catchall_267
    move-exception v0

    move-object v15, v1

    :goto_269
    const-string v1, "selfHostLibr1opus failed (proceed to r1client borrow)"

    invoke-static {v15, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_26e
    return-void
.end method

.method public static serverToken()Ljava/lang/String;
    .registers 1

    const-string v0, "server_token"

    invoke-static {v0}, Lcn/workbuddy/r1client/XzBootstrap;->readLineFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_a

    const-string v0, ""

    :cond_a
    return-object v0
.end method

.method private static startKwsAsync()V
    .registers 3

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->mainHandler:Landroid/os/Handler;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/workbuddy/r1client/XzBootstrap$8;

    invoke-direct {v2, v0}, Lcn/workbuddy/r1client/XzBootstrap$8;-><init>(Landroid/os/Handler;)V

    const-string v0, "xz-kws-init"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v0, 0x5

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setPriority(I)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static startLivenessTick()V
    .registers 4

    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcn/workbuddy/r1client/XzBootstrap$10;

    invoke-direct {v1}, Lcn/workbuddy/r1client/XzBootstrap$10;-><init>()V

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static tokenEffective()Ljava/lang/String;
    .registers 2

    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->serverToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_b

    return-object v0

    :cond_b
    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    if-nez v0, :cond_12

    const-string v0, ""

    goto :goto_16

    :cond_12
    invoke-virtual {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->getToken()Ljava/lang/String;

    move-result-object v0

    :goto_16
    return-object v0
.end method

.method public static writeLineFile(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_2d

    if-nez p1, :cond_18

    :try_start_13
    const-string p1, ""

    goto :goto_18

    :catchall_16
    move-exception p1

    goto :goto_29

    :cond_18
    :goto_18
    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V
    :try_end_24
    .catchall {:try_start_13 .. :try_end_24} :catchall_16

    :try_start_24
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    const/4 p0, 0x1

    return p0

    :goto_29
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    throw p1
    :try_end_2d
    .catchall {:try_start_24 .. :try_end_2d} :catchall_2d

    :catchall_2d
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "writeLineFile "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "XZ"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static wsEffective()Ljava/lang/String;
    .registers 1

    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->wsOverride()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    sget-object v0, Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;

    if-nez v0, :cond_e

    const-string v0, ""

    goto :goto_12

    :cond_e
    invoke-virtual {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->getUrl()Ljava/lang/String;

    move-result-object v0

    :goto_12
    return-object v0
.end method

.method public static wsOverride()Ljava/lang/String;
    .registers 2

    const-string v0, "ws_url"

    invoke-static {v0}, Lcn/workbuddy/r1client/XzBootstrap;->readLineFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_f

    :cond_e
    const/4 v0, 0x0

    :cond_f
    return-object v0
.end method
