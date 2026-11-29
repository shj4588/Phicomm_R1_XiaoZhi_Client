.class public final Lcn/workbuddy/r1client/ProgPlay;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final BINDER_BUDGET:I = 0xaae60

.field static final MAX_PAGES:I = 0x28

.field static final PAGE_SIZE:I = 0xc8

.field private static final TAG:Ljava/lang/String; = "R1ProgPlay"

.field private static sLastProg:Lorg/json/JSONObject;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static decoTitle(Lorg/json/JSONObject;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "title"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_25

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u7b2c"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\u96c6"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_25
    const/16 p1, 0x300a

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-gez p1, :cond_5f

    if-eqz p2, :cond_5f

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_5f

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " - \u300a"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_50

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_50

    const-string p0, "\u00b7"

    invoke-virtual {p3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_50
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u300b"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_5f
    return-object p0
.end method

.method static fetchAndMerge(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)Z
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcn/workbuddy/r1client/ProgPlay;->fetchAndMerge(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method static fetchAndMerge(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;I)Z
    .registers 24

    move-object/from16 v0, p1

    const-string v1, "source"

    const-string v2, "artist"

    const-string v3, "title"

    const-string v4, "rid"

    const-string v5, "ep"

    const-class v6, Ljava/lang/String;

    const/4 v7, 0x0

    :try_start_f
    const-class v8, Lcn/workbuddy/r1client/PlayerBridge;

    const-string v9, "abEpisodes"

    const/4 v10, 0x5

    new-array v11, v10, [Ljava/lang/Class;

    aput-object v6, v11, v7

    const/4 v12, 0x1

    aput-object v6, v11, v12

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v13, 0x2

    aput-object v6, v11, v13

    const/4 v14, 0x3

    aput-object v6, v11, v14

    const/4 v15, 0x4

    aput-object v6, v11, v15

    invoke-virtual {v8, v9, v11}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-array v8, v10, [Ljava/lang/Object;

    aput-object p0, v8, v7

    aput-object v0, v8, v12

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v13

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v14

    if-lez p5, :cond_44

    move/from16 v9, p5

    goto :goto_45

    :cond_44
    const/4 v9, 0x0

    :goto_45
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v15

    const/4 v9, 0x0

    invoke-virtual {v6, v9, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    instance-of v8, v6, Lorg/json/JSONObject;

    if-nez v8, :cond_55

    return v7

    :cond_55
    check-cast v6, Lorg/json/JSONObject;

    const-string v8, "list"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    if-nez v8, :cond_65

    const-string v8, "episodes"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    :cond_65
    if-nez v8, :cond_6d

    const-string v8, "items"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    :cond_6d
    if-nez v8, :cond_75

    const-string v8, "data"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    :cond_75
    if-eqz v8, :cond_14d

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-nez v9, :cond_7f

    goto/16 :goto_14d

    :cond_7f
    const-string v9, "total"

    const-string v10, "count"

    invoke-virtual {v6, v10, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    invoke-virtual {v6, v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6
    :try_end_8b
    .catchall {:try_start_f .. :try_end_8b} :catchall_14e

    const-string v9, ""

    if-lez v6, :cond_98

    if-nez p4, :cond_93

    move-object v10, v9

    goto :goto_95

    :cond_93
    move-object/from16 v10, p4

    :goto_95
    :try_start_95
    invoke-static {v0, v6, v10}, Lcn/workbuddy/r1client/Prog;->setEpsSkeleton(Ljava/lang/String;ILjava/lang/String;)Z

    :cond_98
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    const/4 v10, 0x0

    :goto_9e
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v10, v11, :cond_141

    invoke-virtual {v8, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    if-nez v11, :cond_ac

    goto/16 :goto_13c

    :cond_ac
    const-string v12, "index"

    invoke-virtual {v11, v12, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    invoke-virtual {v11, v5, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    if-gtz v12, :cond_ba

    goto/16 :goto_13c

    :cond_ba
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    new-array v14, v15, [Ljava/lang/String;

    aput-object v4, v14, v7

    const-string v16, "id"

    const/16 v17, 0x1

    aput-object v16, v14, v17

    const-string v16, "audioId"

    const/16 v17, 0x2

    aput-object v16, v14, v17

    const-string v16, "trackId"

    const/16 v17, 0x3

    aput-object v16, v14, v17

    invoke-static {v11, v14}, Lcn/workbuddy/r1client/ProgPlay;->firstNonEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v5, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v13, v4, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-lez p5, :cond_ed

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_ed

    const-string v12, "srvMiss"

    const/4 v14, 0x1

    invoke-virtual {v13, v12, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_ed
    const/4 v12, 0x3

    new-array v12, v12, [Ljava/lang/String;

    aput-object v3, v12, v7

    const-string v14, "name"

    const/16 v16, 0x1

    aput-object v14, v12, v16

    const-string v14, "epTitle"

    const/16 v16, 0x2

    aput-object v14, v12, v16

    invoke-static {v11, v12}, Lcn/workbuddy/r1client/ProgPlay;->firstNonEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v13, v3, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v12, 0x3

    new-array v12, v12, [Ljava/lang/String;

    aput-object v2, v12, v7

    const-string v14, "narrator"

    const/16 v16, 0x1

    aput-object v14, v12, v16

    const-string v14, "author"

    const/4 v15, 0x2

    aput-object v14, v12, v15

    invoke-static {v11, v12}, Lcn/workbuddy/r1client/ProgPlay;->firstNonEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v13, v2, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-array v12, v15, [Ljava/lang/String;

    aput-object v1, v12, v7

    const-string v14, "src"

    const/4 v15, 0x1

    aput-object v14, v12, v15

    invoke-static {v11, v12}, Lcn/workbuddy/r1client/ProgPlay;->firstNonEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_130

    goto :goto_136

    :cond_130
    if-nez p4, :cond_134

    move-object v11, v9

    goto :goto_136

    :cond_134
    move-object/from16 v11, p4

    :goto_136
    invoke-virtual {v13, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v6, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :goto_13c
    add-int/lit8 v10, v10, 0x1

    const/4 v15, 0x4

    goto/16 :goto_9e

    :cond_141
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_148

    return v7

    :cond_148
    invoke-static {v0, v6}, Lcn/workbuddy/r1client/Prog;->mergeEpsPage(Ljava/lang/String;Lorg/json/JSONArray;)Z
    :try_end_14b
    .catchall {:try_start_95 .. :try_end_14b} :catchall_14e

    const/4 v0, 0x1

    return v0

    :cond_14d
    :goto_14d
    return v7

    :catchall_14e
    move-exception v0

    const-string v1, "fetchAndMerge: "

    const-string v2, "R1ProgPlay"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    return v7
.end method

.method private static fillPage(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
    .registers 11

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    add-int/lit8 v0, p2, -0x1

    div-int/lit16 v0, v0, 0xc8

    add-int/lit8 v0, v0, 0x1

    const-string v1, ""

    if-nez p3, :cond_13

    move-object v5, v1

    goto :goto_1e

    :cond_13
    const-string v2, "source"

    invoke-virtual {p3, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    move-object v5, p3

    :goto_1e
    const/16 v4, 0xc8

    move-object v1, p0

    move-object v2, p1

    move v3, v0

    move v6, p2

    invoke-static/range {v1 .. v6}, Lcn/workbuddy/r1client/ProgPlay;->fetchAndMerge(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;I)Z

    move-result p0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "fillPage aid="

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ep="

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " page="

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " rescueEp="

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " got="

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "R1ProgPlay"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static findEp(Ljava/lang/String;I)Lorg/json/JSONObject;
    .registers 2

    invoke-static {p0}, Lcn/workbuddy/r1client/Prog;->getEps(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0, p1}, Lcn/workbuddy/r1client/ProgPlay;->locateEp(Lorg/json/JSONArray;I)I

    move-result p1

    if-gez p1, :cond_c

    const/4 p0, 0x0

    goto :goto_10

    :cond_c
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    :goto_10
    return-object p0
.end method

.method private static varargs firstNonEmpty(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    :goto_1
    array-length v1, p1

    const-string v2, ""

    if-ge v0, v1, :cond_22

    aget-object v1, p1, v0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1f

    const-string v2, "null"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1f

    return-object v1

    :cond_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_22
    return-object v2
.end method

.method private static isDirtyPlace(Lorg/json/JSONObject;)Z
    .registers 5

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "rid"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_17

    return v0

    :cond_17
    const-string v1, "missing"

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_21

    return v0

    :cond_21
    const-string v0, "title"

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/Prog;->isDirtyEpTitle(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static lastProg()Lorg/json/JSONObject;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/ProgPlay;->sLastProg:Lorg/json/JSONObject;

    return-object v0
.end method

.method private static locateEp(Lorg/json/JSONArray;I)I
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    if-eqz p0, :cond_1c

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1c

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_19

    const-string v3, "ep"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, p1, :cond_19

    return v1

    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1c
    const/4 p0, -0x1

    return p0
.end method

.method private static msgPush(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 9

    const/4 v0, 0x0

    :try_start_1
    const-class v1, Lcn/workbuddy/r1client/PlayerBridge;

    const-string v2, "msg"

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-class v5, Ljava/lang/String;

    const/4 v7, 0x1

    aput-object v5, v4, v7

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-array v2, v3, [Ljava/lang/Object;

    const/16 v3, 0xf

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    aput-object p0, v2, v7

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_30

    check-cast p0, Ljava/lang/Boolean;

    goto :goto_32

    :cond_30
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    :try_end_32
    .catchall {:try_start_1 .. :try_end_32} :catchall_33

    :goto_32
    return-object p0

    :catchall_33
    move-exception p0

    const-string v1, "msgPush: "

    const-string v2, "R1ProgPlay"

    .line 0
    invoke-static {v1, p0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    return-object v0
.end method

.method private static onlineUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 15

    const-string v0, ""

    const-class v1, Ljava/lang/String;

    :try_start_4
    const-class v2, Lcn/workbuddy/r1client/PlayerBridge;

    const-string v3, "onlineUrl"

    const/4 v4, 0x5

    new-array v5, v4, [Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    const/4 v7, 0x1

    aput-object v1, v5, v7

    const/4 v8, 0x2

    aput-object v1, v5, v8

    const/4 v9, 0x3

    aput-object v1, v5, v9

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x4

    aput-object v1, v5, v10

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-array v2, v4, [Ljava/lang/Object;

    aput-object p0, v2, v6

    aput-object p1, v2, v7

    aput-object p2, v2, v8

    aput-object p3, v2, v9

    const/16 p0, 0x2ee0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v2, v10

    const/4 p0, 0x0

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_41

    check-cast p0, Ljava/lang/String;
    :try_end_40
    .catchall {:try_start_4 .. :try_end_40} :catchall_42

    move-object v0, p0

    :cond_41
    return-object v0

    :catchall_42
    move-exception p0

    const-string p1, "onlineUrl: "

    const-string p2, "R1ProgPlay"

    .line 0
    invoke-static {p1, p0, p2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    return-object v0
.end method

.method public static play(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 23

    move-object/from16 v0, p0

    const-class v1, Ljava/lang/String;

    const-string v2, "source"

    const-string v3, "play ep="

    const-string v4, "\u7b2c"

    const-string v5, "abQueueProgLazy: "

    const-string v6, "R1ProgPlay"

    const-string v7, "albumId"

    const-string v8, ""

    if-nez v0, :cond_16

    move-object v9, v8

    goto :goto_1e

    :cond_16
    :try_start_16
    invoke-virtual {v0, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9
    :try_end_1e
    .catchall {:try_start_16 .. :try_end_1e} :catchall_1cf

    :goto_1e
    const-string v10, "book"

    if-nez v0, :cond_24

    move-object v11, v8

    goto :goto_2c

    :cond_24
    :try_start_24
    invoke-virtual {v0, v10, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_1cf

    :goto_2c
    const-string v12, "narrator"

    if-nez v0, :cond_32

    move-object v13, v8

    goto :goto_3a

    :cond_32
    :try_start_32
    invoke-virtual {v0, v12, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    :goto_3a
    const/4 v14, 0x0

    if-nez v0, :cond_3f

    const/4 v0, 0x0

    goto :goto_45

    :cond_3f
    const-string v15, "ep"

    invoke-virtual {v0, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :goto_45
    if-gtz v0, :cond_49

    const/4 v0, 0x0

    return-object v0

    :cond_49
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_63

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_63

    invoke-static {v11}, Lcn/workbuddy/r1client/Prog;->findByName(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    if-eqz v14, :cond_63

    invoke-virtual {v14, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    :cond_63
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_6b

    const/4 v0, 0x0

    return-object v0

    :cond_6b
    invoke-static {v9}, Lcn/workbuddy/r1client/ProgPlay;->progEntry(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    if-eqz v14, :cond_8d

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v15

    if-nez v15, :cond_7f

    invoke-virtual {v14, v10, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    :cond_7f
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    if-nez v15, :cond_8d

    invoke-virtual {v14, v12, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13
    :try_end_8d
    .catchall {:try_start_32 .. :try_end_8d} :catchall_1cf

    :cond_8d
    :try_start_8d
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v15, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v15, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v15, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-nez v14, :cond_9f

    move-object v10, v8

    goto :goto_a3

    :cond_9f
    invoke-virtual {v14, v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :goto_a3
    invoke-virtual {v15, v2, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_a6
    .catchall {:try_start_8d .. :try_end_a6} :catchall_b5

    const-string v10, "count"

    const/4 v12, 0x0

    if-nez v14, :cond_ac

    goto :goto_b0

    :cond_ac
    :try_start_ac
    invoke-virtual {v14, v10, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    :goto_b0
    invoke-virtual {v15, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    sput-object v15, Lcn/workbuddy/r1client/ProgPlay;->sLastProg:Lorg/json/JSONObject;
    :try_end_b5
    .catchall {:try_start_ac .. :try_end_b5} :catchall_b5

    :catchall_b5
    :try_start_b5
    invoke-static {v9}, Lcn/workbuddy/r1client/Prog;->getEps(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    invoke-static {v10, v0}, Lcn/workbuddy/r1client/ProgPlay;->locateEp(Lorg/json/JSONArray;I)I

    move-result v12

    if-gez v12, :cond_c1

    const/4 v0, 0x0

    return-object v0

    :cond_c1
    invoke-virtual {v10, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12
    :try_end_c5
    .catchall {:try_start_b5 .. :try_end_c5} :catchall_1cf

    const-string v13, "rid"

    if-nez v12, :cond_ca

    goto :goto_d1

    :cond_ca
    :try_start_ca
    invoke-virtual {v12, v13, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_d1
    invoke-static {v12}, Lcn/workbuddy/r1client/ProgPlay;->isDirtyPlace(Lorg/json/JSONObject;)Z

    move-result v15

    if-eqz v15, :cond_fe

    invoke-static {v11, v9, v0, v14}, Lcn/workbuddy/r1client/ProgPlay;->fillPage(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-static {v9}, Lcn/workbuddy/r1client/Prog;->getEps(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    invoke-static {v10, v0}, Lcn/workbuddy/r1client/ProgPlay;->locateEp(Lorg/json/JSONArray;I)I

    move-result v12

    if-gez v12, :cond_e6

    const/4 v0, 0x0

    return-object v0

    :cond_e6
    invoke-virtual {v10, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    if-nez v12, :cond_ee

    move-object v13, v8

    goto :goto_f6

    :cond_ee
    invoke-virtual {v12, v13, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    :goto_f6
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13
    :try_end_fa
    .catchall {:try_start_ca .. :try_end_fa} :catchall_1cf

    if-nez v13, :cond_fe

    const/4 v0, 0x0

    return-object v0

    :cond_fe
    :try_start_fe
    const-class v13, Lcn/workbuddy/r1client/PlayerBridge;

    const-string v15, "abQueueProgLazy"
    :try_end_102
    .catchall {:try_start_fe .. :try_end_102} :catchall_1b6

    move-object/from16 v16, v5

    const/4 v5, 0x6

    :try_start_105
    new-array v5, v5, [Ljava/lang/Class;

    const/16 v17, 0x0

    aput-object v1, v5, v17
    :try_end_10b
    .catchall {:try_start_105 .. :try_end_10b} :catchall_1b3

    move-object/from16 v17, v6

    const/4 v6, 0x1

    :try_start_10e
    aput-object v1, v5, v6

    const/16 v18, 0x2

    aput-object v1, v5, v18

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v19, 0x3

    aput-object v1, v5, v19

    const-class v20, Lorg/json/JSONArray;

    const/16 v21, 0x4

    aput-object v20, v5, v21

    const/16 v20, 0x5

    aput-object v1, v5, v20

    invoke-virtual {v13, v15, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    if-nez v14, :cond_12f

    move-object v5, v8

    goto :goto_133

    :cond_12f
    invoke-virtual {v14, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_133
    if-nez v14, :cond_137

    move-object v2, v8

    goto :goto_13b

    :cond_137
    invoke-virtual {v14, v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_13b
    if-nez v14, :cond_141

    const/4 v7, 0x6

    const/4 v13, 0x0

    const/4 v14, 0x0

    goto :goto_149

    :cond_141
    const-string v7, "epsTotal"

    const/4 v13, 0x0

    invoke-virtual {v14, v7, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    const/4 v7, 0x6

    :goto_149
    new-array v7, v7, [Ljava/lang/Object;

    aput-object v11, v7, v13

    aput-object v5, v7, v6

    aput-object v2, v7, v18

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v7, v19

    aput-object v10, v7, v21

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v7, v20

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_1cb

    if-nez v12, :cond_16b

    goto :goto_171

    :cond_16b
    const-string v2, "title"

    invoke-virtual {v12, v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_171
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_178

    goto :goto_189

    :cond_178
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\u96c6"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_189
    invoke-static {v9, v0, v8}, Lcn/workbuddy/r1client/Prog;->setLastEp(Ljava/lang/String;ILjava/lang/String;)Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " aid="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " via abQueueProgLazy"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1a5
    .catchall {:try_start_10e .. :try_end_1a5} :catchall_1af

    move-object/from16 v2, v17

    :try_start_1a7
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    check-cast v1, Ljava/lang/String;
    :try_end_1ac
    .catchall {:try_start_1a7 .. :try_end_1ac} :catchall_1ad

    return-object v1

    :catchall_1ad
    move-exception v0

    goto :goto_1ba

    :catchall_1af
    move-exception v0

    move-object/from16 v2, v17

    goto :goto_1ba

    :catchall_1b3
    move-exception v0

    :goto_1b4
    move-object v2, v6

    goto :goto_1ba

    :catchall_1b6
    move-exception v0

    move-object/from16 v16, v5

    goto :goto_1b4

    :goto_1ba
    :try_start_1ba
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v3, v16

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1cb
    .catchall {:try_start_1ba .. :try_end_1cb} :catchall_1cd

    :cond_1cb
    const/4 v0, 0x0

    return-object v0

    :catchall_1cd
    move-exception v0

    goto :goto_1d1

    :catchall_1cf
    move-exception v0

    move-object v2, v6

    :goto_1d1
    const-string v1, "play: "

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static progEntry(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6

    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    :goto_5
    if-eqz v0, :cond_29

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_29

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_26

    const-string v3, "albumId"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    return-object v2

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_29
    const/4 p0, 0x0

    return-object p0
.end method

.method public static resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    const-string v0, "rid"

    if-nez p1, :cond_7

    :try_start_4
    const-string p1, "0"

    goto :goto_b

    :cond_7
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_b
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_e2

    const-string v1, ""

    if-nez p0, :cond_15

    move-object p0, v1

    goto :goto_19

    :cond_15
    :try_start_15
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_19
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_df

    if-gtz p1, :cond_23

    goto/16 :goto_df

    :cond_23
    invoke-static {p0, p1}, Lcn/workbuddy/r1client/ProgPlay;->findEp(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_27
    .catchall {:try_start_15 .. :try_end_27} :catchall_e2

    const-string v3, "\u96c6"

    const-string v4, "book"

    const-string v5, "ERR \u7f13\u5b58\u91cc\u6ca1\u6709\u7b2c"

    if-nez v2, :cond_54

    :try_start_2f
    invoke-static {p0}, Lcn/workbuddy/r1client/ProgPlay;->progEntry(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_37

    move-object v6, v1

    goto :goto_3b

    :cond_37
    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_3b
    invoke-static {v6, p0, p1, v2}, Lcn/workbuddy/r1client/ProgPlay;->fillPage(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-static {p0, p1}, Lcn/workbuddy/r1client/ProgPlay;->findEp(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_54

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_54
    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2}, Lcn/workbuddy/r1client/ProgPlay;->isDirtyPlace(Lorg/json/JSONObject;)Z

    move-result v7
    :try_end_60
    .catchall {:try_start_2f .. :try_end_60} :catchall_e2

    const-string v8, "ERR \u7b2c"

    if-eqz v7, :cond_a9

    :try_start_64
    invoke-static {p0}, Lcn/workbuddy/r1client/ProgPlay;->progEntry(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_6c

    move-object v4, v1

    goto :goto_70

    :cond_6c
    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_70
    invoke-static {v4, p0, p1, v2}, Lcn/workbuddy/r1client/ProgPlay;->fillPage(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-static {p0, p1}, Lcn/workbuddy/r1client/ProgPlay;->findEp(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_89

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_89
    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_a9

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\u96c6\u8fd8\u6ca1\u7f13\u5b58\u5230\u64ad\u653e\u6e90"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a9
    const-string p0, "title"

    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "artist"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "source"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1, v6}, Lcn/workbuddy/r1client/ProgPlay;->onlineUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_cd

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_cc

    goto :goto_cd

    :cond_cc
    return-object p0

    :cond_cd
    :goto_cd
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\u96c6\u62ff\u4e0d\u5230\u64ad\u653e\u5730\u5740"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_df
    :goto_df
    const-string p0, "ERR \u7f3a\u5c11 aid/ep"
    :try_end_e1
    .catchall {:try_start_64 .. :try_end_e1} :catchall_e2

    return-object p0

    :catchall_e2
    move-exception p0

    const-string p1, "ERR "

    .line 0
    invoke-static {p1, p0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
