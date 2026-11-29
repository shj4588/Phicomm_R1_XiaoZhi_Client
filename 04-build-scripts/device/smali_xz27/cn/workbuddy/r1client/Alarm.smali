.class public final Lcn/workbuddy/r1client/Alarm;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final FILE:Ljava/lang/String; = "r1_alarms.json"

.field private static final GRACE_MS:J = 0xea60L

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX:I = 0x64

.field private static final NAG_MS:J = 0x3a98L

.field private static final RING_HOLD_MS:J = 0x927c0L

.field private static final TAG:Ljava/lang/String; = "R1Alarm"

.field private static final TEST_HOLD_MS:J = 0x493e0L

.field private static final TICK_MS:J = 0x1388L

.field static final VOL_DEFAULT:I = 0x32

.field private static final VOL_MUSIC_MIN:I = 0x1e

.field private static final WK:[Ljava/lang/String;

.field private static app:Landroid/content/Context; = null

.field private static cache:Lorg/json/JSONArray; = null

.field private static sDflt:Lorg/json/JSONObject; = null

.field private static volatile sHoldUntil:J = 0x0L

.field private static volatile sNagAt:J = 0x0L

.field private static final sNext:Ljava/util/Map;

.field private static volatile sRingAt:J = 0x0L

.field private static volatile sRingCache:Ljava/lang/String; = null

.field private static volatile sRingId:Ljava/lang/String; = null

.field private static volatile sRingOnMain:Z = false

.field private static volatile sRingSong:Ljava/lang/String; = null

.field private static volatile sStarted:Z = false

.field private static volatile sVol:I = 0x32

.field private static volatile sWatchArmed:Z


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/Alarm;->LOCK:Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/Alarm;->sNext:Ljava/util/Map;

    const-string v0, ""

    sput-object v0, Lcn/workbuddy/r1client/Alarm;->sRingId:Ljava/lang/String;

    const-wide/16 v1, 0x0

    sput-wide v1, Lcn/workbuddy/r1client/Alarm;->sRingAt:J

    sput-wide v1, Lcn/workbuddy/r1client/Alarm;->sHoldUntil:J

    const/4 v1, 0x0

    sput-object v1, Lcn/workbuddy/r1client/Alarm;->sRingCache:Ljava/lang/String;

    sput-object v0, Lcn/workbuddy/r1client/Alarm;->sRingSong:Ljava/lang/String;

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/Alarm;->sStarted:Z

    sput-boolean v0, Lcn/workbuddy/r1client/Alarm;->sRingOnMain:Z

    sput-boolean v0, Lcn/workbuddy/r1client/Alarm;->sWatchArmed:Z

    const-string v1, "\u5468\u4e00"

    const-string v2, "\u5468\u4e8c"

    const-string v3, "\u5468\u4e09"

    const-string v4, "\u5468\u56db"

    const-string v5, "\u5468\u4e94"

    const-string v6, "\u5468\u516d"

    const-string v7, "\u5468\u65e5"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/workbuddy/r1client/Alarm;->WK:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcn/workbuddy/r1client/Alarm;->cacheSongAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100()Lorg/json/JSONArray;
    .registers 1

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200()V
    .registers 0

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->tick()V

    return-void
.end method

.method static synthetic access$300(Lorg/json/JSONObject;)V
    .registers 1

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->playRing(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$400()V
    .registers 0

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->watchMusic()V

    return-void
.end method

.method private static add(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 16

    const-string v0, "time"

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_22

    invoke-static {v0}, Lcn/workbuddy/r1client/Alarm;->parseHm(Ljava/lang/String;)[I

    move-result-object v1

    if-nez v1, :cond_1d

    const-string p0, "ERR \u65f6\u95f4\u683c\u5f0f\u4e0d\u5bf9\uff1a"

    const-string v1, "\uff08\u8981 7:30 \u8fd9\u79cd\uff09"

    .line 0
    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 0
    :cond_1d
    aget v0, v1, v3

    aget v1, v1, v2

    goto :goto_36

    :cond_22
    const/4 v0, -0x1

    if-nez p0, :cond_26

    goto :goto_2c

    :cond_26
    const-string v1, "hour"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :goto_2c
    if-nez p0, :cond_30

    const/4 v1, 0x0

    goto :goto_36

    :cond_30
    const-string v1, "minute"

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    :goto_36
    if-ltz v0, :cond_1c0

    const/16 v4, 0x17

    if-gt v0, v4, :cond_1c0

    if-ltz v1, :cond_1c0

    const/16 v4, 0x3b

    if-le v1, v4, :cond_44

    goto/16 :goto_1c0

    :cond_44
    const-string v4, "repeat"

    invoke-static {p0, v4}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcn/workbuddy/r1client/Alarm;->normRepeat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "weekly"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_6e

    if-nez p0, :cond_5a

    goto :goto_60

    :cond_5a
    const-string v5, "days"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    :goto_60
    invoke-static {v6}, Lcn/workbuddy/r1client/Alarm;->parseDays(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_6c

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-nez v5, :cond_6e

    :cond_6c
    const-string v4, "daily"

    :cond_6e
    const-string v5, "once"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-wide/16 v7, 0x0

    if-eqz v5, :cond_83

    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm;->onceAt(Lorg/json/JSONObject;II)J

    move-result-wide v9

    cmp-long v5, v9, v7

    if-gtz v5, :cond_84

    const-string p0, "ERR \u90a3\u4e2a\u65f6\u95f4\u5df2\u7ecf\u8fc7\u53bb\u4e86"

    return-object p0

    :cond_83
    move-wide v9, v7

    :cond_84
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/16 v11, 0x64

    if-lt v5, v11, :cond_93

    const-string p0, "ERR \u95f9\u949f\u6700\u591a 100 \u4e2a\uff0c\u5148\u5220\u51e0\u4e2a"

    return-object p0

    :cond_93
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v11, "id"

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "a"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "h"

    invoke-virtual {v5, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "m"

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "repeat"

    invoke-virtual {v5, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v6, :cond_c5

    const-string v0, "days"

    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_c5
    cmp-long v0, v9, v7

    if-lez v0, :cond_ce

    const-string v0, "at"

    invoke-virtual {v5, v0, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_ce
    const-string v0, "enabled"

    invoke-virtual {v5, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "label"

    const-string v1, "label"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "last"

    invoke-virtual {v5, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "songTitle"

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_f5

    const-string v0, "title"

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_f5
    const-string v1, "songArtist"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_107

    const-string v1, "artist"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_107
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_123

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->dfltSong()Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_123

    const-string v0, "title"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "artist"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_123
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_146

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "k"

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "title"

    invoke-virtual {p0, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "artist"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "song"

    invoke-virtual {v5, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_146
    sget-object p0, Lcn/workbuddy/r1client/Alarm;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    :try_start_149
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->touch()V

    monitor-exit p0
    :try_end_154
    .catchall {:try_start_149 .. :try_end_154} :catchall_1bd

    const-string p0, ""

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_16c

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/AlarmCache;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_17e

    invoke-static {v2, v0, v1}, Lcn/workbuddy/r1client/Alarm;->cacheSongAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "\uff0c\u6b63\u5728\u7f13\u5b58\u5230\u94c3\u58f0\u76ee\u5f55"

    goto :goto_17e

    :cond_16c
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->cacheOneRandom()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_17e

    const-string p0, "\uff08"

    const-string v1, "\uff09"

    .line 0
    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 0
    :cond_17e
    :goto_17e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OK \u5df2\u6dfb\u52a0\u95f9\u949f\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcn/workbuddy/r1client/Alarm;->repeatText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff0c\u54cd\u94c3 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcn/workbuddy/r1client/Alarm;->songText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff08\u4e0b\u6b21 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v5, v1, v2}, Lcn/workbuddy/r1client/Alarm;->nextTs(Lorg/json/JSONObject;J)J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lcn/workbuddy/r1client/Alarm;->whenText(JJ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_1bd
    move-exception v0

    :try_start_1be
    monitor-exit p0
    :try_end_1bf
    .catchall {:try_start_1be .. :try_end_1bf} :catchall_1bd

    throw v0

    :cond_1c0
    :goto_1c0
    const-string p0, "ERR \u65f6\u95f4\u4e0d\u5bf9\uff08hour 0~23 / minute 0~59\uff09"

    return-object p0
.end method

.method private static byId(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_2d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_2d

    :cond_a
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    :goto_f
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2d

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_2a

    const-string v4, "id"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2a

    return-object v3

    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_2d
    :goto_2d
    return-object v0
.end method

.method private static cacheOneRandom()Ljava/lang/String;
    .registers 8

    const-string v0, ""

    :try_start_2
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->count()I

    move-result v1

    if-lez v1, :cond_b

    const-string v0, "\u5df2\u6709\u7f13\u5b58\uff0c\u4e0d\u7528\u8865"

    return-object v0

    :cond_b
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_8f

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_19

    goto/16 :goto_8f

    :cond_19
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_20
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_30

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    :cond_30
    invoke-static {v2}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    :goto_33
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_8c

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_4a

    goto :goto_6c

    :cond_4a
    const-string v5, "title"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "artist"

    invoke-virtual {v4, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "k"

    invoke-virtual {v4, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_66

    invoke-static {v5, v6}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_66
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_6f

    :goto_6c
    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    :cond_6f
    invoke-static {v4, v5, v6}, Lcn/workbuddy/r1client/Alarm;->cacheSongAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6b63\u5728\u7f13\u5b58\u300a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u300b"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_8c
    const-string v0, "\u6ca1\u6311\u5230\u5408\u9002\u7684\u6b4c"

    return-object v0

    :cond_8f
    :goto_8f
    const-string v0, "\u6536\u85cf\u662f\u7a7a\u7684\uff0c\u6ca1\u4e1c\u897f\u53ef\u7f13\u5b58"
    :try_end_91
    .catchall {:try_start_2 .. :try_end_91} :catchall_92

    return-object v0

    :catchall_92
    move-exception v0

    const-string v1, "ERR "

    .line 0
    invoke-static {v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static cacheOp(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 10

    const-string v0, ""

    if-nez p0, :cond_6

    move-object v1, v0

    goto :goto_c

    :cond_6
    const-string v1, "clear"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_c
    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "\uff08"

    const-string v4, "\uff09"

    const-string v5, "OK "

    if-nez v2, :cond_10f

    const-string v2, "true"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    goto/16 :goto_10f

    :cond_24
    if-nez p0, :cond_28

    move-object v1, v0

    goto :goto_32

    :cond_28
    const-string v1, "del"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_32
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_50

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcn/workbuddy/r1client/AlarmCache;->remove(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->desc()Ljava/lang/String;

    move-result-object v0

    .line 0
    invoke-static {p0, v0, v4}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_50
    if-nez p0, :cond_54

    move-object v1, v0

    goto :goto_5e

    :cond_54
    const-string v1, "save"

    .line 0
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_5e
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "\u300b"

    const-string v6, "artist"

    const-string v7, "title"

    if-lez v2, :cond_ac

    invoke-virtual {p0, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1}, Lcn/workbuddy/r1client/AlarmCache;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8b

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "OK \u5df2\u7ecf\u7f13\u5b58\u8fc7\u4e86\uff1a"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcn/workbuddy/r1client/AlarmCache;->fileOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8b
    invoke-static {v1, v2, p0}, Lcn/workbuddy/r1client/Alarm;->cacheSongAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OK \u5f00\u59cb\u7f13\u5b58\u300a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff0c\u51e0\u79d2\u540e\u53ef\u7528\uff08"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->desc()Ljava/lang/String;

    move-result-object p0

    .line 0
    invoke-static {v0, p0, v4}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 0
    :cond_ac
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->list()Lorg/json/JSONArray;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->desc()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\uff1b"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_cd

    const-string p0, "\u76ee\u5f55\u662f\u7a7a\u7684 \u2014\u2014 \u8bbe\u4e2a\u6307\u5b9a\u94c3\u58f0\u5c31\u4f1a\u81ea\u52a8\u7f13\u5b58\uff1b\u968f\u673a\u95f9\u949f\u5728\u7a7a\u76ee\u5f55\u4e0b\u4e5f\u4f1a\u8865\u4e00\u9996"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_102

    :cond_cd
    const/4 v2, 0x0

    :goto_ce
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_102

    const/16 v4, 0x14

    if-ge v2, v4, :cond_102

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_df

    goto :goto_ff

    :cond_df
    add-int/lit8 v8, v2, 0x1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ".\u300a"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_ff
    add-int/lit8 v2, v2, 0x1

    goto :goto_ce

    :cond_102
    :goto_102
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_10f
    :goto_10f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->clear()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->desc()Ljava/lang/String;

    move-result-object v0

    .line 0
    invoke-static {p0, v0, v4}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static cacheSongAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/workbuddy/r1client/Alarm$6;

    invoke-direct {v1, p0, p1, p2}, Lcn/workbuddy/r1client/Alarm$6;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "r1-alarm-cachesong"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static closeRing()Ljava/lang/String;
    .registers 3

    const-string v0, ""

    sput-object v0, Lcn/workbuddy/r1client/Alarm;->sRingId:Ljava/lang/String;

    const-wide/16 v1, 0x0

    sput-wide v1, Lcn/workbuddy/r1client/Alarm;->sRingAt:J

    sput-wide v1, Lcn/workbuddy/r1client/Alarm;->sHoldUntil:J

    invoke-static {}, Lcn/workbuddy/r1client/RingPlayer;->stop()V

    const/4 v1, 0x0

    sput-object v1, Lcn/workbuddy/r1client/Alarm;->sRingCache:Ljava/lang/String;

    sput-object v0, Lcn/workbuddy/r1client/Alarm;->sRingSong:Ljava/lang/String;

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/Alarm;->sWatchArmed:Z

    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->restore()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static compactDays(Lorg/json/JSONArray;)Ljava/lang/String;
    .registers 10

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    const-string v1, ""

    const/4 v2, 0x3

    if-ge v0, v2, :cond_a

    return-object v1

    :cond_a
    const/16 v3, 0x8

    new-array v3, v3, [Z

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_10
    const/4 v6, 0x7

    const/4 v7, 0x1

    if-ge v5, v0, :cond_21

    invoke-virtual {p0, v5, v4}, Lorg/json/JSONArray;->optInt(II)I

    move-result v8

    if-lt v8, v7, :cond_1e

    if-gt v8, v6, :cond_1e

    aput-boolean v7, v3, v8

    :cond_1e
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    :cond_21
    const/4 p0, -0x1

    const/4 v5, 0x1

    :goto_23
    if-gt v5, v6, :cond_31

    aget-boolean v8, v3, v5

    if-eqz v8, :cond_2e

    if-gez p0, :cond_2c

    move p0, v5

    :cond_2c
    add-int/lit8 v4, v4, 0x1

    :cond_2e
    add-int/lit8 v5, v5, 0x1

    goto :goto_23

    :cond_31
    if-ltz p0, :cond_67

    if-eq v4, v0, :cond_36

    goto :goto_67

    :cond_36
    move v0, p0

    :goto_37
    add-int v5, p0, v4

    if-ge v0, v5, :cond_46

    if-gt v0, v6, :cond_45

    aget-boolean v5, v3, v0

    if-nez v5, :cond_42

    goto :goto_45

    :cond_42
    add-int/lit8 v0, v0, 0x1

    goto :goto_37

    :cond_45
    :goto_45
    return-object v1

    :cond_46
    if-ge v4, v2, :cond_49

    return-object v1

    :cond_49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcn/workbuddy/r1client/Alarm;->WK:[Ljava/lang/String;

    sub-int/2addr p0, v7

    aget-object p0, v1, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u5230"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, -0x2

    aget-object p0, v1, v5

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_67
    :goto_67
    return-object v1
.end method

.method private static del(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 9

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->pick(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_9

    const-string p0, "ERR \u6ca1\u627e\u5230\u90a3\u4e2a\u95f9\u949f\uff08\u53ef\u4ee5\u95ee\u300c\u6211\u6709\u54ea\u4e9b\u95f9\u949f\u300d\uff0c\u6216\u6309\u5217\u8868\u5e8f\u53f7\u8bf4\u7b2c\u51e0\u4e2a\uff09"

    return-object p0

    :cond_9
    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->repeatText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "id"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Lcn/workbuddy/r1client/Alarm;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_18
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v2

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    const/4 v4, 0x0

    :goto_22
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_43

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_40

    const-string v6, "id"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3d

    goto :goto_40

    :cond_3d
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_40
    :goto_40
    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    :cond_43
    sput-object v3, Lcn/workbuddy/r1client/Alarm;->cache:Lorg/json/JSONArray;

    sget-object v2, Lcn/workbuddy/r1client/Alarm;->sRingId:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_51

    const-string p0, ""

    sput-object p0, Lcn/workbuddy/r1client/Alarm;->sRingId:Ljava/lang/String;

    :cond_51
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->touch()V

    monitor-exit v1
    :try_end_55
    .catchall {:try_start_18 .. :try_end_55} :catchall_64

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "OK \u5df2\u5220\u9664\u95f9\u949f\uff1a"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_64
    move-exception p0

    :try_start_65
    monitor-exit v1
    :try_end_66
    .catchall {:try_start_65 .. :try_end_66} :catchall_64

    throw p0
.end method

.method private static dfltOp(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 5

    if-eqz p0, :cond_20

    const-string v0, "1"

    const-string v1, "clear"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const/4 v0, 0x0

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_20

    :cond_18
    const-string p0, ""

    invoke-static {p0, p0, p0}, Lcn/workbuddy/r1client/Alarm;->setDflt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "OK \u5df2\u6e05\u9664\u9ed8\u8ba4\u94c3\u58f0 \u2014\u2014 \u4e4b\u540e\u65b0\u5efa\u7684\u95f9\u949f\u968f\u673a\u64ad"

    return-object p0

    :cond_20
    const-string v0, "songTitle"

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_32

    const-string v0, "title"

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_32
    const-string v1, "songArtist"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_44

    const-string v1, "artist"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_44
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_66

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->dfltSong()Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_53

    const-string p0, "OK \u9ed8\u8ba4\u94c3\u58f0\uff1a\u968f\u673a\u4e00\u9996"

    goto :goto_65

    :cond_53
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OK \u9ed8\u8ba4\u94c3\u58f0\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->songOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_65
    return-object p0

    :cond_66
    const-string v2, "k"

    invoke-static {p0, v2}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_76

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_76
    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm;->setDflt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcn/workbuddy/r1client/AlarmCache;->has(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "OK \u9ed8\u8ba4\u94c3\u58f0\u8bbe\u4e3a "

    if-eqz v2, :cond_91

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/Alarm;->songOfName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\uff08\u5df2\u7f13\u5b58\uff0c\u65ad\u7f51\u4e5f\u80fd\u54cd\uff09"

    .line 0
    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 0
    :cond_91
    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm;->cacheSongAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/Alarm;->songOfName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\uff0c\u6b63\u5728\u7f13\u5b58\u5230\u94c3\u58f0\u76ee\u5f55"

    .line 0
    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static dfltSong()Lorg/json/JSONObject;
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/Alarm;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcn/workbuddy/r1client/Alarm;->cache:Lorg/json/JSONArray;

    if-nez v1, :cond_d

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->read()Lorg/json/JSONArray;

    move-result-object v1

    sput-object v1, Lcn/workbuddy/r1client/Alarm;->cache:Lorg/json/JSONArray;

    :cond_d
    sget-object v1, Lcn/workbuddy/r1client/Alarm;->sDflt:Lorg/json/JSONObject;

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method private static dismiss(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 9

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->ringId()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->ringDesc()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_12

    const/4 v2, 0x1

    goto :goto_13

    :cond_12
    const/4 v2, 0x0

    :goto_13
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->closeRing()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_26

    const-string v6, "alarm dismiss: "

    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_26
    const-string v5, ""

    if-eqz p0, :cond_3f

    const-string v6, "quiet"

    invoke-virtual {p0, v6, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_3e

    const-string v7, "1"

    invoke-virtual {p0, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3f

    :cond_3e
    const/4 v4, 0x1

    :cond_3f
    if-eqz v4, :cond_44

    const-string p0, "quiet \u4e0d\u52a8\u97f3\u4e50"

    goto :goto_4b

    :cond_44
    const-string p0, "pause"

    const/4 v4, 0x0

    invoke-static {p0, v4}, Lcn/workbuddy/r1client/PlayerBridge;->dispatch(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    :goto_4b
    if-nez v2, :cond_5a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OK \u73b0\u5728\u6ca1\u6709\u95f9\u949f\u5728\u54cd\uff08\u987a\u5e26\u6682\u505c\u4e86\u64ad\u653e\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff09\u3002\u505c\u7528\u95f9\u949f\u8bf7\u8bf4\u300c\u505c\u7528\u67d0\u4e2a\u95f9\u949f\u300d"

    goto :goto_96

    :cond_5a
    invoke-static {v0}, Lcn/workbuddy/r1client/Alarm;->byId(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_7c

    const-string v0, "repeat"

    invoke-virtual {p0, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "once"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    const-string p0, "\u3002\u8fd9\u662f\u4e00\u6b21\u6027\u7684\uff0c\u54cd\u8fc7\u5c31\u7ed3\u675f\u4e86\uff08\u6761\u76ee\u8fd8\u7559\u7740\uff0c\u60f3\u518d\u54cd\u4e00\u6b21\u5c31\u518d\u8bbe\u4e00\u4e2a\uff09"

    goto :goto_7e

    :cond_71
    const-string v0, "enabled"

    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_7c

    const-string p0, "\uff08\u8fd9\u4e2a\u95f9\u949f\u73b0\u5728\u662f\u505c\u7528\u72b6\u6001\uff0c\u4e0d\u4f1a\u518d\u54cd\uff09"

    goto :goto_7e

    :cond_7c
    const-string p0, "\uff0c\u8fd9\u4e2a\u95f9\u949f\u672c\u8eab\u8fd8\u5f00\u7740\uff0c\u660e\u5929\u7167\u6837\u54cd"

    :goto_7e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "OK \u5df2\u5173\u95ed\u95f9\u949f"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_93

    const-string v2, "\uff08"

    const-string v3, "\uff09"

    .line 0
    invoke-static {v2, v1, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 0
    :cond_93
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_96
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static file()Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcn/workbuddy/r1client/Alarm;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "r1_alarms.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static fire(Lorg/json/JSONObject;)V
    .registers 7

    const-string v0, "id"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/workbuddy/r1client/Alarm;->sRingId:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcn/workbuddy/r1client/Alarm;->sRingAt:J

    const/4 v0, 0x0

    :try_start_11
    const-string v2, "last"

    sget-wide v3, Lcn/workbuddy/r1client/Alarm;->sRingAt:J

    invoke-virtual {p0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "once"

    const-string v3, "repeat"

    invoke-virtual {p0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    const-string v2, "enabled"

    invoke-virtual {p0, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_2b
    .catchall {:try_start_11 .. :try_end_2b} :catchall_2c

    goto :goto_2d

    :catchall_2c
    nop

    :cond_2d
    :goto_2d
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->touch()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->repeatText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "label"

    invoke-virtual {p0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_5f

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\uff08"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff09"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_5f
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "alarm fire: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :try_start_77
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isMusicActive()Z

    move-result v1

    if-eqz v1, :cond_91

    const-string v1, "pause"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcn/workbuddy/r1client/PlayerBridge;->dispatch(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    const-string v1, "alarm fire: \u97f3\u4e50\u5728\u653e\uff0c\u5148\u6682\u505c\u97f3\u4e50"

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_88
    .catchall {:try_start_77 .. :try_end_88} :catchall_89

    goto :goto_91

    :catchall_89
    move-exception v1

    const-string v2, "fire pause music: "

    const-string v3, "R1Alarm"

    .line 0
    invoke-static {v2, v1, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    :cond_91
    :goto_91
    sput-boolean v0, Lcn/workbuddy/r1client/Alarm;->sRingOnMain:Z

    sput-boolean v0, Lcn/workbuddy/r1client/Alarm;->sWatchArmed:Z

    sget v0, Lcn/workbuddy/r1client/Alarm;->sVol:I

    const/16 v1, 0x1e

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Lcn/workbuddy/r1client/AlarmVol;->guard(I)Ljava/lang/String;

    sget-wide v0, Lcn/workbuddy/r1client/Alarm;->sRingAt:J

    sput-wide v0, Lcn/workbuddy/r1client/Alarm;->sNagAt:J

    const-string v0, "song"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/workbuddy/r1client/Alarm$4;

    invoke-direct {v1, p0}, Lcn/workbuddy/r1client/Alarm$4;-><init>(Lorg/json/JSONObject;)V

    const-string p0, "r1-alarm-play"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/workbuddy/r1client/Alarm$5;

    invoke-direct {v1}, Lcn/workbuddy/r1client/Alarm$5;-><init>()V

    const-string v2, "r1-alarm-watch"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static hasDay(Lorg/json/JSONArray;I)Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_14

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONArray;->optInt(II)I

    move-result v2

    if-ne v2, p1, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_14
    return v0
.end method

.method static hhmm(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 7

    const-string v0, "h"

    const/4 v1, 0x7

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "m"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0"

    const-string v3, ""

    const/16 v4, 0xa

    new-instance v5, Ljava/lang/StringBuilder;

    if-ge v0, v4, :cond_21

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_24

    :cond_21
    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_24
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    if-ge p0, v4, :cond_3b

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_3e

    :cond_3b
    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_3e
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 5

    const-string v0, "alarm ready: "

    const-string v1, "vol/cache init: "

    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcn/workbuddy/r1client/Alarm;->app:Landroid/content/Context;
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_6b

    :try_start_a
    invoke-static {p0}, Lcn/workbuddy/r1client/AlarmVol;->init(Landroid/content/Context;)V

    sget-object p0, Lcn/workbuddy/r1client/Alarm;->app:Landroid/content/Context;

    invoke-static {p0}, Lcn/workbuddy/r1client/AlarmCache;->init(Landroid/content/Context;)V
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_13

    goto :goto_25

    :catchall_13
    move-exception p0

    :try_start_14
    const-string v2, "R1Alarm"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_25
    sget-object p0, Lcn/workbuddy/r1client/Alarm;->LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_28
    .catchall {:try_start_14 .. :try_end_28} :catchall_6b

    :try_start_28
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->read()Lorg/json/JSONArray;

    move-result-object v1

    sput-object v1, Lcn/workbuddy/r1client/Alarm;->cache:Lorg/json/JSONArray;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcn/workbuddy/r1client/Alarm;->rebuildNext(J)V

    monitor-exit p0
    :try_end_36
    .catchall {:try_start_28 .. :try_end_36} :catchall_68

    :try_start_36
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcn/workbuddy/r1client/Alarm;->cache:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u4e2a\u95f9\u949f\uff0c\u97f3\u91cf "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lcn/workbuddy/r1client/Alarm;->sVol:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%\uff0c"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->desc()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->startScheduler()V

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->warmCacheLater()V
    :try_end_67
    .catchall {:try_start_36 .. :try_end_67} :catchall_6b

    goto :goto_73

    :catchall_68
    move-exception v0

    :try_start_69
    monitor-exit p0
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_68

    :try_start_6a
    throw v0
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_6b

    :catchall_6b
    move-exception p0

    const-string v0, "R1Alarm"

    const-string v1, "init: "

    .line 0
    invoke-static {v1, p0, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_73
    return-void
.end method

.method private static isoDow(Ljava/util/Calendar;)I
    .registers 3

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_9

    goto :goto_b

    :cond_9
    add-int/lit8 v0, p0, -0x1

    :goto_b
    return v0
.end method

.method public static json()Lorg/json/JSONObject;
    .registers 22

    const-string v1, "ok"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_7
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    :goto_1a
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_21d

    const-string v9, "artist"

    const-string v10, "title"

    const-string v11, "nextText"

    const-string v12, "k"

    const-string v13, ""

    if-ge v7, v8, :cond_c0

    :try_start_2a
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_38

    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v19, v2

    goto/16 :goto_b6

    :cond_38
    new-instance v14, Lorg/json/JSONObject;

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v15, "text"

    move-object/from16 v16, v0

    invoke-static {v8}, Lcn/workbuddy/r1client/Alarm;->repeatText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v15, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "enabled"

    const/4 v15, 0x1

    invoke-virtual {v8, v0, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5a

    invoke-static {v8, v3, v4}, Lcn/workbuddy/r1client/Alarm;->nextTs(Lorg/json/JSONObject;J)J

    move-result-wide v17
    :try_end_59
    .catchall {:try_start_2a .. :try_end_59} :catchall_21d

    goto :goto_5c

    :cond_5a
    const-wide/16 v17, -0x1

    :goto_5c
    move-object v15, v1

    move-object/from16 v19, v2

    move-wide/from16 v1, v17

    move-object/from16 v17, v15

    :try_start_63
    const-string v15, "next"

    invoke-virtual {v14, v15, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz v0, :cond_78

    const-wide/16 v20, 0x0

    cmp-long v0, v1, v20

    if-lez v0, :cond_75

    invoke-static {v1, v2, v3, v4}, Lcn/workbuddy/r1client/Alarm;->whenText(JJ)Ljava/lang/String;

    move-result-object v0

    goto :goto_7a

    :cond_75
    const-string v0, "\u2014"

    goto :goto_7a

    :cond_78
    const-string v0, "\u5df2\u505c\u7528"

    :goto_7a
    invoke-virtual {v14, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "song"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_87

    move-object v1, v13

    goto :goto_8b

    :cond_87
    invoke-virtual {v0, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_8b
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_9f

    if-eqz v0, :cond_9f

    invoke-virtual {v0, v10, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v9, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_9f
    const-string v0, "cached"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_af

    invoke-static {v1}, Lcn/workbuddy/r1client/AlarmCache;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_af

    const/4 v1, 0x1

    goto :goto_b0

    :cond_af
    const/4 v1, 0x0

    :goto_b0
    invoke-virtual {v14, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_b6
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    move-object/from16 v2, v19

    goto/16 :goto_1a

    :cond_c0
    move-object/from16 v17, v1

    move-object/from16 v19, v2

    new-instance v0, Lcn/workbuddy/r1client/Alarm$3;

    invoke-direct {v0}, Lcn/workbuddy/r1client/Alarm$3;-><init>()V

    invoke-static {v6, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v0, 0x0

    :goto_cd
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_dd

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_da
    .catchall {:try_start_63 .. :try_end_da} :catchall_21f

    add-int/lit8 v0, v0, 0x1

    goto :goto_cd

    :cond_dd
    const/4 v0, 0x1

    move-object/from16 v1, v17

    move-object/from16 v2, v19

    :try_start_e2
    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "total"

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "now"

    invoke-virtual {v2, v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "ring"

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->ringId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "ringTitle"

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->ringDesc()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "vol"

    sget v6, Lcn/workbuddy/r1client/Alarm;->sVol:I

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "alarmVol"

    const/4 v6, 0x4

    invoke-static {v6}, Lcn/workbuddy/r1client/AlarmVol;->get(I)I

    move-result v6

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "musicVol"

    const/4 v6, 0x3

    invoke-static {v6}, Lcn/workbuddy/r1client/AlarmVol;->get(I)I

    move-result v6

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "ringVolOn"

    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->isTouched()Z

    move-result v6

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "musicVolUser"

    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->userMusic()I

    move-result v6

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "ringAt"

    sget-wide v6, Lcn/workbuddy/r1client/Alarm;->sRingAt:J

    invoke-virtual {v2, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "cache"

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->count()I

    move-result v6

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "cacheDir"

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->dir()Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_14c

    move-object v6, v13

    goto :goto_154

    :cond_14c
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->dir()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    :goto_154
    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "ringLocal"

    sget-object v6, Lcn/workbuddy/r1client/Alarm;->sRingCache:Ljava/lang/String;

    if-eqz v6, :cond_15f

    const/4 v6, 0x1

    goto :goto_160

    :cond_15f
    const/4 v6, 0x0

    :goto_160
    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "ringCh"

    invoke-static {}, Lcn/workbuddy/r1client/RingPlayer;->isPlaying()Z

    move-result v6

    if-eqz v6, :cond_16e

    const-string v6, "local"

    goto :goto_16f

    :cond_16e
    move-object v6, v13

    :goto_16f
    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->list()Lorg/json/JSONArray;

    move-result-object v6

    const/4 v7, 0x0

    :goto_17c
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_19c

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_199

    invoke-virtual {v8, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_199

    invoke-virtual {v8, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_199
    add-int/lit8 v7, v7, 0x1

    goto :goto_17c

    :cond_19c
    const-string v6, "cacheKeys"

    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "cacheList"

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->list()Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->dfltSong()Lorg/json/JSONObject;

    move-result-object v0

    const-string v6, "dfltSong"

    if-nez v0, :cond_1b4

    move-object v7, v13

    goto :goto_1b8

    :cond_1b4
    invoke-virtual {v0, v10, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_1b8
    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "dfltArtist"

    if-nez v0, :cond_1c1

    move-object v7, v13

    goto :goto_1c5

    :cond_1c1
    invoke-virtual {v0, v9, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_1c5
    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "dfltK"

    if-nez v0, :cond_1ce

    move-object v0, v13

    goto :goto_1d2

    :cond_1ce
    invoke-virtual {v0, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1d2
    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "ringSong"

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->ringSongText()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0, v3, v4}, Lcn/workbuddy/r1client/Alarm;->nextUp(Lorg/json/JSONArray;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "nextId"

    if-nez v0, :cond_1ec

    move-object v4, v13

    goto :goto_1f2

    :cond_1ec
    const-string v4, "id"

    invoke-virtual {v0, v4, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_1f2
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-nez v0, :cond_1f8

    goto :goto_214

    :cond_1f8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lcn/workbuddy/r1client/Alarm;->repeatText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcn/workbuddy/r1client/Alarm;->hhmm(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    :goto_214
    invoke-virtual {v2, v11, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "list"

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_21c
    .catchall {:try_start_e2 .. :try_end_21c} :catchall_21d

    goto :goto_245

    :catchall_21d
    move-exception v0

    goto :goto_224

    :catchall_21f
    move-exception v0

    move-object/from16 v1, v17

    move-object/from16 v2, v19

    :goto_224
    const-string v3, "json: "

    const-string v4, "R1Alarm"

    .line 0
    invoke-static {v3, v0, v4}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 0
    :try_start_22c
    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "msg"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ERR "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_245
    .catchall {:try_start_22c .. :try_end_245} :catchall_245

    :catchall_245
    :goto_245
    return-object v2
.end method

.method private static list()Lorg/json/JSONArray;
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/Alarm;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcn/workbuddy/r1client/Alarm;->cache:Lorg/json/JSONArray;

    if-nez v1, :cond_d

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->read()Lorg/json/JSONArray;

    move-result-object v1

    sput-object v1, Lcn/workbuddy/r1client/Alarm;->cache:Lorg/json/JSONArray;

    :cond_d
    sget-object v1, Lcn/workbuddy/r1client/Alarm;->cache:Lorg/json/JSONArray;

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method private static listText()Ljava/lang/String;
    .registers 12

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->sortedForShow()Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_11

    const-string v0, "\u73b0\u5728\u4e00\u4e2a\u95f9\u949f\u90fd\u6ca1\u6709\u3002\u53ef\u4ee5\u8bf4\u300c\u6bcf\u5929\u65e9\u4e0a\u4e03\u70b9\u53eb\u6211\u300d\u6765\u52a0\u4e00\u4e2a"

    return-object v0

    :cond_11
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->ringId()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_1c
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v5, v7, :cond_a5

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_2a

    goto/16 :goto_a1

    :cond_2a
    const-string v8, "enabled"

    const/4 v9, 0x1

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_35

    add-int/lit8 v6, v6, 0x1

    :cond_35
    const-string v9, "\n"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v5, 0x1

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ". "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcn/workbuddy/r1client/Alarm;->repeatText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "label"

    const-string v10, ""

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_6a

    const-string v11, "\uff08"

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "\uff09"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6a
    const-string v9, "\u3000\u54cd\u94c3 "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcn/workbuddy/r1client/Alarm;->songText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v8, :cond_7e

    const-string v7, "\u3000\uff3b\u5df2\u505c\u7528\uff3d"

    :goto_7a
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a1

    :cond_7e
    const-string v8, "id"

    invoke-virtual {v7, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8d

    const-string v7, "\u3000\uff3b\u6b63\u5728\u54cd\uff3d"

    goto :goto_7a

    :cond_8d
    invoke-static {v7, v1, v2}, Lcn/workbuddy/r1client/Alarm;->nextTs(Lorg/json/JSONObject;J)J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-lez v11, :cond_a1

    const-string v9, "\u3000\u4e0b\u6b21 "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7, v8, v1, v2}, Lcn/workbuddy/r1client/Alarm;->whenText(JJ)Ljava/lang/String;

    move-result-object v7

    goto :goto_7a

    :cond_a1
    :goto_a1
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1c

    :cond_a5
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u4e00\u5171\u6709 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u4e2a\u95f9\u949f\uff0c\u5176\u4e2d "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u4e2a\u5f00\u7740\uff1a"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static maintain(J)V
    .registers 7

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->ringId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    if-nez v0, :cond_3c

    sget-wide v0, Lcn/workbuddy/r1client/Alarm;->sHoldUntil:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_23

    sget-wide v0, Lcn/workbuddy/r1client/Alarm;->sHoldUntil:J

    cmp-long v4, p0, v0

    if-gtz v4, :cond_1e

    return-void

    :cond_1e
    sput-wide v2, Lcn/workbuddy/r1client/Alarm;->sHoldUntil:J

    invoke-static {}, Lcn/workbuddy/r1client/RingPlayer;->stop()V

    :cond_23
    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->isTouched()Z

    move-result p0

    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->restore()Ljava/lang/String;

    invoke-static {}, Lcn/workbuddy/r1client/RingPlayer;->stop()V

    const/4 p1, 0x0

    sput-object p1, Lcn/workbuddy/r1client/Alarm;->sRingCache:Ljava/lang/String;

    const-string p1, ""

    sput-object p1, Lcn/workbuddy/r1client/Alarm;->sRingSong:Ljava/lang/String;

    if-eqz p0, :cond_3b

    const-string p0, "alarm maintain: \u54cd\u94c3\u7ed3\u675f\uff0c\u8fd8\u539f\u97f3\u91cf"

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_3b
    return-void

    :cond_3c
    invoke-static {}, Lcn/workbuddy/r1client/RingPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_81

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isMusicActive()Z

    move-result v0

    if-eqz v0, :cond_49

    goto :goto_81

    :cond_49
    sget-wide v0, Lcn/workbuddy/r1client/Alarm;->sNagAt:J

    sub-long v0, p0, v0

    const-wide/16 v2, 0x3a98

    cmp-long v4, v0, v2

    if-gez v4, :cond_54

    return-void

    :cond_54
    sput-wide p0, Lcn/workbuddy/r1client/Alarm;->sNagAt:J

    sget-object p0, Lcn/workbuddy/r1client/Alarm;->sRingCache:Ljava/lang/String;

    if-eqz p0, :cond_71

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_71

    invoke-static {p0}, Lcn/workbuddy/r1client/RingPlayer;->play(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_71

    const-string p0, "alarm maintain: \u72ec\u7acb\u901a\u9053\u65ad\u4e86\uff0c\u91cd\u65b0\u8d77\u64ad"

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_71
    const-string p0, "alarm maintain: \u6b4c\u64ad\u5b8c\u4e86\u4f46\u95f9\u949f\u8fd8\u5f00\u7740\uff0c\u7eed\u64ad\u4e00\u9996"

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->randomAnyPool()Z

    move-result p0

    if-nez p0, :cond_81

    const-string p0, "re-nag"

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->playAnyCached(Ljava/lang/String;)Z

    :cond_81
    :goto_81
    return-void
.end method

.method public static mcp(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 4

    const-string v0, "ERR unknown alarm op: "

    if-nez p0, :cond_7

    :try_start_4
    const-string p0, "ERR \u7f3a op"

    return-object p0

    :cond_7
    const-string v1, "add"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-static {p1}, Lcn/workbuddy/r1client/Alarm;->add(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_14
    const-string v1, "list"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->listText()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_21
    const-string v1, "toggle"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-static {p1}, Lcn/workbuddy/r1client/Alarm;->toggle(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2e
    const-string v1, "del"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-static {p1}, Lcn/workbuddy/r1client/Alarm;->del(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3b
    const-string v1, "dismiss"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    invoke-static {p1}, Lcn/workbuddy/r1client/Alarm;->dismiss(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_48
    const-string v1, "song"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_55

    invoke-static {p1}, Lcn/workbuddy/r1client/Alarm;->setSong(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_55
    const-string v1, "test"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_62

    invoke-static {p1}, Lcn/workbuddy/r1client/Alarm;->test(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_62
    const-string v1, "vol"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-static {p1}, Lcn/workbuddy/r1client/Alarm;->vol(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6f
    const-string v1, "cache"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7c

    invoke-static {p1}, Lcn/workbuddy/r1client/Alarm;->cacheOp(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7c
    const-string v1, "dflt"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_89

    invoke-static {p1}, Lcn/workbuddy/r1client/Alarm;->dfltOp(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_89
    const-string v1, "ring"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_96

    invoke-static {p1}, Lcn/workbuddy/r1client/Alarm;->ringOp(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_96
    const-string p1, "yield"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a3

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->yieldOp()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a3
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_a7
    .catchall {:try_start_4 .. :try_end_a7} :catchall_a8

    return-object p0

    :catchall_a8
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mcp "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "R1Alarm"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "ERR "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static nextTs(Lorg/json/JSONObject;J)J
    .registers 25

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    const-string v3, "daily"

    const-wide/16 v4, -0x1

    :try_start_8
    const-string v6, "repeat"

    invoke-virtual {v0, v6, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "h"

    const/4 v8, 0x7

    invoke-virtual {v0, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    const-string v9, "m"

    const/4 v10, 0x0

    invoke-virtual {v0, v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    const-string v11, "last"

    const-wide/16 v12, 0x0

    invoke-virtual {v0, v11, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    const-string v11, "once"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-wide/32 v16, 0xea60

    if-eqz v11, :cond_4b

    const-string v3, "at"

    invoke-virtual {v0, v3, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    cmp-long v0, v6, v12

    if-gtz v0, :cond_3a

    return-wide v4

    :cond_3a
    cmp-long v0, v6, v1

    if-lez v0, :cond_3f

    return-wide v6

    :cond_3f
    cmp-long v0, v6, v14

    if-lez v0, :cond_4a

    sub-long v0, v1, v6

    cmp-long v2, v0, v16

    if-gtz v2, :cond_4a

    return-wide v6

    :cond_4a
    return-wide v4

    :cond_4b
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v11

    invoke-virtual {v11, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_56
    .catchall {:try_start_8 .. :try_end_56} :catchall_11a

    const/4 v6, 0x1

    const/4 v12, 0x6

    const/16 v13, 0xe

    const/16 v4, 0xd

    const/16 v5, 0xc

    const/16 v8, 0xb

    if-eqz v3, :cond_8d

    :try_start_62
    invoke-virtual {v11, v8, v7}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11, v5, v9}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11, v4, v10}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11, v13, v10}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-gtz v0, :cond_88

    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    cmp-long v0, v3, v14

    if-lez v0, :cond_85

    sub-long v0, v1, v3

    cmp-long v2, v0, v16

    if-gtz v2, :cond_85

    return-wide v3

    :cond_85
    invoke-virtual {v11, v12, v6}, Ljava/util/Calendar;->add(II)V

    :cond_88
    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    return-wide v0

    :cond_8d
    const-string v3, "days"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_ec

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_9c

    goto :goto_ec

    :cond_9c
    const/4 v3, 0x0

    :goto_9d
    const/4 v6, 0x7

    if-gt v3, v6, :cond_e9

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v11

    invoke-virtual {v11, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v11, v12, v3}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v11, v8, v7}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11, v5, v9}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11, v4, v10}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11, v13, v10}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v18

    cmp-long v20, v18, v1

    if-gtz v20, :cond_d7

    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v18

    invoke-static {v11}, Lcn/workbuddy/r1client/Alarm;->isoDow(Ljava/util/Calendar;)I

    move-result v11

    invoke-static {v0, v11}, Lcn/workbuddy/r1client/Alarm;->hasDay(Lorg/json/JSONArray;I)Z

    move-result v11

    if-eqz v11, :cond_e6

    cmp-long v11, v18, v14

    if-lez v11, :cond_e6

    sub-long v20, v1, v18

    cmp-long v11, v20, v16

    if-gtz v11, :cond_e6

    return-wide v18

    :cond_d7
    invoke-static {v11}, Lcn/workbuddy/r1client/Alarm;->isoDow(Ljava/util/Calendar;)I

    move-result v6

    invoke-static {v0, v6}, Lcn/workbuddy/r1client/Alarm;->hasDay(Lorg/json/JSONArray;I)Z

    move-result v6

    if-eqz v6, :cond_e6

    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    return-wide v0

    :cond_e6
    add-int/lit8 v3, v3, 0x1

    goto :goto_9d

    :cond_e9
    const-wide/16 v0, -0x1

    return-wide v0

    :cond_ec
    :goto_ec
    invoke-virtual {v11, v8, v7}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11, v5, v9}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11, v4, v10}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11, v13, v10}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-gtz v0, :cond_112

    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    cmp-long v0, v3, v14

    if-lez v0, :cond_10f

    sub-long v0, v1, v3

    cmp-long v2, v0, v16

    if-gtz v2, :cond_10f

    return-wide v3

    :cond_10f
    invoke-virtual {v11, v12, v6}, Ljava/util/Calendar;->add(II)V

    :cond_112
    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0
    :try_end_116
    .catchall {:try_start_62 .. :try_end_116} :catchall_117

    return-wide v0

    :catchall_117
    const-wide/16 v0, -0x1

    goto :goto_11b

    :catchall_11a
    move-wide v0, v4

    :goto_11b
    return-wide v0
.end method

.method private static nextUp(Lorg/json/JSONArray;J)Lorg/json/JSONObject;
    .registers 13

    const/4 v0, 0x0

    const-wide v1, 0x7fffffffffffffffL

    const/4 v3, 0x0

    :goto_7
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_31

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_2e

    const-string v5, "enabled"

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_1d

    goto :goto_2e

    :cond_1d
    invoke-static {v4, p1, p2}, Lcn/workbuddy/r1client/Alarm;->nextTs(Lorg/json/JSONObject;J)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-gtz v9, :cond_28

    goto :goto_2e

    :cond_28
    cmp-long v7, v5, v1

    if-gez v7, :cond_2e

    move-object v0, v4

    move-wide v1, v5

    :cond_2e
    :goto_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_31
    return-object v0
.end method

.method private static normRepeat(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "daily"

    if-eqz p0, :cond_77

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_77

    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "once"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_76

    const-string v2, "one"

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_76

    const-string v2, "\u4e00\u6b21"

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_76

    const-string v2, "\u660e\u5929"

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_76

    const-string v2, "\u5355\u6b21"

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_3c

    goto :goto_76

    :cond_3c
    const-string v1, "week"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_73

    const-string v1, "\u5468"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_73

    const-string v1, "\u661f\u671f"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_73

    const-string v1, "\u6bcf\u661f\u671f"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_5d

    goto :goto_73

    :cond_5d
    const-string v1, "day"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_72

    const-string v1, "\u6bcf\u5929"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_72

    const-string v1, "\u6bcf\u65e5"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    :cond_72
    return-object v0

    :cond_73
    :goto_73
    const-string p0, "weekly"

    return-object p0

    :cond_76
    :goto_76
    return-object v1

    :cond_77
    :goto_77
    return-object v0
.end method

.method private static onceAt(Lorg/json/JSONObject;II)J
    .registers 9

    const-string v0, "-"

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    const-string v2, "date"

    invoke-static {p0, v2}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_4d

    :try_start_14
    const-string v2, "/"

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "."

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_4d

    aget-object v0, p0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v3, v0}, Ljava/util/Calendar;->set(II)V

    aget-object v0, p0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v0, v3

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Ljava/util/Calendar;->set(II)V

    aget-object p0, p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const/4 v0, 0x5

    invoke-virtual {v1, v0, p0}, Ljava/util/Calendar;->set(II)V
    :try_end_4a
    .catchall {:try_start_14 .. :try_end_4a} :catchall_4c

    const/4 p0, 0x1

    goto :goto_4e

    :catchall_4c
    nop

    :cond_4d
    const/4 p0, 0x0

    :goto_4e
    const/16 v0, 0xb

    invoke-virtual {v1, v0, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xc

    invoke-virtual {v1, p1, p2}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xd

    invoke-virtual {v1, p1, v4}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xe

    invoke-virtual {v1, p1, v4}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v0, p1, v4

    if-gtz v0, :cond_7b

    if-eqz p0, :cond_73

    const-wide/16 p0, -0x1

    return-wide p0

    :cond_73
    const/4 p0, 0x6

    invoke-virtual {v1, p0, v3}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    :cond_7b
    return-wide p1
.end method

.method static parseDays(Ljava/lang/Object;)Lorg/json/JSONArray;
    .registers 6

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    instance-of v0, p0, Lorg/json/JSONArray;

    if-eqz v0, :cond_2c

    check-cast p0, Lorg/json/JSONArray;

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_11
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_27

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONArray;->optInt(II)I

    move-result v3

    const/4 v4, 0x1

    if-lt v3, v4, :cond_24

    const/4 v4, 0x7

    if-gt v3, v4, :cond_24

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_27
    invoke-static {v0}, Lcn/workbuddy/r1client/Alarm;->sortUniq(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0

    :cond_2c
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->parseDaysText(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method static parseDaysText(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 12

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_13

    return-object v0

    :cond_13
    const-string v0, "\u5de5\u4f5c\u65e5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ltz v0, :cond_22

    const/4 p0, 0x5

    invoke-static {v1, p0}, Lcn/workbuddy/r1client/Alarm;->rangeOf(II)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0

    :cond_22
    const-string v0, "\u5468\u672b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x7

    if-ltz v0, :cond_31

    const/4 p0, 0x6

    invoke-static {p0, v2}, Lcn/workbuddy/r1client/Alarm;->rangeOf(II)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0

    :cond_31
    const-string v0, "\u6bcf\u5929"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_18c

    const-string v0, "\u5929\u5929"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_18c

    const-string v0, "daily"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_4b

    goto/16 :goto_18c

    :cond_4b
    const-string v0, "monday"

    const-string v3, "1"

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "tuesday"

    const-string v4, "2"

    invoke-virtual {p0, v0, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "wednesday"

    const-string v5, "3"

    invoke-virtual {p0, v0, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "thursday"

    const-string v6, "4"

    invoke-virtual {p0, v0, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "friday"

    const-string v7, "5"

    invoke-virtual {p0, v0, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "saturday"

    const-string v8, "6"

    invoke-virtual {p0, v0, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "sunday"

    const-string v9, "7"

    invoke-virtual {p0, v0, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "mon"

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "tue"

    invoke-virtual {p0, v0, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "wed"

    invoke-virtual {p0, v0, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "thu"

    invoke-virtual {p0, v0, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "fri"

    invoke-virtual {p0, v0, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "sat"

    invoke-virtual {p0, v0, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "sun"

    invoke-virtual {p0, v0, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u661f\u671f"

    const-string v10, ""

    invoke-virtual {p0, v0, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u793c\u62dc"

    invoke-virtual {p0, v0, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u5468"

    invoke-virtual {p0, v0, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u4e00"

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u4e8c"

    invoke-virtual {p0, v0, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u4e09"

    invoke-virtual {p0, v0, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u56db"

    invoke-virtual {p0, v0, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u4e94"

    invoke-virtual {p0, v0, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u516d"

    invoke-virtual {p0, v0, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u65e5"

    invoke-virtual {p0, v0, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u5929"

    invoke-virtual {p0, v0, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u5230"

    const-string v3, "-"

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u81f3"

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "~"

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\uff0d"

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u3001"

    const-string v3, ","

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\uff0c"

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u548c"

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const-string v3, "[,;]+"

    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_132
    array-length v5, p0

    if-ge v4, v5, :cond_187

    aget-object v5, p0, v4

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_142

    goto :goto_184

    :cond_142
    const/16 v6, 0x2d

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-lez v6, :cond_179

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v1

    if-ge v6, v7, :cond_179

    :try_start_151
    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-lt v7, v1, :cond_184

    if-gt v5, v2, :cond_184

    if-gt v7, v5, :cond_184

    :goto_171
    if-gt v7, v5, :cond_184

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    add-int/lit8 v7, v7, 0x1

    goto :goto_171

    :cond_179
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-lt v5, v1, :cond_184

    if-gt v5, v2, :cond_184

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;
    :try_end_184
    .catchall {:try_start_151 .. :try_end_184} :catchall_184

    :catchall_184
    :cond_184
    :goto_184
    add-int/lit8 v4, v4, 0x1

    goto :goto_132

    :cond_187
    invoke-static {v0}, Lcn/workbuddy/r1client/Alarm;->sortUniq(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0

    :cond_18c
    :goto_18c
    invoke-static {v1, v2}, Lcn/workbuddy/r1client/Alarm;->rangeOf(II)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method private static parseHm(Ljava/lang/String;)[I
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\uff1a"

    const-string v2, ":"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u70b9"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u65f6"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u5206"

    const-string v3, ""

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u534a"

    const-string v3, "30"

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3c

    const-string v1, "0"

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_3c
    const/16 v1, 0x3a

    :try_start_3e
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/16 v2, 0x17

    const/4 v3, 0x0

    if-gez v1, :cond_54

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_53

    if-gt p0, v2, :cond_53

    filled-new-array {p0, v3}, [I

    move-result-object v0

    :cond_53
    return-object v0

    :cond_54
    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-ltz v3, :cond_7e

    if-gt v3, v2, :cond_7e

    if-ltz p0, :cond_7e

    const/16 v1, 0x3b

    if-le p0, v1, :cond_79

    goto :goto_7e

    :cond_79
    filled-new-array {v3, p0}, [I

    move-result-object p0
    :try_end_7d
    .catchall {:try_start_3e .. :try_end_7d} :catchall_7e

    return-object p0

    :catchall_7e
    :cond_7e
    :goto_7e
    return-object v0
.end method

.method private static pick(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 10

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_c

    return-object v2

    :cond_c
    const/4 v1, 0x0

    if-nez p0, :cond_11

    const/4 v3, 0x0

    goto :goto_17

    :cond_11
    const-string v3, "index"

    invoke-virtual {p0, v3, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    :goto_17
    if-gtz v3, :cond_23

    if-nez p0, :cond_1d

    const/4 v3, 0x0

    goto :goto_23

    :cond_1d
    const-string v3, "i"

    invoke-virtual {p0, v3, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    :cond_23
    :goto_23
    const-string v4, "id"

    invoke-static {p0, v4}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "next"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcn/workbuddy/r1client/Alarm;->nextUp(Lorg/json/JSONArray;J)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_3a
    const/4 v6, 0x1

    if-lt v3, v6, :cond_4f

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-gt v3, v7, :cond_4f

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->sortedForShow()Lorg/json/JSONArray;

    move-result-object v7

    sub-int/2addr v3, v6

    invoke-virtual {v7, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_4f

    return-object v3

    :cond_4f
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_72

    const/4 v3, 0x0

    :goto_56
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v3, v7, :cond_72

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_6f

    const-string v8, ""

    invoke-virtual {v7, v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6f

    return-object v7

    :cond_6f
    add-int/lit8 v3, v3, 0x1

    goto :goto_56

    :cond_72
    const/4 v3, -0x1

    if-nez p0, :cond_77

    const/4 v4, -0x1

    goto :goto_7d

    :cond_77
    const-string v4, "hour"

    invoke-virtual {p0, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    :goto_7d
    if-nez p0, :cond_81

    const/4 v5, -0x1

    goto :goto_87

    :cond_81
    const-string v5, "minute"

    invoke-virtual {p0, v5, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    :goto_87
    const-string v7, "time"

    invoke-static {p0, v7}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_9d

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->parseHm(Ljava/lang/String;)[I

    move-result-object p0

    if-eqz p0, :cond_9d

    aget v4, p0, v1

    aget v5, p0, v6

    :cond_9d
    if-ltz v4, :cond_c2

    const/4 p0, 0x0

    :goto_a0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge p0, v7, :cond_c2

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_bf

    const-string v8, "h"

    invoke-virtual {v7, v8, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    if-ne v8, v4, :cond_bf

    if-ltz v5, :cond_be

    const-string v8, "m"

    invoke-virtual {v7, v8, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    if-ne v8, v5, :cond_bf

    :cond_be
    return-object v7

    :cond_bf
    add-int/lit8 p0, p0, 0x1

    goto :goto_a0

    :cond_c2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-ne p0, v6, :cond_cd

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_cd
    return-object v2
.end method

.method private static playAnyCached(Ljava/lang/String;)Z
    .registers 11

    const-string v0, "title"

    const-string v1, ""

    const/4 v2, 0x0

    :try_start_5
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->list()Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-nez v4, :cond_10

    return v2

    :cond_10
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v5

    int-to-double v7, v4

    mul-double v5, v5, v7

    double-to-int v5, v5

    const/4 v6, 0x0

    :goto_19
    if-ge v6, v4, :cond_69

    add-int v7, v5, v6

    rem-int/2addr v7, v4

    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_25

    goto :goto_5e

    :cond_25
    const-string v8, "k"

    invoke-virtual {v7, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcn/workbuddy/r1client/AlarmCache;->fileOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_32

    goto :goto_5e

    :cond_32
    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcn/workbuddy/r1client/Alarm;->playByRing(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5e

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "alarm play("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ") \u672c\u5730\u94c3\u58f0 "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_5c
    .catchall {:try_start_5 .. :try_end_5c} :catchall_61

    const/4 p0, 0x1

    return p0

    :cond_5e
    :goto_5e
    add-int/lit8 v6, v6, 0x1

    goto :goto_19

    :catchall_61
    move-exception p0

    const-string v0, "playAnyCached: "

    const-string v1, "R1Alarm"

    .line 0
    invoke-static {v0, p0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_69
    return v2
.end method

.method private static playByRing(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    const-string v0, "R1Alarm"

    const-string v1, "alarm play(cached-fallback) "

    const/4 v2, 0x0

    if-eqz p0, :cond_81

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_e

    goto :goto_81

    :cond_e
    :try_start_e
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isMusicActive()Z

    move-result v3

    if-eqz v3, :cond_21

    const-string v3, "pause"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcn/workbuddy/r1client/PlayerBridge;->dispatch(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    :try_end_1a
    .catchall {:try_start_e .. :try_end_1a} :catchall_1b

    goto :goto_21

    :catchall_1b
    move-exception v3

    const-string v4, "playByRing pause: "

    .line 0
    invoke-static {v4, v3, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    :cond_21
    :goto_21
    invoke-static {p0}, Lcn/workbuddy/r1client/RingPlayer;->play(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_3e

    sput-object p0, Lcn/workbuddy/r1client/Alarm;->sRingCache:Ljava/lang/String;

    sput-object p1, Lcn/workbuddy/r1client/Alarm;->sRingSong:Ljava/lang/String;

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "alarm play(ring-ch) "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return v4

    :cond_3e
    :try_start_3e
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "f"

    invoke-virtual {v3, v5, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "title"

    invoke-virtual {v3, v5, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "play_local"

    invoke-static {v5, v3}, Lcn/workbuddy/r1client/PlayerBridge;->dispatch(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    if-eqz v3, :cond_81

    const-string v1, "OK"

    invoke-virtual {v3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_81

    sput-object p0, Lcn/workbuddy/r1client/Alarm;->sRingCache:Ljava/lang/String;

    sput-object p1, Lcn/workbuddy/r1client/Alarm;->sRingSong:Ljava/lang/String;

    sput-boolean v4, Lcn/workbuddy/r1client/Alarm;->sRingOnMain:Z
    :try_end_7a
    .catchall {:try_start_3e .. :try_end_7a} :catchall_7b

    return v4

    :catchall_7b
    move-exception p0

    const-string p1, "playByRing fallback: "

    .line 0
    invoke-static {p1, p0, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_81
    :goto_81
    return v2
.end method

.method private static playRandomCached()Z
    .registers 10

    const-string v0, "title"

    const-string v1, ""

    const/4 v2, 0x0

    :try_start_5
    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->list()Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-nez v4, :cond_10

    return v2

    :cond_10
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v5

    int-to-double v7, v4

    mul-double v5, v5, v7

    double-to-int v5, v5

    const/4 v6, 0x0

    :goto_19
    if-ge v6, v4, :cond_61

    add-int v7, v5, v6

    rem-int/2addr v7, v4

    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_25

    goto :goto_56

    :cond_25
    const-string v8, "k"

    invoke-virtual {v7, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcn/workbuddy/r1client/AlarmCache;->fileOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_32

    goto :goto_56

    :cond_32
    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcn/workbuddy/r1client/Alarm;->playByRing(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_56

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "alarm play(rand-cached) "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_54
    .catchall {:try_start_5 .. :try_end_54} :catchall_59

    const/4 v0, 0x1

    return v0

    :cond_56
    :goto_56
    add-int/lit8 v6, v6, 0x1

    goto :goto_19

    :catchall_59
    move-exception v0

    const-string v1, "playRandomCached: "

    const-string v3, "R1Alarm"

    .line 0
    invoke-static {v1, v0, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_61
    return v2
.end method

.method private static playRandomFav()Ljava/lang/String;
    .registers 11

    const-string v0, "artist"

    const-string v1, "k"

    const-string v2, "title"

    const-string v3, ""

    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_8b

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-nez v6, :cond_17

    goto/16 :goto_8b

    :cond_17
    const/4 v6, 0x0

    :goto_18
    const/4 v7, 0x5

    if-ge v6, v7, :cond_8b

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v7

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v9

    int-to-double v9, v9

    mul-double v7, v7, v9

    double-to-int v7, v7

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_2e

    goto :goto_88

    :cond_2e
    :try_start_2e
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v7, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_40

    invoke-virtual {v8, v1, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_40
    invoke-virtual {v7, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v2, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v7, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v9, "play_fav_one"

    invoke-static {v9, v8}, Lcn/workbuddy/r1client/PlayerBridge;->dispatch(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "alarm play(rand-fav) "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " -> "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_74
    .catchall {:try_start_2e .. :try_end_74} :catchall_75

    goto :goto_7d

    :catchall_75
    move-exception v7

    const-string v8, "playRandomFav: "

    const-string v9, "R1Alarm"

    .line 0
    invoke-static {v8, v7, v9}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_7d
    if-eqz v5, :cond_88

    const-string v7, "OK"

    .line 0
    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_88

    return-object v5

    :cond_88
    :goto_88
    add-int/lit8 v6, v6, 0x1

    goto :goto_18

    :cond_8b
    :goto_8b
    return-object v5
.end method

.method private static playRandomLocal()Ljava/lang/String;
    .registers 4

    const-string v0, "alarm play(rand-local) -> "

    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "count"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "random"

    invoke-static {v2, v1}, Lcn/workbuddy/r1client/PlayerBridge;->dispatch(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_22
    .catchall {:try_start_2 .. :try_end_22} :catchall_23

    return-object v1

    :catchall_23
    move-exception v0

    const-string v1, "playRandomLocal: "

    const-string v2, "R1Alarm"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static playRandomOnline()Ljava/lang/String;
    .registers 4

    const-string v0, "alarm play(rand-online) -> "

    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "count"

    const/4 v3, 0x3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "random_online"

    invoke-static {v2, v1}, Lcn/workbuddy/r1client/PlayerBridge;->dispatch(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_22
    .catchall {:try_start_2 .. :try_end_22} :catchall_23

    return-object v1

    :catchall_23
    move-exception v0

    const-string v1, "playRandomOnline: "

    const-string v2, "R1Alarm"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static playRing(Lorg/json/JSONObject;)V
    .registers 11

    const-string v0, "alarm play(fixed) "

    const/4 v1, 0x0

    sput-boolean v1, Lcn/workbuddy/r1client/Alarm;->sRingOnMain:Z

    const-string v2, "artist"

    const-string v3, "title"

    const-string v4, "k"

    const-string v5, ""

    if-eqz p0, :cond_2c

    :try_start_f
    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_2f

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_2f

    invoke-static {v7, v8}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_2f

    :cond_2c
    move-object v6, v5

    move-object v7, v6

    move-object v8, v7

    :cond_2f
    :goto_2f
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_40

    invoke-static {v6}, Lcn/workbuddy/r1client/AlarmCache;->fileOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_40

    invoke-static {v9, v7}, Lcn/workbuddy/r1client/Alarm;->playByRing(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    goto :goto_41

    :cond_40
    const/4 v9, 0x0

    :goto_41
    if-nez v9, :cond_a9

    if-eqz p0, :cond_a9

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result p0

    if-gtz p0, :cond_51

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_a9

    :cond_51
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_5f

    invoke-virtual {p0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5f
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_6b

    invoke-virtual {p0, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_6b
    const-string v2, "play_fav_one"

    invoke-static {v2, p0}, Lcn/workbuddy/r1client/PlayerBridge;->dispatch(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    if-eqz p0, :cond_93

    const-string v0, "OK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_93

    const/4 v1, 0x1

    :cond_93
    if-eqz v1, :cond_97

    sput-object v7, Lcn/workbuddy/r1client/Alarm;->sRingSong:Ljava/lang/String;

    :cond_97
    if-eqz v1, :cond_a8

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_a8

    invoke-static {v6}, Lcn/workbuddy/r1client/AlarmCache;->has(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_a8

    invoke-static {v6, v7, v8}, Lcn/workbuddy/r1client/Alarm;->cacheSongAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_a8
    move v9, v1

    :cond_a9
    if-nez v9, :cond_ba

    const/4 p0, 0x0

    sput-object p0, Lcn/workbuddy/r1client/Alarm;->sRingCache:Ljava/lang/String;

    sput-object v5, Lcn/workbuddy/r1client/Alarm;->sRingSong:Ljava/lang/String;

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->playRandomCached()Z

    move-result v9

    if-nez v9, :cond_ba

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->randomAnyPool()Z

    move-result v9

    :cond_ba
    if-nez v9, :cond_c2

    const-string p0, "ring-fallback"

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->playAnyCached(Ljava/lang/String;)Z

    move-result v9

    :cond_c2
    if-nez v9, :cond_ef

    const-string p0, "alarm play: \u6240\u6709\u97f3\u4e50\u6765\u6e90\u90fd\u5931\u8d25\uff08\u542b\u672c\u5730\u7f13\u5b58\uff09\uff0c\u8fd9\u6b21\u771f\u7684\u6ca1\u58f0"

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_c9
    .catchall {:try_start_f .. :try_end_c9} :catchall_ca

    goto :goto_ef

    :catchall_ca
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "playRing: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "R1Alarm"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "alarm play FAILED: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_ef
    :goto_ef
    return-void
.end method

.method private static randomAnyPool()Z
    .registers 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    const/4 v3, 0x0

    :goto_21
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_53

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-nez v4, :cond_38

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->playRandomFav()Ljava/lang/String;

    move-result-object v4

    goto :goto_43

    :cond_38
    if-ne v4, v2, :cond_3f

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->playRandomOnline()Ljava/lang/String;

    move-result-object v4

    goto :goto_43

    :cond_3f
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->playRandomLocal()Ljava/lang/String;

    move-result-object v4

    :goto_43
    if-eqz v4, :cond_50

    const-string v5, "OK"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_50

    sput-boolean v2, Lcn/workbuddy/r1client/Alarm;->sRingOnMain:Z

    return v2

    :cond_50
    add-int/lit8 v3, v3, 0x1

    goto :goto_21

    :cond_53
    return v1
.end method

.method private static rangeOf(II)Lorg/json/JSONArray;
    .registers 3

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :goto_5
    if-gt p0, p1, :cond_d

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    add-int/lit8 p0, p0, 0x1

    goto :goto_5

    :cond_d
    return-object v0
.end method

.method private static read()Lorg/json/JSONArray;
    .registers 8

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :try_start_5
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->file()Ljava/io/File;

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
    .catchall {:try_start_5 .. :try_end_1a} :catchall_74

    const/16 v3, 0x1000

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
    .catchall {:try_start_1c .. :try_end_2f} :catchall_6f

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

    if-eqz v1, :cond_45

    move-object v0, v1

    :cond_45
    const-string v1, "dflt"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_5b

    const-string v3, "title"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_5c

    :cond_5b
    const/4 v1, 0x0

    :cond_5c
    sput-object v1, Lcn/workbuddy/r1client/Alarm;->sDflt:Lorg/json/JSONObject;

    const-string v1, "vol"

    const/4 v3, -0x1

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_7c

    const/16 v2, 0x64

    if-gt v1, v2, :cond_7c

    sput v1, Lcn/workbuddy/r1client/Alarm;->sVol:I

    goto :goto_7c

    :catchall_6f
    move-exception v1

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    throw v1
    :try_end_74
    .catchall {:try_start_30 .. :try_end_74} :catchall_74

    :catchall_74
    move-exception v1

    const-string v2, "read: "

    const-string v3, "R1Alarm"

    .line 0
    invoke-static {v2, v1, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_7c
    :goto_7c
    return-object v0
.end method

.method private static rebuildNext(J)V
    .registers 9

    sget-object v0, Lcn/workbuddy/r1client/Alarm;->sNext:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    :goto_a
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2f

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_17

    goto :goto_2c

    :cond_17
    sget-object v3, Lcn/workbuddy/r1client/Alarm;->sNext:Ljava/util/Map;

    const-string v4, "id"

    const-string v5, ""

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, p0, p1}, Lcn/workbuddy/r1client/Alarm;->nextTs(Lorg/json/JSONObject;J)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_2f
    return-void
.end method

.method static repeatText(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 11

    const-string v0, "repeat"

    const-string v1, "daily"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "once"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, " "

    const/4 v3, 0x1

    if-eqz v1, :cond_63

    const-string v0, "at"

    const-wide/16 v4, 0x0

    invoke-virtual {p0, v0, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-string v6, "\u4ec5\u4e00\u6b21 "

    cmp-long v7, v0, v4

    if-gtz v7, :cond_32

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->hhmm(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_32
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x2

    invoke-virtual {v4, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x5

    invoke-virtual {v4, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->hhmm(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_63
    const-string v1, "weekly"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "\u6bcf\u5929 "

    if-eqz v0, :cond_110

    const-string v0, "days"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_ff

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-nez v4, :cond_7d

    goto/16 :goto_ff

    :cond_7d
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x7

    if-ne v4, v5, :cond_95

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->hhmm(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_95
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_9c
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_c2

    invoke-virtual {v0, v7, v6}, Lorg/json/JSONArray;->optInt(II)I

    move-result v8

    if-lt v8, v3, :cond_bf

    if-le v8, v5, :cond_ab

    goto :goto_bf

    :cond_ab
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_b6

    const-string v9, "\u3001"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b6
    sget-object v9, Lcn/workbuddy/r1client/Alarm;->WK:[Ljava/lang/String;

    add-int/lit8 v8, v8, -0x1

    aget-object v8, v9, v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_bf
    :goto_bf
    add-int/lit8 v7, v7, 0x1

    goto :goto_9c

    :cond_c2
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_dd

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->hhmm(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_dd
    invoke-static {v0}, Lcn/workbuddy/r1client/Alarm;->compactDays(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_ed

    move-object v3, v0

    :cond_ed
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->hhmm(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_ff
    :goto_ff
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->hhmm(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->hhmm(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ringDesc()Ljava/lang/String;
    .registers 6

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->ringId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_d

    return-object v1

    :cond_d
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v0

    const/4 v2, 0x0

    :goto_12
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_66

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_63

    sget-object v4, Lcn/workbuddy/r1client/Alarm;->sRingId:Ljava/lang/String;

    const-string v5, "id"

    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_63

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Lcn/workbuddy/r1client/Alarm;->hhmm(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "label"

    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_5b

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\uff08"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff09"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_5b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_63
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_66
    return-object v1
.end method

.method public static ringId()Ljava/lang/String;
    .registers 6

    sget-object v0, Lcn/workbuddy/r1client/Alarm;->sRingId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_b

    return-object v1

    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lcn/workbuddy/r1client/Alarm;->sRingAt:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x927c0

    cmp-long v0, v2, v4

    if-lez v0, :cond_1c

    sput-object v1, Lcn/workbuddy/r1client/Alarm;->sRingId:Ljava/lang/String;

    return-object v1

    :cond_1c
    sget-object v0, Lcn/workbuddy/r1client/Alarm;->sRingId:Ljava/lang/String;

    return-object v0
.end method

.method private static ringOp(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 3

    const-string v0, "act"

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "stop"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-static {}, Lcn/workbuddy/r1client/RingPlayer;->stop()V

    const-string p0, "OK \u72ec\u7acb\u94c3\u58f0\u901a\u9053\u5df2\u505c"

    return-object p0

    :cond_14
    const-string v1, "status"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "OK playing="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/RingPlayer;->isPlaying()Z

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " file="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/RingPlayer;->currentFile()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3b
    const-string v0, "f"

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_62

    invoke-static {}, Lcn/workbuddy/r1client/AlarmCache;->list()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_62

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "k"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/AlarmCache;->fileOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_62
    if-eqz p0, :cond_97

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_6b

    goto :goto_97

    :cond_6b
    invoke-static {p0}, Lcn/workbuddy/r1client/RingPlayer;->play(Ljava/lang/String;)Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_79

    const-string v0, "OK \u72ec\u7acb\u901a\u9053\u8d77\u64ad "

    goto :goto_7b

    :cond_79
    const-string v0, "ERR \u72ec\u7acb\u901a\u9053\u8d77\u4e0d\u6765 "

    :goto_7b
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff08playing="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/RingPlayer;->isPlaying()Z

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "\uff09"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_97
    :goto_97
    const-string p0, "ERR \u6ca1\u6709\u53ef\u7528\u7684\u672c\u5730\u94c3\u58f0\u6587\u4ef6\uff08\u5148\u8bbe\u4e00\u9996\u94c3\u58f0\u8ba9\u5b83\u7f13\u5b58\u4e0b\u6765\uff09"

    return-object p0
.end method

.method private static ringSongText()Ljava/lang/String;
    .registers 6

    sget-object v0, Lcn/workbuddy/r1client/Alarm;->sRingSong:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b

    sget-object v0, Lcn/workbuddy/r1client/Alarm;->sRingSong:Ljava/lang/String;

    return-object v0

    :cond_b
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->ringId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_18

    return-object v1

    :cond_18
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v0

    const/4 v2, 0x0

    :goto_1d
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_4b

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_48

    sget-object v4, Lcn/workbuddy/r1client/Alarm;->sRingId:Ljava/lang/String;

    const-string v5, "id"

    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_38

    goto :goto_48

    :cond_38
    const-string v0, "song"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_41

    goto :goto_47

    :cond_41
    const-string v2, "title"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_47
    return-object v1

    :cond_48
    :goto_48
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    :cond_4b
    return-object v1
.end method

.method private static save()V
    .registers 4

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "list"

    sget-object v2, Lcn/workbuddy/r1client/Alarm;->cache:Lorg/json/JSONArray;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "vol"

    sget v2, Lcn/workbuddy/r1client/Alarm;->sVol:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    sget-object v1, Lcn/workbuddy/r1client/Alarm;->sDflt:Lorg/json/JSONObject;

    if-eqz v1, :cond_1c

    const-string v2, "dflt"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1c
    const-string v1, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->file()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_47

    :try_start_2e
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_3e
    .catchall {:try_start_2e .. :try_end_3e} :catchall_42

    :try_start_3e
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    goto :goto_4f

    :catchall_42
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    throw v0
    :try_end_47
    .catchall {:try_start_3e .. :try_end_47} :catchall_47

    :catchall_47
    move-exception v0

    const-string v1, "save: "

    const-string v2, "R1Alarm"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_4f
    return-void
.end method

.method private static setDflt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    sget-object v0, Lcn/workbuddy/r1client/Alarm;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_33

    :try_start_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_c

    goto :goto_33

    :cond_c
    if-eqz p0, :cond_14

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_18

    :cond_14
    invoke-static {p1, p2}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_18
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "k"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "title"

    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "artist"

    if-nez p2, :cond_2d

    const-string p2, ""

    :cond_2d
    invoke-virtual {v1, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sput-object v1, Lcn/workbuddy/r1client/Alarm;->sDflt:Lorg/json/JSONObject;

    goto :goto_3c

    :cond_33
    :goto_33
    sget-object p0, Lcn/workbuddy/r1client/Alarm;->sDflt:Lorg/json/JSONObject;

    if-nez p0, :cond_39

    monitor-exit v0

    return-void

    :cond_39
    const/4 p0, 0x0

    sput-object p0, Lcn/workbuddy/r1client/Alarm;->sDflt:Lorg/json/JSONObject;

    :goto_3c
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->touch()V

    monitor-exit v0

    return-void

    :catchall_41
    move-exception p0

    monitor-exit v0
    :try_end_43
    .catchall {:try_start_5 .. :try_end_43} :catchall_41

    throw p0
.end method

.method private static setSong(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 9

    const-string v0, "songTitle"

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_12

    const-string v0, "title"

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_12
    const-string v1, "songArtist"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_24

    const-string v1, "artist"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_24
    const-string v2, "k"

    invoke-static {p0, v2}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_3a

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3a

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_3a
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_52

    const-string v3, "random"

    const-string v5, "mode"

    invoke-static {p0, v5}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_50

    goto :goto_52

    :cond_50
    const/4 v3, 0x0

    goto :goto_53

    :cond_52
    :goto_52
    const/4 v3, 0x1

    :goto_53
    if-eqz v3, :cond_58

    const-string v5, ""

    goto :goto_59

    :cond_58
    move-object v5, v2

    :goto_59
    if-eqz v3, :cond_5e

    const-string v6, ""

    goto :goto_5f

    :cond_5e
    move-object v6, v0

    :goto_5f
    if-eqz v3, :cond_64

    const-string v7, ""

    goto :goto_65

    :cond_64
    move-object v7, v1

    :goto_65
    invoke-static {v5, v6, v7}, Lcn/workbuddy/r1client/Alarm;->setDflt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->pick(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "id"

    invoke-static {p0, v6}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_81

    const-string v6, "next"

    invoke-virtual {v6, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_81

    const/4 v4, 0x1

    :cond_81
    if-nez v5, :cond_88

    if-eqz v4, :cond_88

    const-string p0, "ERR \u6ca1\u627e\u5230\u90a3\u4e2a\u95f9\u949f"

    return-object p0

    :cond_88
    if-nez v5, :cond_dd

    if-eqz v3, :cond_b0

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->cacheOneRandom()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OK \u5df2\u6539\u6210\u968f\u673a\u64ad\u4e00\u9996"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_a6

    const-string v1, "\uff08"

    const-string v2, "\uff09"

    .line 0
    invoke-static {v1, p0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_a8

    :cond_a6
    const-string p0, ""

    .line 0
    :goto_a8
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b0
    invoke-static {v2}, Lcn/workbuddy/r1client/AlarmCache;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c8

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "OK \u9ed8\u8ba4\u94c3\u58f0\u5df2\u8bbe\u4e3a "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/Alarm;->songOfName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\uff08\u5df2\u7f13\u5b58\uff0c\u65ad\u7f51\u4e5f\u80fd\u54cd\uff09\u3002\u4e4b\u540e\u65b0\u5efa\u7684\u95f9\u949f\u90fd\u7528\u5b83"

    .line 0
    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 0
    :cond_c8
    invoke-static {v2, v0, v1}, Lcn/workbuddy/r1client/Alarm;->cacheSongAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "OK \u9ed8\u8ba4\u94c3\u58f0\u5df2\u8bbe\u4e3a "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/Alarm;->songOfName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\uff0c\u6b63\u5728\u7f13\u5b58\u5230\u94c3\u58f0\u76ee\u5f55\u3002\u4e4b\u540e\u65b0\u5efa\u7684\u95f9\u949f\u90fd\u7528\u5b83"

    .line 0
    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 0
    :cond_dd
    sget-object p0, Lcn/workbuddy/r1client/Alarm;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    if-eqz v3, :cond_e8

    :try_start_e2
    const-string v4, "song"

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_101

    :cond_e8
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "k"

    invoke-virtual {v4, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "title"

    invoke-virtual {v4, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "artist"

    invoke-virtual {v4, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "song"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_101
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->touch()V

    monitor-exit p0
    :try_end_105
    .catchall {:try_start_e2 .. :try_end_105} :catchall_170

    if-eqz v3, :cond_12b

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->cacheOneRandom()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OK \u5df2\u6539\u6210\u968f\u673a\u64ad\u4e00\u9996"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_121

    const-string v1, "\uff08"

    const-string v2, "\uff09"

    .line 0
    invoke-static {v1, p0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_123

    :cond_121
    const-string p0, ""

    .line 0
    :goto_123
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_12b
    invoke-static {v2}, Lcn/workbuddy/r1client/AlarmCache;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14f

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "OK "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcn/workbuddy/r1client/Alarm;->hhmm(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u7684\u94c3\u58f0\u5df2\u8bbe\u4e3a "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcn/workbuddy/r1client/Alarm;->songText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\uff08\u5df2\u7f13\u5b58\uff0c\u65ad\u7f51\u4e5f\u80fd\u54cd\uff09\uff0c\u4e4b\u540e\u65b0\u5efa\u7684\u95f9\u949f\u4e5f\u9ed8\u8ba4\u7528\u5b83"

    .line 0
    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 0
    :cond_14f
    invoke-static {v2, v0, v1}, Lcn/workbuddy/r1client/Alarm;->cacheSongAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "OK "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcn/workbuddy/r1client/Alarm;->hhmm(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u7684\u94c3\u58f0\u5df2\u8bbe\u4e3a "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcn/workbuddy/r1client/Alarm;->songText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\uff0c\u6b63\u5728\u7f13\u5b58\u5230\u94c3\u58f0\u76ee\u5f55\uff0c\u4e4b\u540e\u65b0\u5efa\u7684\u95f9\u949f\u4e5f\u9ed8\u8ba4\u7528\u5b83"

    .line 0
    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_170
    move-exception v0

    .line 0
    :try_start_171
    monitor-exit p0
    :try_end_172
    .catchall {:try_start_171 .. :try_end_172} :catchall_170

    throw v0
.end method

.method private static songOf(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 4

    const-string v0, "title"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "artist"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcn/workbuddy/r1client/Alarm;->songOfName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static songOfName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u300a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u300b"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_13

    const-string p1, ""

    :cond_13
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static songText(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 5

    const-string v0, "song"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "\u968f\u673a\u4e00\u9996"

    if-nez p0, :cond_b

    return-object v0

    :cond_b
    const-string v1, "title"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1a

    return-object v0

    :cond_1a
    const-string v0, "artist"

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const-string v2, "\u300b"

    const-string v3, "\u300a"

    if-lez v0, :cond_3d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_41

    .line 0
    :cond_3d
    invoke-static {v3, v1, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_41
    return-object p0
.end method

.method private static sortUniq(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 7

    const/16 v0, 0x8

    new-array v0, v0, [Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x7

    const/4 v5, 0x1

    if-ge v2, v3, :cond_1b

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONArray;->optInt(II)I

    move-result v3

    if-lt v3, v5, :cond_18

    if-gt v3, v4, :cond_18

    aput-boolean v5, v0, v3

    :cond_18
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_1b
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    :goto_20
    if-gt v5, v4, :cond_2c

    aget-boolean v1, v0, v5

    if-eqz v1, :cond_29

    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    :cond_29
    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    :cond_2c
    return-object p0
.end method

.method private static sortedForShow()Lorg/json/JSONArray;
    .registers 7

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_f
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_21

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_1e

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1e
    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    :cond_21
    new-instance v0, Lcn/workbuddy/r1client/Alarm$8;

    invoke-direct {v0, v1, v2}, Lcn/workbuddy/r1client/Alarm$8;-><init>(J)V

    invoke-static {v3, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :goto_2e
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v4, v1, :cond_3e

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v4, v4, 0x1

    goto :goto_2e

    :cond_3e
    return-object v0
.end method

.method private static startScheduler()V
    .registers 4

    sget-boolean v0, Lcn/workbuddy/r1client/Alarm;->sStarted:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lcn/workbuddy/r1client/Alarm;->sStarted:Z

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/workbuddy/r1client/Alarm$2;

    invoke-direct {v2}, Lcn/workbuddy/r1client/Alarm$2;-><init>()V

    const-string v3, "r1-alarm"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_c

    goto :goto_10

    :cond_c
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_10
    return-object v0
.end method

.method private static test(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 7

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->pick(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_9

    move-object v1, v0

    goto :goto_f

    :cond_9
    const-string v1, "song"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    :goto_f
    :try_start_f
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isMusicActive()Z

    move-result v2

    if-eqz v2, :cond_23

    const-string v2, "pause"

    invoke-static {v2, v0}, Lcn/workbuddy/r1client/PlayerBridge;->dispatch(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_1b

    goto :goto_23

    :catchall_1b
    move-exception v0

    const-string v2, "test pause music: "

    const-string v3, "R1Alarm"

    .line 0
    invoke-static {v2, v0, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_23
    :goto_23
    const/4 v0, 0x0

    .line 0
    sput-boolean v0, Lcn/workbuddy/r1client/Alarm;->sRingOnMain:Z

    sput-boolean v0, Lcn/workbuddy/r1client/Alarm;->sWatchArmed:Z

    sget v0, Lcn/workbuddy/r1client/Alarm;->sVol:I

    const/16 v2, 0x1e

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Lcn/workbuddy/r1client/AlarmVol;->guard(I)Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcn/workbuddy/r1client/Alarm;->sNagAt:J

    sget-wide v2, Lcn/workbuddy/r1client/Alarm;->sNagAt:J

    const-wide/32 v4, 0x493e0

    add-long/2addr v2, v4

    sput-wide v2, Lcn/workbuddy/r1client/Alarm;->sHoldUntil:J

    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcn/workbuddy/r1client/Alarm$7;

    invoke-direct {v2, v1}, Lcn/workbuddy/r1client/Alarm$7;-><init>(Lorg/json/JSONObject;)V

    const-string v1, "r1-alarm-test"

    invoke-direct {v0, v2, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OK \u6b63\u5728\u8bd5\u54cd\uff08\u64ad "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p0, :cond_60

    const-string p0, "\u968f\u673a\u4e00\u9996"

    goto :goto_64

    :cond_60
    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->songText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    :goto_64
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff0c\u97f3\u91cf\u4fdd\u5e95 "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p0, Lcn/workbuddy/r1client/Alarm;->sVol:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "%\uff09"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static tick()V
    .registers 13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    :goto_9
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_64

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_61

    const-string v5, "enabled"

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_1f

    goto :goto_61

    :cond_1f
    const-string v5, "id"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcn/workbuddy/r1client/Alarm;->sNext:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    if-nez v7, :cond_3d

    invoke-static {v4, v0, v1}, Lcn/workbuddy/r1client/Alarm;->nextTs(Lorg/json/JSONObject;J)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v6, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_61

    :cond_3d
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long v12, v8, v10

    if-lez v12, :cond_61

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v9, v0, v7

    if-gez v9, :cond_50

    goto :goto_61

    :cond_50
    const-wide/16 v7, 0x3e8

    add-long/2addr v7, v0

    invoke-static {v4, v7, v8}, Lcn/workbuddy/r1client/Alarm;->nextTs(Lorg/json/JSONObject;J)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v6, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v4}, Lcn/workbuddy/r1client/Alarm;->fire(Lorg/json/JSONObject;)V

    :cond_61
    :goto_61
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_64
    invoke-static {v0, v1}, Lcn/workbuddy/r1client/Alarm;->maintain(J)V

    return-void
.end method

.method private static toggle(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 7

    invoke-static {p0}, Lcn/workbuddy/r1client/Alarm;->pick(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_9

    const-string p0, "ERR \u6ca1\u627e\u5230\u90a3\u4e2a\u95f9\u949f\uff08\u53ef\u4ee5\u95ee\u300c\u6211\u6709\u54ea\u4e9b\u95f9\u949f\u300d\uff0c\u6216\u6309\u5217\u8868\u5e8f\u53f7\u8bf4\u7b2c\u51e0\u4e2a\uff09"

    return-object p0

    :cond_9
    const-string v1, "enabled"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1b

    const-string v1, "v"

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/Alarm;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_1b
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v2, 0x1

    if-nez p0, :cond_2a

    const-string p0, "enabled"

    invoke-virtual {v0, p0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    xor-int/2addr p0, v2

    goto :goto_55

    :cond_2a
    const-string p0, "on"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_54

    const-string p0, "1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_54

    const-string p0, "true"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_54

    const-string p0, "\u5f00"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_54

    const-string p0, "\u542f\u7528"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_53

    goto :goto_54

    :cond_53
    const/4 v2, 0x0

    :cond_54
    :goto_54
    move p0, v2

    :goto_55
    sget-object v1, Lcn/workbuddy/r1client/Alarm;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_58
    const-string v2, "enabled"

    invoke-virtual {v0, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->touch()V

    monitor-exit v1
    :try_end_61
    .catchall {:try_start_58 .. :try_end_61} :catchall_a8

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OK \u5df2"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_6d

    const-string v2, "\u542f\u7528"

    goto :goto_6f

    :cond_6d
    const-string v2, "\u505c\u7528"

    :goto_6f
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u95f9\u949f\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcn/workbuddy/r1client/Alarm;->repeatText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_9e

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "\uff08\u4e0b\u6b21 "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcn/workbuddy/r1client/Alarm;->nextTs(Lorg/json/JSONObject;J)J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lcn/workbuddy/r1client/Alarm;->whenText(JJ)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\uff09"

    .line 0
    invoke-static {p0, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_a0

    :cond_9e
    const-string p0, ""

    .line 0
    :goto_a0
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_a8
    move-exception p0

    :try_start_a9
    monitor-exit v1
    :try_end_aa
    .catchall {:try_start_a9 .. :try_end_aa} :catchall_a8

    throw p0
.end method

.method private static touch()V
    .registers 3

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->save()V

    sget-object v0, Lcn/workbuddy/r1client/Alarm;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcn/workbuddy/r1client/Alarm;->rebuildNext(J)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_f

    throw v1
.end method

.method private static vol(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 3

    const/4 v0, -0x1

    if-eqz p0, :cond_13

    const-string v1, "v"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-gez v1, :cond_12

    const-string v1, "level"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_13

    :cond_12
    move v0, v1

    :cond_13
    :goto_13
    if-ltz v0, :cond_4a

    const/16 p0, 0x14

    if-ge v0, p0, :cond_1c

    const-string p0, "ERR \u95f9\u949f\u97f3\u91cf\u592a\u5c0f\uff0820~100\uff0c\u63a8\u8350 50\uff09"

    return-object p0

    :cond_1c
    const/16 p0, 0x64

    if-le v0, p0, :cond_22

    const/16 v0, 0x64

    :cond_22
    sput v0, Lcn/workbuddy/r1client/Alarm;->sVol:I

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->touch()V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "alarm vol -> "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "OK \u95f9\u949f\u97f3\u91cf\u8bbe\u4e3a "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%\uff08\u54cd\u94c3\u65f6\u628a\u5a92\u4f53\u97f3\u91cf\u8bbe\u6210\u8fd9\u4e2a\u503c\uff0c\u6700\u4f4e 30%\uff0c\u5173\u95ed\u540e\u56de\u5230\u4f60\u539f\u6765\u7684\u97f3\u4e50\u97f3\u91cf\uff09"

    goto :goto_5f

    :cond_4a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "OK \u95f9\u949f\u97f3\u91cf "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lcn/workbuddy/r1client/Alarm;->sVol:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%\uff08\u53ef\u8bbe 20~100\uff09\u3002\u5f53\u524d\u7cfb\u7edf\u97f3\u91cf\uff1a"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/AlarmVol;->desc()Ljava/lang/String;

    move-result-object v0

    :goto_5f
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static warmCacheLater()V
    .registers 3

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/workbuddy/r1client/Alarm$1;

    invoke-direct {v1}, Lcn/workbuddy/r1client/Alarm$1;-><init>()V

    const-string v2, "r1-alarm-cachewarm"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static watchMusic()V
    .registers 3

    :cond_0
    :goto_0
    sget-object v0, Lcn/workbuddy/r1client/Alarm;->sRingId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_50

    const-wide/16 v0, 0x2bc

    :try_start_a
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_d
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_d} :catch_50

    sget-object v0, Lcn/workbuddy/r1client/Alarm;->sRingId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_16

    return-void

    :cond_16
    sget-boolean v0, Lcn/workbuddy/r1client/Alarm;->sRingOnMain:Z

    if-eqz v0, :cond_1b

    goto :goto_0

    :cond_1b
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isSoftPlaying()Z

    move-result v0

    sget-boolean v1, Lcn/workbuddy/r1client/Alarm;->sWatchArmed:Z

    if-nez v1, :cond_29

    if-nez v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcn/workbuddy/r1client/Alarm;->sWatchArmed:Z

    goto :goto_0

    :cond_29
    if-nez v0, :cond_2c

    goto :goto_0

    :cond_2c
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->closeRing()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "alarm: \u54cd\u94c3\u4e2d\u5f00\u59cb\u653e\u97f3\u4e50 \u21d2 \u81ea\u52a8\u5173\u6389\u95f9\u949f"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_44

    const-string v2, "\uff0c"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_46

    :cond_44
    const-string v0, ""

    :goto_46
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :catch_50
    :cond_50
    return-void
.end method

.method private static whenText(JJ)Ljava/lang/String;
    .registers 9

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 p0, 0x6

    invoke-virtual {p2, p0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    sub-int/2addr p1, p0

    const/4 p0, 0x1

    invoke-virtual {p2, p0}, Ljava/util/Calendar;->get(I)I

    move-result p3

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-eq p3, v0, :cond_25

    add-int/lit16 p1, p1, 0x16d

    :cond_25
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v0, 0xb

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const-string v2, "0"

    const-string v3, ""

    const/16 v4, 0xa

    if-ge v1, v4, :cond_3a

    move-object v1, v2

    goto :goto_3b

    :cond_3a
    move-object v1, v3

    :goto_3b
    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xc

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v1

    if-ge v1, v4, :cond_53

    goto :goto_54

    :cond_53
    move-object v2, v3

    :goto_54
    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    if-nez p1, :cond_73

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u4eca\u5929 "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_73
    if-ne p1, p0, :cond_84

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u660e\u5929 "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_84
    const/4 v0, 0x2

    if-ne p1, v0, :cond_96

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u540e\u5929 "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_96
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcn/workbuddy/r1client/Alarm;->WK:[Ljava/lang/String;

    invoke-static {p2}, Lcn/workbuddy/r1client/Alarm;->isoDow(Ljava/util/Calendar;)I

    move-result p2

    sub-int/2addr p2, p0

    aget-object p0, v0, p2

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static yieldOp()Ljava/lang/String;
    .registers 5

    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->ringId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->closeRing()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-nez v0, :cond_2b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "OK \u6ca1\u5728\u54cd\u94c3"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5b

    const-string v2, "\uff08"

    const-string v3, "\uff09"

    .line 0
    invoke-static {v2, v1, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_5b

    .line 0
    :cond_2b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "alarm yield: \u5f00\u59cb\u653e\u97f3\u4e50 \u21d2 \u5173\u6389\u54cd\u94c3"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const-string v4, "\uff0c"

    if-lez v3, :cond_3f

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_40

    :cond_3f
    move-object v3, v2

    :goto_40
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "OK \u5df2\u8ba9\u8def\uff08\u5173\u6389\u54cd\u94c3\uff09"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5b

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_5b
    :goto_5b
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
