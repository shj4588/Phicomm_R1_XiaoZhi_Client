.class public final Lcn/workbuddy/r1client/ProgProgress;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final PERIOD_MS:I = 0x3a98

.field private static final PROBE_MS:I = 0x7d0

.field private static final TAG:Ljava/lang/String; = "R1ProgPos"

.field private static lastKey:Ljava/lang/String; = ""

.field private static lastPos:I = -0x1

.field private static liveKey:Ljava/lang/String; = ""

.field private static liveLastPos:I = -0x1

.field private static srvKey:Ljava/lang/String; = ""

.field private static srvPos:I = -0x1

.field private static srvPrevBook:Ljava/lang/String; = ""

.field private static srvPrevEp:I = 0x0

.field private static srvRadioKey:Ljava/lang/String; = ""

.field private static srvRadioPos:I = -0x1

.field private static volatile started:Z = false


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    invoke-static {}, Lcn/workbuddy/r1client/ProgProgress;->tick()Z

    move-result v0

    return v0
.end method

.method private static devId()Ljava/lang/String;
    .registers 3

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->mac12()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-lt v1, v2, :cond_d

    goto :goto_11

    :cond_d
    invoke-static {}, Lcn/workbuddy/r1client/ProgProgress;->devModel()Ljava/lang/String;

    move-result-object v0

    :goto_11
    return-object v0
.end method

.method private static devModel()Ljava/lang/String;
    .registers 1

    const-string v0, "R1"

    return-object v0
.end method

