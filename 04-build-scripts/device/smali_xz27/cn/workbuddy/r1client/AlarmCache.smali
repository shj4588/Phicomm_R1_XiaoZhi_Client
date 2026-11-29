.class final Lcn/workbuddy/r1client/AlarmCache;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final CONNECT_MS:I = 0x1f40

.field static final DIR_NAME:Ljava/lang/String; = "R1Alarm"

.field private static final INDEX:Ljava/lang/String; = "index.json"

.field private static final MAX_BYTES:J = 0x5000000L

.field private static final READ_MS:I = 0x4e20

.field private static final TAG:Ljava/lang/String; = "R1AlarmCache"

.field private static app:Landroid/content/Context;

.field private static dir:Ljava/io/File;

.field private static final items:Lorg/json/JSONObject;

.field private static loaded:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/AlarmCache;->loaded:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static declared-synchronized clear()Ljava/lang/String;
    .registers 10

    const-class v0, Lcn/workbuddy/r1client/AlarmCache;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->loadIndex()V

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->dir()Ljava/io/File;

    move-result-object v1

    sget-object v2, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_25

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_25
    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_27
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v2, v5, :cond_61

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    sget-object v6, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_3e

    const-string v7, ""

    goto :goto_46

    :cond_3e
    const-string v8, "file"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_46
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_5b

    if-eqz v1, :cond_5b

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    move-result v7

    if-eqz v7, :cond_5b

    add-int/lit8 v4, v4, 0x1

    :cond_5b
    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_27

    :cond_61
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->saveIndex()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u6e05 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u9996"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_7a
    .catchall {:try_start_3 .. :try_end_7a} :catchall_7c

    monitor-exit v0

    return-object v1

    :catchall_7c
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized count()I
    .registers 2

    const-class v0, Lcn/workbuddy/r1client/AlarmCache;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->loadIndex()V

    sget-object v1, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->length()I

    move-result v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_e

    monitor-exit v0

    return v1

    :catchall_e
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized desc()Ljava/lang/String;
    .registers 3

    const-class v0, Lcn/workbuddy/r1client/AlarmCache;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->dir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v1, :cond_11

    const-string v1, "\u76ee\u5f55\u5efa\u4e0d\u51fa\u6765"

    goto :goto_15

    :cond_11
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    :goto_15
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff0c\u5df2\u7f13\u5b58 "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->count()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u9996"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_2f

    monitor-exit v0

    return-object v1

    :catchall_2f
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized dir()Ljava/io/File;
    .registers 8

    const-class v0, Lcn/workbuddy/r1client/AlarmCache;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcn/workbuddy/r1client/AlarmCache;->dir:Ljava/io/File;

    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_11

    sget-object v1, Lcn/workbuddy/r1client/AlarmCache;->dir:Ljava/io/File;
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_88

    monitor-exit v0

    return-object v1

    :cond_11
    :try_start_11
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_88

    :try_start_16
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_26

    new-instance v3, Ljava/io/File;

    const-string v4, "R1Alarm"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_26

    :catchall_26
    :cond_26
    :try_start_26
    new-instance v2, Ljava/io/File;

    const-string v3, "/sdcard/R1Alarm"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v2, Ljava/io/File;

    const-string v3, "/mnt/sdcard/R1Alarm"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    :goto_3b
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_85

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;
    :try_end_47
    .catchall {:try_start_26 .. :try_end_47} :catchall_88

    :try_start_47
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_53

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-eqz v4, :cond_82

    :cond_53
    invoke-virtual {v3}, Ljava/io/File;->canWrite()Z

    move-result v4

    if-nez v4, :cond_5f

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_82

    :cond_5f
    sput-object v3, Lcn/workbuddy/r1client/AlarmCache;->dir:Ljava/io/File;
    :try_end_61
    .catchall {:try_start_47 .. :try_end_61} :catchall_63

    monitor-exit v0

    return-object v3

    :catchall_63
    move-exception v4

    :try_start_64
    const-string v5, "R1AlarmCache"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mkdir "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_82
    .catchall {:try_start_64 .. :try_end_82} :catchall_88

    :cond_82
    add-int/lit8 v2, v2, 0x1

    goto :goto_3b

    :cond_85
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    :catchall_88
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static extOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    const/16 v0, 0x3f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_11

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_11
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const-string v1, "mp3"

    if-lez v0, :cond_6c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x6

    if-le v0, v2, :cond_6c

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6b

    const-string v0, "flac"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6b

    const-string v0, "m4a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6b

    const-string v0, "aac"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6b

    const-string v0, "wav"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6b

    const-string v0, "ogg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6b

    const-string v0, "ape"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6b

    const-string v0, "wma"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6c

    :cond_6b
    return-object p0

    :cond_6c
    return-object v1
