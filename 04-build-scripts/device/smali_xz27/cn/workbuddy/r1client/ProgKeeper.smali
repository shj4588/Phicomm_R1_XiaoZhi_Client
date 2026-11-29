.class public final Lcn/workbuddy/r1client/ProgKeeper;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "R1ProgKeeper"

.field private static volatile started:Z = false


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    invoke-static {}, Lcn/workbuddy/r1client/ProgKeeper;->tick()V

    return-void
.end method

.method private static fillOne(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    const-string v0, "R1ProgKeeper"

    const/4 v1, 0x1

    :goto_3
    const/16 v2, 0x28

    if-gt v1, v2, :cond_52

    const/16 v2, 0xc8

    :try_start_9
    invoke-static {p0, p1, v1, v2, p2}, Lcn/workbuddy/r1client/ProgPlay;->fetchAndMerge(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_10

    return-void

    :cond_10
    invoke-static {p1}, Lcn/workbuddy/r1client/Prog;->epsMeta(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_35

    const-string v3, "state"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_35

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "filled all pages: aid="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_34
    .catchall {:try_start_9 .. :try_end_34} :catchall_38

    return-void

    :cond_35
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :catchall_38
    move-exception p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "fill "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_52
    return-void
.end method

.method public static start()V
    .registers 4

    sget-boolean v0, Lcn/workbuddy/r1client/ProgKeeper;->started:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lcn/workbuddy/r1client/ProgKeeper;->started:Z

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/workbuddy/r1client/ProgKeeper$1;

    invoke-direct {v2}, Lcn/workbuddy/r1client/ProgKeeper$1;-><init>()V

    const-string v3, "prog-keeper"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    const-string v0, "R1ProgKeeper"

    const-string v1, "started"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static tick()V
    .registers 10

    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v1, :cond_57

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_13

    goto :goto_54

    :cond_13
    const-string v5, "albumId"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_54

    const-string v7, "null"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2e

    goto :goto_54

    :cond_2e
    const-string v7, "book"

    invoke-virtual {v4, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "source"

    invoke-virtual {v4, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "epsState"

    invoke-virtual {v4, v8, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    const-string v9, "count"

    invoke-virtual {v4, v9, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-nez v8, :cond_4e

    if-lez v4, :cond_4e

    invoke-static {v5, v4, v6}, Lcn/workbuddy/r1client/Prog;->setEpsSkeleton(Ljava/lang/String;ILjava/lang/String;)Z

    const/4 v8, 0x1

    :cond_4e
    const/4 v4, 0x2

    if-ge v8, v4, :cond_54

    invoke-static {v7, v5, v6}, Lcn/workbuddy/r1client/ProgKeeper;->fillOne(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_54
    :goto_54
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_57
    return-void
.end method