.method private static devName()Ljava/lang/String;
    .registers 5

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->mac12()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcn/workbuddy/r1client/ProgProgress;->devModel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x4

    if-lt v2, v3, :cond_2f

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "-"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_31

    :cond_2f
    const-string v0, "\u97f3\u7bb1"

    :goto_31
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static srvFinal(Ljava/lang/String;)V
    .registers 19

    move-object/from16 v0, p0

    const-string v1, "R1ProgPos"

    const-string v2, "srv final"

    const-string v3, "srv final radio"

    const-string v4, "srv final("

    :try_start_a
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->liveListenNow()[Ljava/lang/String;

    move-result-object v5
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_f1

    const-string v6, "s"

    const-string v7, " pos="

    const-string v8, ")"

    const-string v9, ""

    const/4 v10, 0x1

    const-string v11, "("

    if-nez v5, :cond_6b

    :try_start_1b
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->liveRadioNow()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6a

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->playerPosSec()I

    move-result v4

    if-lt v4, v10, :cond_6a

    const-string v12, "radio"

    const-string v14, ""

    const/4 v15, 0x0

    const/16 v17, 0x0

    move-object v13, v2

    move/from16 v16, v4

    invoke-static/range {v12 .. v17}, Lcn/workbuddy/r1client/ProgProgress;->srvPost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    sput-object v2, Lcn/workbuddy/r1client/ProgProgress;->srvRadioKey:Ljava/lang/String;

    sput v4, Lcn/workbuddy/r1client/ProgProgress;->srvRadioPos:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v0, :cond_40

    goto :goto_4f

    :cond_40
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_4f
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6a
    .catchall {:try_start_1b .. :try_end_6a} :catchall_f1

    :cond_6a
    return-void

    :cond_6b
    :try_start_6b
    aget-object v3, v5, v10

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_71
    .catchall {:try_start_6b .. :try_end_71} :catchall_f0

    if-gtz v3, :cond_74

    return-void

    :cond_74
    :try_start_74
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->playerPosSec()I

    move-result v12

    if-ge v12, v10, :cond_97

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") skip: \u8bfb\u5230 pos="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "s\uff08\u22640 = \u8bfb\u4e0d\u5230\u4f4d\u7f6e\uff0c\u4fdd\u7559\u670d\u52a1\u7aef\u4e0a\u6b21\u8bb0\u5f55\uff09"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_97
    const/4 v4, 0x0

    aget-object v10, v5, v4

    invoke-static {v10, v3, v12, v4}, Lcn/workbuddy/r1client/ProgProgress;->srvReport(Ljava/lang/String;IIZ)V

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v13, v5, v4

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ":"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    sput-object v10, Lcn/workbuddy/r1client/ProgProgress;->srvKey:Ljava/lang/String;

    sput v12, Lcn/workbuddy/r1client/ProgProgress;->srvPos:I

    aget-object v4, v5, v4

    sput-object v4, Lcn/workbuddy/r1client/ProgProgress;->srvPrevBook:Ljava/lang/String;

    sput v3, Lcn/workbuddy/r1client/ProgProgress;->srvPrevEp:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v0, :cond_c5

    goto :goto_d4

    :cond_c5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_d4
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ep="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ef
    .catchall {:try_start_74 .. :try_end_ef} :catchall_f1

    goto :goto_f7

    :catchall_f0
    return-void

    :catchall_f1
    move-exception v0

    const-string v2, "srvFinal: "

    .line 0
    invoke-static {v2, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_f7
    return-void
.end method

.method private static srvPost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V
    .registers 14

    const-string v0, "book"

    const-string v1, "R1ProgPos"

    const-string v2, "srv pos http "

    const-string v3, "/v1/pos"

    const-string v4, "srv src from url="

    :try_start_a
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->nasBase()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_139

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_139

    if-eqz p1, :cond_139

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_24

    goto/16 :goto_139

    :cond_24
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2d

    if-gtz p3, :cond_2d

    return-void

    :cond_2d
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "kind"

    invoke-virtual {v6, v7, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "q"

    invoke-virtual {v6, v7, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p2, :cond_47

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_47

    invoke-virtual {v6, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_47
    if-lez p3, :cond_4e

    const-string p1, "ep"

    invoke-virtual {v6, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_4e
    const-string p1, "pos"

    const/4 p2, 0x0

    invoke-static {p2, p4}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {v6, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "fin"

    invoke-virtual {v6, p1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_61
    .catchall {:try_start_a .. :try_end_61} :catchall_13a

    if-eqz p0, :cond_c8

    :try_start_63
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->playerMusic()Lorg/json/JSONObject;

    move-result-object p0
    :try_end_67
    .catchall {:try_start_63 .. :try_end_67} :catchall_c8

    const-string p1, ""

    if-nez p0, :cond_6d

    move-object p2, p1

    goto :goto_73

    :cond_6d
    :try_start_6d
    const-string p2, "curUrl"

    invoke-virtual {p0, p2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_73
    if-nez p0, :cond_7a

    const-string p0, "srv src: playerMusic \u8bfb\u4e0d\u5230"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7a
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_a6

    const-string p0, "file:"

    invoke-virtual {p2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_a4

    const-string p0, "/m/"

    invoke-virtual {p2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_91

    goto :goto_a4

    :cond_91
    const-string p0, "/r/"

    invoke-virtual {p2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_a1

    const-string p0, "http"

    invoke-virtual {p2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a6

    :cond_a1
    const-string p1, "online_program"

    goto :goto_a6

    :cond_a4
    :goto_a4
    const-string p1, "local_program"

    :cond_a6
    :goto_a6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " => "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_c8

    const-string p0, "src"

    invoke-virtual {v6, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_c8
    .catchall {:try_start_6d .. :try_end_c8} :catchall_c8

    :catchall_c8
    :cond_c8
    :try_start_c8
    const-string p0, "devId"

    invoke-static {}, Lcn/workbuddy/r1client/ProgProgress;->devId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "devName"

    invoke-static {}, Lcn/workbuddy/r1client/ProgProgress;->devName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    new-instance p1, Ljava/net/URL;

    invoke-virtual {v5, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    const-string p2, "POST"

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 p2, 0x9c4

    invoke-virtual {p1, p2}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual {p1, p2}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/net/URLConnection;->setDoOutput(Z)V

    const-string p2, "Content-Type"

    const-string p3, "application/json; charset=utf-8"

    invoke-virtual {p1, p2, p3}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_115
    .catchall {:try_start_c8 .. :try_end_115} :catchall_13a

    :try_start_115
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_118
    .catchall {:try_start_115 .. :try_end_118} :catchall_118

    :catchall_118
    :try_start_118
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0
    :try_end_11c
    .catchall {:try_start_118 .. :try_end_11c} :catchall_13a

    :try_start_11c
    invoke-virtual {p1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_123
    .catchall {:try_start_11c .. :try_end_123} :catchall_124

    goto :goto_125

    :catchall_124
    nop

    :goto_125
    const/16 p1, 0xc8

    if-eq p0, p1, :cond_140

    :try_start_129
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_138
    .catchall {:try_start_129 .. :try_end_138} :catchall_13a

    goto :goto_140

    :cond_139
    :goto_139
    return-void

    :catchall_13a
    move-exception p0

    const-string p1, "srv pos: "

    .line 0
    invoke-static {p1, p0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_140
    :goto_140
    return-void
.end method

.method private static srvRadioTick(Ljava/lang/String;I)V
    .registers 9

    if-eqz p0, :cond_58

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_58

    :cond_d
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcn/workbuddy/r1client/ProgProgress;->srvRadioKey:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    sget v0, Lcn/workbuddy/r1client/ProgProgress;->srvRadioPos:I

    if-ltz v0, :cond_25

    if-lt p1, v0, :cond_25

    sub-int v0, p1, v0

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_58

    :cond_25
    const-string v1, "radio"

    const-string v3, ""

    const/4 v4, 0x0

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v6, 0x0

    move-object v2, p0

    invoke-static/range {v1 .. v6}, Lcn/workbuddy/r1client/ProgProgress;->srvPost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    sput-object p0, Lcn/workbuddy/r1client/ProgProgress;->srvRadioKey:Ljava/lang/String;

    sput p1, Lcn/workbuddy/r1client/ProgProgress;->srvRadioPos:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "radio pos "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "s"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "R1ProgPos"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_58
    :goto_58
    return-void
.end method

.method private static srvReport(Ljava/lang/String;IIZ)V
    .registers 10

    const-string v0, "book"

    move-object v1, p0

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcn/workbuddy/r1client/ProgProgress;->srvPost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    return-void
.end method

.method public static start()V
    .registers 4

    sget-boolean v0, Lcn/workbuddy/r1client/ProgProgress;->started:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lcn/workbuddy/r1client/ProgProgress;->started:Z

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/workbuddy/r1client/ProgProgress$1;

    invoke-direct {v2}, Lcn/workbuddy/r1client/ProgProgress$1;-><init>()V

    const-string v3, "prog-progress"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    const-string v0, "R1ProgPos"

    const-string v1, "started"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static tick()Z
    .registers 14

    const-string v0, "R1ProgPos"

    const-string v1, ":"

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->liveListenNow()[Ljava/lang/String;

    move-result-object v2

    const/4 v3, -0x1

    const-string v4, ""

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v2, :cond_32

    sput-object v4, Lcn/workbuddy/r1client/ProgProgress;->liveKey:Ljava/lang/String;

    sput v3, Lcn/workbuddy/r1client/ProgProgress;->liveLastPos:I

    sput-object v4, Lcn/workbuddy/r1client/ProgProgress;->lastKey:Ljava/lang/String;

    sput v3, Lcn/workbuddy/r1client/ProgProgress;->lastPos:I

    sput-object v4, Lcn/workbuddy/r1client/ProgProgress;->srvKey:Ljava/lang/String;

    sput v3, Lcn/workbuddy/r1client/ProgProgress;->srvPos:I

    sput-object v4, Lcn/workbuddy/r1client/ProgProgress;->srvPrevBook:Ljava/lang/String;

    sput v6, Lcn/workbuddy/r1client/ProgProgress;->srvPrevEp:I

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->liveRadioNow()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2d

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->playerPosSec()I

    move-result v1

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/ProgProgress;->srvRadioTick(Ljava/lang/String;I)V

    return v5

    :cond_2d
    sput-object v4, Lcn/workbuddy/r1client/ProgProgress;->srvRadioKey:Ljava/lang/String;

    sput v3, Lcn/workbuddy/r1client/ProgProgress;->srvRadioPos:I

    return v6

    :cond_32
    sput-object v4, Lcn/workbuddy/r1client/ProgProgress;->srvRadioKey:Ljava/lang/String;

    sput v3, Lcn/workbuddy/r1client/ProgProgress;->srvRadioPos:I

    :try_start_36
    aget-object v7, v2, v5

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7
    :try_end_3c
    .catchall {:try_start_36 .. :try_end_3c} :catchall_154

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->playerMusic()Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_43

    return v6

    :cond_43
    const-string v9, "posMs"

    const-wide/16 v10, 0x0

    invoke-virtual {v8, v9, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    const-wide/16 v11, 0x3e8

    div-long/2addr v9, v11

    long-to-int v10, v9

    const-string v9, "playing"

    invoke-virtual {v8, v9, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_58

    return v5

    :cond_58
    if-gtz v7, :cond_5b

    return v6

    :cond_5b
    const/16 v8, 0xf

    :try_start_5d
    aget-object v9, v2, v6

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Lcn/workbuddy/r1client/ProgProgress;->srvKey:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_a1

    sget v12, Lcn/workbuddy/r1client/ProgProgress;->srvPrevEp:I

    if-lez v12, :cond_8e

    sget-object v12, Lcn/workbuddy/r1client/ProgProgress;->srvPrevBook:Ljava/lang/String;

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8e

    sget v12, Lcn/workbuddy/r1client/ProgProgress;->srvPrevEp:I

    add-int/lit8 v13, v12, 0x1

    if-ne v7, v13, :cond_8e

    invoke-static {v9, v12, v6, v5}, Lcn/workbuddy/r1client/ProgProgress;->srvReport(Ljava/lang/String;IIZ)V

    :cond_8e
    const/16 v12, 0x3c

    if-le v10, v12, :cond_94

    const/4 v12, 0x0

    goto :goto_95

    :cond_94
    move v12, v10

    :goto_95
    invoke-static {v9, v7, v12, v6}, Lcn/workbuddy/r1client/ProgProgress;->srvReport(Ljava/lang/String;IIZ)V

    sput-object v11, Lcn/workbuddy/r1client/ProgProgress;->srvKey:Ljava/lang/String;

    sput v12, Lcn/workbuddy/r1client/ProgProgress;->srvPos:I

    sput-object v9, Lcn/workbuddy/r1client/ProgProgress;->srvPrevBook:Ljava/lang/String;

    sput v7, Lcn/workbuddy/r1client/ProgProgress;->srvPrevEp:I

    goto :goto_b9

    :cond_a1
    sget v11, Lcn/workbuddy/r1client/ProgProgress;->srvPos:I

    if-ltz v11, :cond_ad

    if-lez v10, :cond_a9

    if-lt v10, v11, :cond_ad

    :cond_a9
    sub-int v11, v10, v11

    if-lt v11, v8, :cond_b9

    :cond_ad
    invoke-static {v9, v7, v10, v6}, Lcn/workbuddy/r1client/ProgProgress;->srvReport(Ljava/lang/String;IIZ)V

    sput v10, Lcn/workbuddy/r1client/ProgProgress;->srvPos:I
    :try_end_b2
    .catchall {:try_start_5d .. :try_end_b2} :catchall_b3

    goto :goto_b9

    :catchall_b3
    move-exception v9

    const-string v11, "srv sync: "

    .line 0
    invoke-static {v11, v9, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    :cond_b9
    :goto_b9
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v11, v2, v6

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    sget-object v11, Lcn/workbuddy/r1client/ProgProgress;->liveKey:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_e1

    sget v11, Lcn/workbuddy/r1client/ProgProgress;->liveLastPos:I

    if-ltz v11, :cond_e1

    if-lez v10, :cond_dd

    if-lt v10, v11, :cond_e1

    :cond_dd
    sub-int v11, v10, v11

    if-lt v11, v8, :cond_ea

    :cond_e1
    aget-object v2, v2, v6

    invoke-static {v2, v7, v10}, Lcn/workbuddy/r1client/PlayerBridge;->noteListenPos(Ljava/lang/String;II)V

    sput-object v9, Lcn/workbuddy/r1client/ProgProgress;->liveKey:Ljava/lang/String;

    sput v10, Lcn/workbuddy/r1client/ProgProgress;->liveLastPos:I

    :cond_ea
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->liveProgNow()[Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_f5

    sput-object v4, Lcn/workbuddy/r1client/ProgProgress;->lastKey:Ljava/lang/String;

    sput v3, Lcn/workbuddy/r1client/ProgProgress;->lastPos:I

    return v5

    :cond_f5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v9, 0x2

    aget-object v11, v2, v9

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lcn/workbuddy/r1client/ProgProgress;->lastKey:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_116

    sput-object v1, Lcn/workbuddy/r1client/ProgProgress;->lastKey:Ljava/lang/String;

    sput v3, Lcn/workbuddy/r1client/ProgProgress;->lastPos:I

    :cond_116
    sget v1, Lcn/workbuddy/r1client/ProgProgress;->lastPos:I

    if-lez v1, :cond_121

    if-le v10, v1, :cond_121

    sub-int v1, v10, v1

    if-ge v1, v8, :cond_121

    return v5

    :cond_121
    aget-object v1, v2, v9

    invoke-static {v1, v7, v10}, Lcn/workbuddy/r1client/Prog;->setProgress(Ljava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_153

    sput v10, Lcn/workbuddy/r1client/ProgProgress;->lastPos:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "prog pos "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v2, v2, v6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ep="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " pos="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_153
    return v5

    :catchall_154
    return v6
.end method