.end method

.method private static fileName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    invoke-static {p1}, Lcn/workbuddy/r1client/AlarmCache;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lcn/workbuddy/r1client/AlarmCache;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_15

    const-string p1, "alarm"

    :cond_15
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const-string v1, ""

    if-nez p1, :cond_22

    move-object p1, v1

    goto :goto_28

    :cond_22
    const-string p1, " - "

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_28
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v0, 0x50

    if-le p2, v0, :cond_3c

    const/4 p2, 0x0

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_3c
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->dir()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_91

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_91

    invoke-static {p2}, Lcn/workbuddy/r1client/AlarmCache;->ownerOfFile(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_91

    const-string v3, "_k"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_91

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcn/workbuddy/r1client/AlarmCache;->shortHash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_91
    return-object p2
.end method

.method static declared-synchronized fileOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    const-string v0, "alarm cache: "

    const-class v1, Lcn/workbuddy/r1client/AlarmCache;

    monitor-enter v1

    const/4 v2, 0x0

    if-eqz p0, :cond_6e

    :try_start_8
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_f

    goto :goto_6e

    :cond_f
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->loadIndex()V

    sget-object v3, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_18
    .catchall {:try_start_8 .. :try_end_18} :catchall_6b

    if-nez v4, :cond_1c

    monitor-exit v1

    return-object v2

    :cond_1c
    :try_start_1c
    const-string v5, "file"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->dir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_69

    if-nez v5, :cond_31

    goto :goto_69

    :cond_31
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_4d

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v5, v7, v9

    if-gtz v5, :cond_47

    goto :goto_4d

    :cond_47
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0
    :try_end_4b
    .catchall {:try_start_1c .. :try_end_4b} :catchall_6b

    monitor-exit v1

    return-object p0

    :cond_4d
    :goto_4d
    :try_start_4d
    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->saveIndex()V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u53ea\u5269\u8d26\u6ca1\u6709\u6587\u4ef6\uff0c\u9500\u8d26"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_67
    .catchall {:try_start_4d .. :try_end_67} :catchall_6b

    monitor-exit v1

    return-object v2

    :cond_69
    :goto_69
    monitor-exit v1

    return-object v2

    :catchall_6b
    move-exception p0

    monitor-exit v1

    throw p0

    :cond_6e
    :goto_6e
    monitor-exit v1

    return-object v2
.end method

.method static declared-synchronized has(Ljava/lang/String;)Z
    .registers 2

    const-class v0, Lcn/workbuddy/r1client/AlarmCache;

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Lcn/workbuddy/r1client/AlarmCache;->fileOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_e

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized init(Landroid/content/Context;)V
    .registers 4

    const-string v0, "alarm cache: "

    const-class v1, Lcn/workbuddy/r1client/AlarmCache;

    monitor-enter v1

    const/4 v2, 0x0

    if-nez p0, :cond_a

    move-object p0, v2

    goto :goto_e

    :cond_a
    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :goto_e
    sput-object p0, Lcn/workbuddy/r1client/AlarmCache;->app:Landroid/content/Context;

    sput-object v2, Lcn/workbuddy/r1client/AlarmCache;->dir:Ljava/io/File;

    const/4 p0, 0x0

    sput-boolean p0, Lcn/workbuddy/r1client/AlarmCache;->loaded:Z

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->dir()Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_22

    const-string p0, "alarm cache: \u5efa\u4e0d\u4e86\u76ee\u5f55\uff0c\u7f13\u5b58\u529f\u80fd\u4e0d\u53ef\u7528"

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_20
    .catchall {:try_start_a .. :try_end_20} :catchall_4d

    monitor-exit v1

    return-void

    :cond_22
    :try_start_22
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->loadIndex()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff0c\u5df2\u7f13\u5b58 "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u9996"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_4b
    .catchall {:try_start_22 .. :try_end_4b} :catchall_4d

    monitor-exit v1

    return-void

    :catchall_4d
    move-exception p0

    monitor-exit v1

    throw p0
.end method

.method static declared-synchronized list()Lorg/json/JSONArray;
    .registers 6

    const-class v0, Lcn/workbuddy/r1client/AlarmCache;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->loadIndex()V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    sget-object v2, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    :catchall_11
    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_38

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    sget-object v4, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_3a

    if-nez v4, :cond_26

    goto :goto_11

    :cond_26
    :try_start_26
    new-instance v5, Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "k"

    invoke-virtual {v5, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_37
    .catchall {:try_start_26 .. :try_end_37} :catchall_11

    goto :goto_11

    :cond_38
    monitor-exit v0

    return-object v1

    :catchall_3a
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static loadIndex()V
    .registers 8

    sget-boolean v0, Lcn/workbuddy/r1client/AlarmCache;->loaded:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lcn/workbuddy/r1client/AlarmCache;->loaded:Z

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->dir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_f

    return-void

    :cond_f
    new-instance v1, Ljava/io/File;

    const-string v2, "index.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_1d

    return-void

    :cond_1d
    :try_start_1d
    invoke-static {v1}, Lcn/workbuddy/r1client/AlarmCache;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "items"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_b2

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_33
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_69

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_46

    goto :goto_33

    :cond_46
    const-string v6, "file"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_66

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_60

    goto :goto_66

    :cond_60
    sget-object v6, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_33

    :cond_66
    :goto_66
    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    :cond_69
    if-lez v3, :cond_b2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "alarm cache: \u6e05\u6389 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u6761\u5931\u6548\u8d26\uff08\u6587\u4ef6\u5df2\u4e0d\u5728\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->saveIndex()V
    :try_end_87
    .catchall {:try_start_1d .. :try_end_87} :catchall_88

    goto :goto_b2

    :catchall_88
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "loadIndex: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "R1AlarmCache"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "alarm cache: index.json \u8bfb\u574f\u4e86\uff08"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "\uff09\uff0c\u6309\u7a7a\u8d26\u5904\u7406"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_b2
    :goto_b2
    return-void
.end method

.method private static ownerOfFile(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6

    sget-object v0, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget-object v2, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_6

    const-string v3, "file"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    :try_start_28
    const-string p0, "_k"

    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2d
    .catchall {:try_start_28 .. :try_end_2d} :catchall_2d

    :catchall_2d
    return-object v2

    :cond_2e
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .registers 6

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x400000

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v1, v0

    new-array v0, v1, [B

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 p0, 0x0

    const/4 v3, 0x0

    :goto_15
    if-ge v3, v1, :cond_21

    sub-int v4, v1, v3

    :try_start_19
    invoke-virtual {v2, v0, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    if-lez v4, :cond_21

    add-int/2addr v3, v4

    goto :goto_15

    :cond_21
    new-instance v1, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v1, v0, p0, v3, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_28
    .catchall {:try_start_19 .. :try_end_28} :catchall_2c

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    return-object v1

    :catchall_2c
    move-exception p0

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    throw p0
.end method

.method static declared-synchronized remove(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const-string v0, "\u5df2\u5220 "

    const-class v1, Lcn/workbuddy/r1client/AlarmCache;

    monitor-enter v1

    :try_start_5
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->loadIndex()V

    sget-object v2, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_14

    const-string p0, "\u6ca1\u6709\u8fd9\u6761\u7f13\u5b58"
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_44

    monitor-exit v1

    return-object p0

    :cond_14
    :try_start_14
    const-string v4, "file"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->dir()Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_30

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_30

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :cond_30
    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->saveIndex()V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_42
    .catchall {:try_start_14 .. :try_end_42} :catchall_44

    monitor-exit v1

    return-object p0

    :catchall_44
    move-exception p0

    monitor-exit v1

    throw p0
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_52

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0x3c

    if-ge v3, v4, :cond_52

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x2f

    if-eq v3, v5, :cond_47

    const/16 v5, 0x5c

    if-eq v3, v5, :cond_47

    const/16 v5, 0x3a

    if-eq v3, v5, :cond_47

    const/16 v5, 0x2a

    if-eq v3, v5, :cond_47

    const/16 v5, 0x3f

    if-eq v3, v5, :cond_47

    const/16 v5, 0x22

    if-eq v3, v5, :cond_47

    if-eq v3, v4, :cond_47

    const/16 v4, 0x3e

    if-eq v3, v4, :cond_47

    const/16 v4, 0x7c

    if-eq v3, v4, :cond_47

    const/16 v4, 0x20

    if-ge v3, v4, :cond_45

    goto :goto_47

    :cond_45
    const/4 v4, 0x0

    goto :goto_48

    :cond_47
    :goto_47
    const/4 v4, 0x1

    :goto_48
    if-eqz v4, :cond_4c

    const/16 v3, 0x5f

    :cond_4c
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_52
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized save(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 24

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const-string v3, "ERR \u6587\u4ef6\u592a\u5927\uff08"

    const-string v4, "ERR \u670d\u52a1\u5668\u8fd4\u56de HTTP "

    const-string v5, "ERR \u5730\u5740\u4e0d\u662f http\uff08"

    const-string v6, "ALREADY "

    const-class v7, Lcn/workbuddy/r1client/AlarmCache;

    monitor-enter v7

    if-eqz p0, :cond_1d

    :try_start_13
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_1a

    goto :goto_1d

    :cond_1a
    move-object/from16 v8, p0

    goto :goto_21

    :cond_1d
    :goto_1d
    invoke-static/range {p1 .. p2}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_21
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_2b

    const-string v0, "ERR \u6ca1\u6709\u53ef\u5b9a\u4f4d\u7684\u952e\uff08\u66f2\u540d\u548c\u6b4c\u624b\u90fd\u7a7a\uff09"
    :try_end_29
    .catchall {:try_start_13 .. :try_end_29} :catchall_23f

    monitor-exit v7

    return-object v0

    :cond_2b
    :try_start_2b
    invoke-static {v8}, Lcn/workbuddy/r1client/AlarmCache;->fileOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_37

    invoke-virtual {v6, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_23f

    monitor-exit v7

    return-object v0

    :cond_37
    if-eqz v2, :cond_23b

    :try_start_39
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_41

    goto/16 :goto_23b

    :cond_41
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v9, "http://"

    invoke-virtual {v6, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_68

    const-string v9, "https://"

    invoke-virtual {v6, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_68

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_66
    .catchall {:try_start_39 .. :try_end_66} :catchall_23f

    monitor-exit v7

    return-object v0

    :cond_68
    :try_start_68
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->dir()Ljava/io/File;

    move-result-object v5

    if-nez v5, :cond_72

    const-string v0, "ERR \u7f13\u5b58\u76ee\u5f55\u4e0d\u53ef\u5199"
    :try_end_70
    .catchall {:try_start_68 .. :try_end_70} :catchall_23f

    monitor-exit v7

    return-object v0

    :cond_72
    :try_start_72
    invoke-static/range {p3 .. p3}, Lcn/workbuddy/r1client/AlarmCache;->extOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v0, v1, v6}, Lcn/workbuddy/r1client/AlarmCache;->fileName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v10, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ".part"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v5, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_95
    .catchall {:try_start_72 .. :try_end_95} :catchall_23f

    :try_start_95
    new-instance v11, Ljava/net/URL;

    invoke-direct {v11, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v11

    check-cast v11, Ljava/net/HttpURLConnection;
    :try_end_a0
    .catchall {:try_start_95 .. :try_end_a0} :catchall_1cf

    const/16 v12, 0x1f40

    :try_start_a2
    invoke-virtual {v11, v12}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    const/16 v12, 0x4e20

    invoke-virtual {v11, v12}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v12, "User-Agent"

    const-string v13, "r1alarm/1.0"

    invoke-virtual {v11, v12, v13}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v12

    const/16 v13, 0x190

    if-lt v12, v13, :cond_ce

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_c9
    .catchall {:try_start_a2 .. :try_end_c9} :catchall_1ca

    :try_start_c9
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_cc
    .catchall {:try_start_c9 .. :try_end_cc} :catchall_23f

    monitor-exit v7

    return-object v0

    :cond_ce
    :try_start_ce
    invoke-virtual {v11}, Ljava/net/URLConnection;->getContentLength()I

    move-result v4

    int-to-long v12, v4

    const-wide/32 v14, 0x5000000

    cmp-long v4, v12, v14

    if-lez v4, :cond_f0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "B\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_eb
    .catchall {:try_start_ce .. :try_end_eb} :catchall_1ca

    :try_start_eb
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_ee
    .catchall {:try_start_eb .. :try_end_ee} :catchall_23f

    monitor-exit v7

    return-object v0

    :cond_f0
    :try_start_f0
    invoke-virtual {v11}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_f4
    .catchall {:try_start_f0 .. :try_end_f4} :catchall_1ca

    :try_start_f4
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_f9
    .catchall {:try_start_f4 .. :try_end_f9} :catchall_1c7

    const v12, 0x8000

    :try_start_fc
    new-array v12, v12, [B

    const-wide/16 v16, 0x0

    move-wide/from16 v18, v16

    :goto_102
    invoke-virtual {v3, v12}, Ljava/io/InputStream;->read([B)I

    move-result v13

    if-lez v13, :cond_117

    const/4 v5, 0x0

    invoke-virtual {v4, v12, v5, v13}, Ljava/io/OutputStream;->write([BII)V

    move-object v5, v12

    int-to-long v12, v13

    add-long v18, v18, v12

    cmp-long v12, v18, v14

    if-lez v12, :cond_115

    goto :goto_117

    :cond_115
    move-object v12, v5

    goto :goto_102

    :cond_117
    :goto_117
    move-wide/from16 v12, v18

    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V

    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_11f
    .catchall {:try_start_fc .. :try_end_11f} :catchall_1c4

    :try_start_11f
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_122
    .catchall {:try_start_11f .. :try_end_122} :catchall_1c7

    cmp-long v3, v12, v16

    if-gtz v3, :cond_130

    :try_start_126
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    const-string v0, "ERR \u4e0b\u8f7d\u5230 0 \u5b57\u8282"
    :try_end_12b
    .catchall {:try_start_126 .. :try_end_12b} :catchall_1ca

    :try_start_12b
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_12e
    .catchall {:try_start_12b .. :try_end_12e} :catchall_23f

    monitor-exit v7

    return-object v0

    :cond_130
    :try_start_130
    invoke-virtual {v10, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_149

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    invoke-virtual {v10, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_149

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    const-string v0, "ERR \u843d\u76d8\u5931\u8d25\uff08rename\uff09"
    :try_end_144
    .catchall {:try_start_130 .. :try_end_144} :catchall_1ca

    :try_start_144
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_147
    .catchall {:try_start_144 .. :try_end_147} :catchall_23f

    monitor-exit v7

    return-object v0

    :cond_149
    :try_start_149
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "title"

    if-nez v0, :cond_154

    const-string v0, ""

    :cond_154
    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "artist"

    if-nez v1, :cond_15d

    const-string v1, ""

    :cond_15d
    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "file"

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "size"

    invoke-virtual {v3, v0, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "url"

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v0, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {v0, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->saveIndex()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "alarm cache: \u5b58\u597d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "B\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OK "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "B)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1bf
    .catchall {:try_start_149 .. :try_end_1bf} :catchall_1ca

    :try_start_1bf
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1c2
    .catchall {:try_start_1bf .. :try_end_1c2} :catchall_23f

    monitor-exit v7

    return-object v0

    :catchall_1c4
    move-exception v0

    move-object v5, v11

    goto :goto_1d3

    :catchall_1c7
    move-exception v0

    move-object v5, v11

    goto :goto_1cd

    :catchall_1ca
    move-exception v0

    move-object v5, v11

    const/4 v3, 0x0

    :goto_1cd
    const/4 v4, 0x0

    goto :goto_1d3

    :catchall_1cf
    move-exception v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1d3
    :try_start_1d3
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    const-string v1, "R1AlarmCache"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "save: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "alarm cache: \u4e0b\u8f7d\u5931\u8d25 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_211
    .catchall {:try_start_1d3 .. :try_end_211} :catchall_226

    if-eqz v4, :cond_218

    :try_start_213
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_216
    .catchall {:try_start_213 .. :try_end_216} :catchall_217

    goto :goto_218

    :catchall_217
    nop

    :cond_218
    :goto_218
    if-eqz v3, :cond_21f

    :try_start_21a
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_21d
    .catchall {:try_start_21a .. :try_end_21d} :catchall_21e

    goto :goto_21f

    :catchall_21e
    nop

    :cond_21f
    :goto_21f
    if-eqz v5, :cond_224

    :try_start_221
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_224
    .catchall {:try_start_221 .. :try_end_224} :catchall_23f

    :cond_224
    monitor-exit v7

    return-object v0

    :catchall_226
    move-exception v0

    if-eqz v4, :cond_22e

    :try_start_229
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_22c
    .catchall {:try_start_229 .. :try_end_22c} :catchall_22d

    goto :goto_22e

    :catchall_22d
    nop

    :cond_22e
    :goto_22e
    if-eqz v3, :cond_235

    :try_start_230
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_233
    .catchall {:try_start_230 .. :try_end_233} :catchall_234

    goto :goto_235

    :catchall_234
    nop

    :cond_235
    :goto_235
    if-eqz v5, :cond_23a

    :try_start_237
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_23a
    throw v0

    :cond_23b
    :goto_23b
    const-string v0, "ERR \u6ca1\u6709\u53ef\u4e0b\u8f7d\u7684\u5730\u5740"
    :try_end_23d
    .catchall {:try_start_237 .. :try_end_23d} :catchall_23f

    monitor-exit v7

    return-object v0

    :catchall_23f
    move-exception v0

    monitor-exit v7

    throw v0
.end method

.method static saveAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/workbuddy/r1client/AlarmCache$1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcn/workbuddy/r1client/AlarmCache$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "r1-alarm-cache"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static saveIndex()V
    .registers 6

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->dir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    new-instance v1, Ljava/io/File;

    const-string v2, "index.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    const-string v3, "index.json.part"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_15
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "v"

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "items"

    new-instance v4, Lorg/json/JSONObject;

    sget-object v5, Lcn/workbuddy/r1client/AlarmCache;->items:Lorg/json/JSONObject;

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcn/workbuddy/r1client/AlarmCache;->writeText(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_59

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_59

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/workbuddy/r1client/AlarmCache;->writeText(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_50
    .catchall {:try_start_15 .. :try_end_50} :catchall_51

    goto :goto_59

    :catchall_51
    move-exception v0

    const-string v1, "saveIndex: "

    const-string v2, "R1AlarmCache"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_59
    :goto_59
    return-void
.end method

.method private static shortHash(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_12

    mul-int/lit8 v1, v1, 0x1f

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_12
    const p0, 0xffff

    and-int/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static writeText(Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_5
    const-string p0, "UTF-8"

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_15

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_15
    move-exception p0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    throw p0
.end method
