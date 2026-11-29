.class public final Lcn/workbuddy/r1client/Prog;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final FILE:Ljava/lang/String; = "r1_prog.json"

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX:I = 0x1388

.field private static final TAG:Ljava/lang/String; = "R1Prog"

.field private static app:Landroid/content/Context;

.field private static cache:Lorg/json/JSONArray;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 13

    const/4 v0, 0x0

    if-eqz p0, :cond_d3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_f

    goto/16 :goto_d3

    :cond_f
    if-eqz p2, :cond_d3

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1d

    goto/16 :goto_d3

    :cond_1d
    sget-object v1, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_20
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/16 v4, 0x1388

    if-lt v3, v4, :cond_2e

    monitor-exit v1

    return v0

    :cond_2e
    const/4 v3, 0x0

    :goto_2f
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_4f

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_4c

    const-string v6, "albumId"

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4c

    monitor-exit v1
    :try_end_4b
    .catchall {:try_start_20 .. :try_end_4b} :catchall_d0

    return v5

    :cond_4c
    add-int/lit8 v3, v3, 0x1

    goto :goto_2f

    :cond_4f
    :try_start_4f
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "book"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "narrator"

    if-nez p1, :cond_64

    const-string p1, ""

    goto :goto_68

    :cond_64
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_68
    invoke-virtual {v3, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "albumId"

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "source"

    if-nez p3, :cond_7b

    const-string p1, ""

    goto :goto_7f

    :cond_7b
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_7f
    invoke-virtual {v3, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "count"

    invoke-virtual {v3, p0, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "lastEp"

    invoke-virtual {v3, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "lastEpTitle"

    const-string p1, ""

    invoke-virtual {v3, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "lastPos"

    invoke-virtual {v3, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v3, p0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    const-string p1, "eps"

    invoke-virtual {v3, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "epsTotal"

    invoke-virtual {v3, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "epsState"

    invoke-virtual {v3, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "epsSrc"

    const-string p1, ""

    invoke-virtual {v3, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "epsTs"

    invoke-virtual {v3, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_c4
    .catchall {:try_start_4f .. :try_end_c4} :catchall_ce

    :try_start_c4
    invoke-static {v2}, Lcn/workbuddy/r1client/Prog;->write(Lorg/json/JSONArray;)V

    monitor-exit v1
    :try_end_c8
    .catchall {:try_start_c4 .. :try_end_c8} :catchall_d0

    if-lez p4, :cond_cd

    invoke-static {p2, p4, p3}, Lcn/workbuddy/r1client/Prog;->setEpsSkeleton(Ljava/lang/String;ILjava/lang/String;)Z

    :cond_cd
    return v5

    :catchall_ce
    :try_start_ce
    monitor-exit v1

    return v0

    :catchall_d0
    move-exception p0

    monitor-exit v1
    :try_end_d2
    .catchall {:try_start_ce .. :try_end_d2} :catchall_d0

    throw p0

    :cond_d3
    :goto_d3
    return v0
.end method

.method public static del(Ljava/lang/String;)Z
    .registers 11

    const/4 v0, 0x0

    if-eqz p0, :cond_4d

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e

    goto :goto_4d

    :cond_e
    sget-object v1, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_11
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v2

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1c
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x1

    if-ge v4, v6, :cond_3f

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_39

    const-string v8, "albumId"

    const-string v9, ""

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_39

    const/4 v5, 0x1

    goto :goto_3c

    :cond_39
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :goto_3c
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    :cond_3f
    if-nez v5, :cond_43

    monitor-exit v1

    return v0

    :cond_43
    sput-object v3, Lcn/workbuddy/r1client/Prog;->cache:Lorg/json/JSONArray;

    invoke-static {v3}, Lcn/workbuddy/r1client/Prog;->write(Lorg/json/JSONArray;)V

    monitor-exit v1

    return v7

    :catchall_4a
    move-exception p0

    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_11 .. :try_end_4c} :catchall_4a

    throw p0

    :cond_4d
    :goto_4d
    return v0
.end method

.method public static epsMeta(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 9

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p0, :cond_6e

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_12

    goto :goto_6e

    :cond_12
    sget-object v1, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_15
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1b
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_69

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_66

    const-string v6, "albumId"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_33
    .catchall {:try_start_15 .. :try_end_33} :catchall_6b

    if-eqz v6, :cond_66

    :try_start_35
    const-string p0, "total"

    const-string v2, "epsTotal"

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "state"

    const-string v2, "epsState"

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "ts"

    const-string v2, "epsTs"

    const-wide/16 v3, 0x0

    invoke-virtual {v5, v2, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-virtual {v0, p0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p0, "src"

    const-string v2, "epsSrc"

    const-string v3, ""

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_65
    .catchall {:try_start_35 .. :try_end_65} :catchall_69

    goto :goto_69

    :cond_66
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :catchall_69
    :cond_69
    :goto_69
    :try_start_69
    monitor-exit v1

    return-object v0

    :catchall_6b
    move-exception p0

    monitor-exit v1
    :try_end_6d
    .catchall {:try_start_69 .. :try_end_6d} :catchall_6b

    throw p0

    :cond_6e
    :goto_6e
    return-object v0
.end method

.method private static file()Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcn/workbuddy/r1client/Prog;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "r1_prog.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static findByAlbum(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_3a

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e

    goto :goto_3a

    :cond_e
    sget-object v1, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_11
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    :goto_16
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_35

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_32

    const-string v5, "albumId"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_32

    monitor-exit v1

    return-object v4

    :cond_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_35
    monitor-exit v1

    return-object v0

    :catchall_37
    move-exception p0

    monitor-exit v1
    :try_end_39
    .catchall {:try_start_11 .. :try_end_39} :catchall_37

    throw p0

    :cond_3a
    :goto_3a
    return-object v0
.end method

.method public static findByName(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_68

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e

    goto :goto_68

    :cond_e
    invoke-static {p0}, Lcn/workbuddy/r1client/Prog;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_15
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    :goto_1a
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_63

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_27

    goto :goto_5e

    :cond_27
    const-string v5, "book"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcn/workbuddy/r1client/Prog;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_61

    const-string v5, "book"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcn/workbuddy/r1client/Prog;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-gez v5, :cond_61

    const-string v5, "book"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcn/workbuddy/r1client/Prog;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_5e

    goto :goto_61

    :cond_5e
    :goto_5e
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_61
    :goto_61
    monitor-exit v1

    return-object v4

    :cond_63
    monitor-exit v1

    return-object v0

    :catchall_65
    move-exception p0

    monitor-exit v1
    :try_end_67
    .catchall {:try_start_15 .. :try_end_67} :catchall_65

    throw p0

    :cond_68
    :goto_68
    return-object v0
.end method

.method public static getEps(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_40

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e

    goto :goto_40

    :cond_e
    sget-object v1, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_11
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    :goto_16
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_3b

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_38

    const-string v5, "albumId"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_38

    const-string p0, "eps"

    invoke-virtual {v4, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    monitor-exit v1

    return-object p0

    :cond_38
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_3b
    monitor-exit v1

    return-object v0

    :catchall_3d
    move-exception p0

    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_11 .. :try_end_3f} :catchall_3d

    throw p0

    :cond_40
    :goto_40
    return-object v0
.end method

.method public static has(Ljava/lang/String;)Z
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_3b

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e

    goto :goto_3b

    :cond_e
    sget-object v1, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_11
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    :goto_16
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_36

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_33

    const-string v5, "albumId"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_33

    monitor-exit v1

    const/4 p0, 0x1

    return p0

    :cond_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_36
    monitor-exit v1

    return v0

    :catchall_38
    move-exception p0

    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_11 .. :try_end_3a} :catchall_38

    throw p0

    :cond_3b
    :goto_3b
    return v0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcn/workbuddy/r1client/Prog;->app:Landroid/content/Context;

    return-void
.end method

.method public static isDirtyEpTitle(Ljava/lang/String;)Z
    .registers 3

    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_11

    return v1

    :cond_11
    const-string v0, "\u7f3a\u96c6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_29

    const-string v0, "\u4e0a\u6e38\u6ca1\u6709\u7b2c"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_22

    goto :goto_29

    :cond_22
    const-string v0, "\u7b2c\\s*\\d+\\s*\u96c6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_29
    :goto_29
    return v1
.end method

.method public static list()Lorg/json/JSONArray;
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcn/workbuddy/r1client/Prog;->cache:Lorg/json/JSONArray;

    if-nez v1, :cond_d

    invoke-static {}, Lcn/workbuddy/r1client/Prog;->read()Lorg/json/JSONArray;

    move-result-object v1

    sput-object v1, Lcn/workbuddy/r1client/Prog;->cache:Lorg/json/JSONArray;

    :cond_d
    sget-object v1, Lcn/workbuddy/r1client/Prog;->cache:Lorg/json/JSONArray;

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public static mergeEpsPage(Ljava/lang/String;Lorg/json/JSONArray;)Z
    .registers 15

    const/4 v0, 0x0

    if-eqz p0, :cond_16b

    if-eqz p1, :cond_16b

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_d

    goto/16 :goto_16b

    :cond_d
    sget-object v1, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_10
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    :goto_15
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_166

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_162

    const-string v5, "albumId"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2d
    .catchall {:try_start_10 .. :try_end_2d} :catchall_168

    if-nez v5, :cond_31

    goto/16 :goto_162

    :cond_31
    :try_start_31
    const-string p0, "eps"

    invoke-virtual {v4, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-nez p0, :cond_43

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    const-string v3, "eps"

    invoke-virtual {v4, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_43
    const/4 v3, 0x0

    :goto_44
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x1

    if-ge v3, v5, :cond_127

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_53

    goto/16 :goto_123

    :cond_53
    const-string v7, "ep"

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    if-gtz v7, :cond_5d

    goto/16 :goto_123

    :cond_5d
    const/4 v8, 0x0

    :goto_5e
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_77

    invoke-virtual {p0, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_6b

    goto :goto_74

    :cond_6b
    const-string v10, "ep"

    invoke-virtual {v9, v10, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    if-ne v10, v7, :cond_74

    goto :goto_78

    :cond_74
    :goto_74
    add-int/lit8 v8, v8, 0x1

    goto :goto_5e

    :cond_77
    const/4 v9, 0x0

    :goto_78
    if-nez v9, :cond_87

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "ep"

    invoke-virtual {v9, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {p0, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_87
    const-string v8, "rid"

    const-string v10, ""

    invoke-virtual {v5, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v10, "title"

    const-string v11, ""

    invoke-virtual {v5, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "srvMiss"

    invoke-virtual {v5, v11, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_e2

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_e2

    const-string v11, "title"

    const-string v12, ""

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcn/workbuddy/r1client/Prog;->isDirtyEpTitle(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_e2

    const-string v5, "rid"

    const-string v6, ""

    invoke-virtual {v9, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "title"

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_c3

    goto :goto_d9

    :cond_c3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u7b2c"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "\u96c6"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    :goto_d9
    invoke-virtual {v9, v5, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "filled"

    invoke-virtual {v9, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    goto :goto_123

    :cond_e2
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_ed

    const-string v7, "rid"

    invoke-virtual {v9, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_ed
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_f8

    const-string v7, "title"

    invoke-virtual {v9, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_f8
    const-string v7, "artist"

    const-string v8, ""

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_10b

    const-string v8, "artist"

    invoke-virtual {v9, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_10b
    const-string v7, "source"

    const-string v8, ""

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_11e

    const-string v7, "source"

    invoke-virtual {v9, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_11e
    const-string v5, "filled"

    invoke-virtual {v9, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :goto_123
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_44

    :cond_127
    const-string p1, "epsTotal"

    invoke-virtual {v4, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_12f
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v3, v7, :cond_148

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_145

    const-string v8, "filled"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_145

    add-int/lit8 v5, v5, 0x1

    :cond_145
    add-int/lit8 v3, v3, 0x1

    goto :goto_12f

    :cond_148
    if-lez p1, :cond_152

    if-lt v5, p1, :cond_152

    const-string p0, "epsState"

    const/4 p1, 0x2

    invoke-virtual {v4, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_152
    const-string p0, "epsTs"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v4, p0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-static {v2}, Lcn/workbuddy/r1client/Prog;->write(Lorg/json/JSONArray;)V
    :try_end_15e
    .catchall {:try_start_31 .. :try_end_15e} :catchall_160

    :try_start_15e
    monitor-exit v1

    return v6

    :catchall_160
    monitor-exit v1

    return v0

    :cond_162
    :goto_162
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_15

    :cond_166
    monitor-exit v1

    return v0

    :catchall_168
    move-exception p0

    monitor-exit v1
    :try_end_16a
    .catchall {:try_start_15e .. :try_end_16a} :catchall_168

    throw p0

    :cond_16b
    :goto_16b
    return v0
.end method

.method private static norm(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    const-string v1, "[\\s\u3000\u300a\u300b\u3008\u3009()\uff08\uff09\\[\\]\u3010\u3011\u201c\u201d\"\'\u2018\u2019\uff0c\u3002\u3001\uff1a:\uff01!\uff1f?~\uff5e|/\\\\.#\\-_]"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static read()Lorg/json/JSONArray;
    .registers 8

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :try_start_5
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->file()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_10

    return-object v0

    :cond_10
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_4b

    const/16 v3, 0x2000

    :try_start_1c
    new-array v3, v3, [B

    :goto_1e
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_30

    new-instance v5, Ljava/lang/String;

    const-string v6, "UTF-8"

    const/4 v7, 0x0

    invoke-direct {v5, v3, v7, v4, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2f
    .catchall {:try_start_1c .. :try_end_2f} :catchall_46

    goto :goto_1e

    :cond_30
    :try_start_30
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    new-instance v2, Lorg/json/JSONObject;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "list"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_53

    move-object v0, v1

    goto :goto_53

    :catchall_46
    move-exception v1

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    throw v1
    :try_end_4b
    .catchall {:try_start_30 .. :try_end_4b} :catchall_4b

    :catchall_4b
    move-exception v1

    const-string v2, "read: "

    const-string v3, "R1Prog"

    .line 0
    invoke-static {v2, v1, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_53
    :goto_53
    return-object v0
.end method

.method public static setEpsSkeleton(Ljava/lang/String;ILjava/lang/String;)Z
    .registers 14

    const/4 v0, 0x0

    if-eqz p0, :cond_ef

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_ef

    if-gtz p1, :cond_11

    goto/16 :goto_ef

    :cond_11
    sget-object v1, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_14
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    :goto_19
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_ea

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_e6

    const-string v5, "albumId"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_31
    .catchall {:try_start_14 .. :try_end_31} :catchall_ec

    if-nez v5, :cond_35

    goto/16 :goto_e6

    :cond_35
    :try_start_35
    const-string p0, "epsTotal"

    invoke-virtual {v4, p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    const-string v3, "eps"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-nez v3, :cond_4d

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    const-string v5, "eps"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4d
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_4f
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v5, v7, :cond_68

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_5c

    goto :goto_65

    :cond_5c
    const-string v8, "ep"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    if-le v7, v6, :cond_65

    move v6, v7

    :cond_65
    :goto_65
    add-int/lit8 v5, v5, 0x1

    goto :goto_4f

    :cond_68
    if-le p1, p0, :cond_6b

    goto :goto_6c

    :cond_6b
    move p1, p0

    :goto_6c
    const/4 v5, 0x1

    add-int/2addr v6, v5

    :goto_6e
    if-gt v6, p1, :cond_bc

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "ep"

    invoke-virtual {v7, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v8, "title"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u7b2c"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "\u96c6"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "artist"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "source"

    if-nez p2, :cond_a3

    const-string v9, ""

    goto :goto_a7

    :cond_a3
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    :goto_a7
    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "rid"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "filled"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v6, v6, 0x1

    goto :goto_6e

    :cond_bc
    const-string v3, "epsTotal"

    invoke-virtual {v4, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "epsSrc"

    if-nez p2, :cond_c8

    const-string p2, ""

    goto :goto_cc

    :cond_c8
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_cc
    invoke-virtual {v4, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-nez p0, :cond_d6

    const-string p0, "epsState"

    invoke-virtual {v4, p0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_d6
    const-string p0, "epsTs"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-virtual {v4, p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-static {v2}, Lcn/workbuddy/r1client/Prog;->write(Lorg/json/JSONArray;)V
    :try_end_e2
    .catchall {:try_start_35 .. :try_end_e2} :catchall_e4

    :try_start_e2
    monitor-exit v1

    return v5

    :catchall_e4
    monitor-exit v1

    return v0

    :cond_e6
    :goto_e6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_19

    :cond_ea
    monitor-exit v1

    return v0

    :catchall_ec
    move-exception p0

    monitor-exit v1
    :try_end_ee
    .catchall {:try_start_e2 .. :try_end_ee} :catchall_ec

    throw p0

    :cond_ef
    :goto_ef
    return v0
.end method

.method public static setLastEp(Ljava/lang/String;ILjava/lang/String;)Z
    .registers 10

    const/4 v0, 0x0

    if-eqz p0, :cond_5b

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_5b

    if-gtz p1, :cond_10

    goto :goto_5b

    :cond_10
    sget-object v1, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_13
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    :goto_18
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_56

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_53

    const-string v5, "albumId"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_30
    .catchall {:try_start_13 .. :try_end_30} :catchall_58

    if-eqz v5, :cond_53

    :try_start_32
    const-string p0, "lastEp"

    invoke-virtual {v4, p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    const-string v3, "lastEp"

    invoke-virtual {v4, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    if-eqz p2, :cond_44

    const-string v3, "lastEpTitle"

    invoke-virtual {v4, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_44
    if-eq p0, p1, :cond_4b

    const-string p0, "lastPos"

    invoke-virtual {v4, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_4b
    .catchall {:try_start_32 .. :try_end_4b} :catchall_51

    :cond_4b
    :try_start_4b
    invoke-static {v2}, Lcn/workbuddy/r1client/Prog;->write(Lorg/json/JSONArray;)V

    monitor-exit v1

    const/4 p0, 0x1

    return p0

    :catchall_51
    monitor-exit v1

    return v0

    :cond_53
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :cond_56
    monitor-exit v1

    return v0

    :catchall_58
    move-exception p0

    monitor-exit v1
    :try_end_5a
    .catchall {:try_start_4b .. :try_end_5a} :catchall_58

    throw p0

    :cond_5b
    :goto_5b
    return v0
.end method

.method public static setProgress(Ljava/lang/String;II)Z
    .registers 10

    const/4 v0, 0x0

    if-eqz p0, :cond_50

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_50

    if-gtz p1, :cond_10

    goto :goto_50

    :cond_10
    sget-object v1, Lcn/workbuddy/r1client/Prog;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_13
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    :goto_18
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_4b

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_48

    const-string v5, "albumId"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_30
    .catchall {:try_start_13 .. :try_end_30} :catchall_4d

    if-eqz v5, :cond_48

    :try_start_32
    const-string p0, "lastEp"

    invoke-virtual {v4, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "lastPos"

    if-lez p2, :cond_3c

    goto :goto_3d

    :cond_3c
    const/4 p2, 0x0

    :goto_3d
    invoke-virtual {v4, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_40
    .catchall {:try_start_32 .. :try_end_40} :catchall_46

    :try_start_40
    invoke-static {v2}, Lcn/workbuddy/r1client/Prog;->write(Lorg/json/JSONArray;)V

    monitor-exit v1

    const/4 p0, 0x1

    return p0

    :catchall_46
    monitor-exit v1

    return v0

    :cond_48
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :cond_4b
    monitor-exit v1

    return v0

    :catchall_4d
    move-exception p0

    monitor-exit v1
    :try_end_4f
    .catchall {:try_start_40 .. :try_end_4f} :catchall_4d

    throw p0

    :cond_50
    :goto_50
    return v0
.end method

.method public static shortBook(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "^(.{1,24}?)\\s*[\u4e28|\u00b7\u30fb\uff0f/].+$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_2a

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_2a

    return-object v0

    :cond_2a
    return-object p0
.end method

.method private static write(Lorg/json/JSONArray;)V
    .registers 5

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "v"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "list"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcn/workbuddy/r1client/Prog;->file()Ljava/io/File;

    move-result-object p0

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/Prog;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "r1_prog.json.tmp"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_3f

    :try_start_26
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "UTF-8"

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_33
    .catchall {:try_start_26 .. :try_end_33} :catchall_3a

    :try_start_33
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    goto :goto_47

    :catchall_3a
    move-exception p0

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    throw p0
    :try_end_3f
    .catchall {:try_start_33 .. :try_end_3f} :catchall_3f

    :catchall_3f
    move-exception p0

    const-string v0, "write: "

    const-string v1, "R1Prog"

    .line 0
    invoke-static {v0, p0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_47
    return-void
.end method
