.class public final Lcn/workbuddy/r1client/DeviceCtl;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "DeviceCtl"

.field private static app:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static exec([Ljava/lang/String;I)Ljava/lang/String;
    .registers 16

    const-string v0, "TMPDIR="

    const-string v1, "HOME="

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_9
    sget-object v3, Lcn/workbuddy/r1client/DeviceCtl;->app:Landroid/content/Context;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_51

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    sget-object v6, Lcn/workbuddy/r1client/DeviceCtl;->app:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    const/4 v7, 0x6

    new-array v7, v7, [Ljava/lang/String;

    const-string v8, "PATH=/sbin:/vendor/bin:/system/sbin:/system/bin:/system/xbin"

    aput-object v8, v7, v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v7, v4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    aput-object v0, v7, v1

    const-string v0, "ANDROID_DATA=/data"

    const/4 v1, 0x3

    aput-object v0, v7, v1

    const-string v0, "ANDROID_ROOT=/system"

    const/4 v1, 0x4

    aput-object v0, v7, v1

    const-string v0, "LD_LIBRARY_PATH=/vendor/lib:/system/lib"

    const/4 v1, 0x5

    aput-object v0, v7, v1

    goto :goto_53

    :cond_51
    const/4 v6, 0x0

    move-object v7, v6

    :goto_53
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0, p0, v7, v6}, Ljava/lang/Runtime;->exec([Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3, v0}, Lcn/workbuddy/r1client/DeviceCtl;->pump(Ljava/io/InputStream;Ljava/lang/StringBuilder;)Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {p0}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-static {v6, v1}, Lcn/workbuddy/r1client/DeviceCtl;->pump(Ljava/io/InputStream;Ljava/lang/StringBuilder;)Ljava/lang/Thread;

    move-result-object v6

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    :catchall_7f
    :goto_7f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9
    :try_end_83
    .catchall {:try_start_9 .. :try_end_83} :catchall_dd

    sub-long/2addr v9, v7

    int-to-long v11, p1

    cmp-long v13, v9, v11

    if-gez v13, :cond_94

    :try_start_89
    invoke-virtual {p0}, Ljava/lang/Process;->exitValue()I

    move-result v5
    :try_end_8d
    .catch Ljava/lang/IllegalThreadStateException; {:try_start_89 .. :try_end_8d} :catch_8e
    .catchall {:try_start_89 .. :try_end_8d} :catchall_dd

    goto :goto_99

    :catch_8e
    const-wide/16 v9, 0x50

    :try_start_90
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_7f

    goto :goto_7f

    :cond_94
    const/16 v4, -0x3e7

    const/4 v4, 0x0

    const/16 v5, -0x3e7

    :goto_99
    if-nez v4, :cond_ac

    :try_start_9b
    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V
    :try_end_9e
    .catchall {:try_start_9b .. :try_end_9e} :catchall_9e

    :catchall_9e
    :try_start_9e
    const-string p0, "exit=timeout(>"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "ms)"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b4

    :cond_ac
    const-string p0, "exit="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_b4
    const-wide/16 p0, 0x190

    invoke-virtual {v3, p0, p1}, Ljava/lang/Thread;->join(J)V

    invoke-virtual {v6, p0, p1}, Ljava/lang/Thread;->join(J)V

    const-string p0, " out="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/DeviceCtl;->sq(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " err="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/DeviceCtl;->sq(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_dc
    .catchall {:try_start_9e .. :try_end_dc} :catchall_dd

    goto :goto_ed

    :catchall_dd
    move-exception p0

    const-string p1, "exec FAIL "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "DeviceCtl"

    const-string v0, "exec fail"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_ed
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 1

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcn/workbuddy/r1client/DeviceCtl;->app:Landroid/content/Context;

    :cond_8
    return-void
.end method

.method private static joined([Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    array-length v3, p0

    if-ge v2, v3, :cond_19

    if-lez v2, :cond_11

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_11
    aget-object v3, p0, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x78

    if-le v0, v2, :cond_3a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u2026"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_3a
    return-object p0
.end method

.method private static pump(Ljava/io/InputStream;Ljava/lang/StringBuilder;)Ljava/lang/Thread;
    .registers 4

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/workbuddy/r1client/DeviceCtl$1;

    invoke-direct {v1, p0, p1}, Lcn/workbuddy/r1client/DeviceCtl$1;-><init>(Ljava/io/InputStream;Ljava/lang/StringBuilder;)V

    const-string p0, "ctl-pump"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method public static reboot()Ljava/lang/String;
    .registers 9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "id"

    const-string v2, "/system/bin/sh"

    const-string v3, "-c"

    filled-new-array {v2, v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xfa0

    invoke-static {v1, v4}, Lcn/workbuddy/r1client/DeviceCtl;->exec([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "web: reboot requested | "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const/4 v1, 0x5

    new-array v4, v1, [[Ljava/lang/String;

    const-string v5, "/system/bin/adb"

    const-string v6, "reboot"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    aput-object v7, v4, v8

    const-string v7, "/system/bin/adb connect 127.0.0.1:5555 >/dev/null 2>&1; /system/bin/adb -s 127.0.0.1:5555 reboot"

    filled-new-array {v2, v3, v7}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v4, v3

    const-string v2, "shell"

    filled-new-array {v5, v2, v6}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v4, v3

    const-string v2, "/system/bin/reboot"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v4, v3

    const-string v2, "/system/bin/setprop"

    const-string v3, "sys.powerctl"

    filled-new-array {v2, v3, v6}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v4, v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v0, 0xa

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_6d
    if-ge v8, v1, :cond_d0

    aget-object v3, v4, v8

    const/16 v5, 0x1770

    invoke-static {v3, v5}, Lcn/workbuddy/r1client/DeviceCtl;->exec([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v5, v8, 0x1

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ") "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v4, v8

    invoke-static {v6}, Lcn/workbuddy/r1client/DeviceCtl;->joined([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\n   -> "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v6, "exit=0"

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_ce

    const-string v0, "\n\u5df2\u53d1\u51fa\u91cd\u542f\u6307\u4ee4\uff08\u7b2c "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u6761\u6210\u529f\uff09\u3002\u97f3\u7bb1\u5927\u7ea6 30s \u540e\u56de\u6765\uff0c\u672c\u9875\u4f1a\u81ea\u52a8\u91cd\u8fde\u3002"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "reboot: \u547d\u4e2d\u7b56\u7565 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, v4, v8

    invoke-static {v1}, Lcn/workbuddy/r1client/DeviceCtl;->joined([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_c6
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_ce
    move v8, v5

    goto :goto_6d

    :cond_d0
    const-string v0, "\n\u4e94\u6761\u5168\u5931\u8d25\uff1a\u672c\u8fdb\u7a0b\u662f u0_a8\uff0c\u6ca1\u6709 REBOOT \u6743\u9650\u3002\u53ea\u80fd\u4ece\u7535\u8111\u4e0a adb reboot\uff0c\u6216\u8005\u76f4\u63a5\u65ad\u7535\u3002"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "reboot: \u5168\u90e8\u7b56\u7565\u5931\u8d25"

    goto :goto_c6
.end method

.method public static shell(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {}, Lcn/workbuddy/r1client/DeviceCtl;->shellEnabled()Z

    move-result v0

    if-nez v0, :cond_9

    const-string p0, "shell \u63a5\u53e3\u672a\u5f00\u542f\uff08\u8981\u5728 files/shell_api \u5efa\u4e00\u4e2a\u7a7a\u6587\u4ef6\uff0c\u6392\u969c\u5b8c\u8bb0\u5f97\u5220\uff09"

    return-object p0

    :cond_9
    if-eqz p0, :cond_2e

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_16

    goto :goto_2e

    :cond_16
    const-string v0, "web: shell "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const-string v0, "/system/bin/sh"

    const-string v1, "-c"

    filled-new-array {v0, v1, p0}, [Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x1f40

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/DeviceCtl;->exec([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2e
    :goto_2e
    const-string p0, "empty cmd"

    return-object p0
.end method

.method private static shellEnabled()Z
    .registers 4

    sget-object v0, Lcn/workbuddy/r1client/DeviceCtl;->app:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    :try_start_6
    new-instance v0, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/DeviceCtl;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "shell_api"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_17
    .catchall {:try_start_6 .. :try_end_17} :catchall_18

    return v0

    :catchall_18
    return v1
.end method

.method private static sq(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/16 v0, 0xd

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xa

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xc8

    if-le v0, v1, :cond_30

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u2026"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_30
    const-string v0, "["

    const-string v1, "]"

    .line 0
    invoke-static {v0, p0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
