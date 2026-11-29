.class public final Lcn/workbuddy/r1client/Fav;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final FILE:Ljava/lang/String; = "r1_fav.json"

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX:I = 0x1388

.field private static final NOSRC_TTL:J = 0x1499700L

.field private static final PROG_ALBUM_RE:Ljava/util/regex/Pattern;

.field private static final PROG_ARTIST_RE:Ljava/util/regex/Pattern;

.field private static final PROG_TITLE_RE:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "R1Fav"

.field private static app:Landroid/content/Context;

.field private static cache:Lorg/json/JSONArray;

.field private static prevMap:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    const-string v0, "\u58f0\u97f3\u5267|\u5e7f\u64ad\u5267|\u6709\u58f0\u4e66|\u6709\u58f0\u5c0f\u8bf4|\u6709\u58f0\u5267|\u542c\u4e66|\u8bc4\u4e66|\u8bc4\u5f39|\u76f8\u58f0|\u5355\u64ad|\u5355\u7530\u82b3|\u8881\u9614\u6210"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/workbuddy/r1client/Fav;->PROG_ALBUM_RE:Ljava/util/regex/Pattern;

    const-string v0, "\u7b2c\\s*\\d+\\s*[\u96c6\u56de\u8bdd\u7ae0]|\u7b2c[\u4e00\u4e8c\u4e09\u56db\u4e94\u516d\u4e03\u516b\u4e5d\u5341\u767e]+\\s*[\u96c6\u56de\u8bdd\u7ae0]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/workbuddy/r1client/Fav;->PROG_TITLE_RE:Ljava/util/regex/Pattern;

    const-string v0, "\u5355\u7530\u82b3|\u8881\u9614\u6210|\u7530\u8fde\u5143|\u5218\u5170\u82b3|\u5f20\u9707\u8bb2|\u9752\u96ea|\u7d2b\u895f|\u5934\u9640\u6e0a|\u90ed\u5fb7\u7eb2|\u4e8e\u8c26|\u5cb3\u4e91\u9e4f|\u5fb7\u4e91\u793e|\u76f8\u58f0|\u8bc4\u4e66|\u542c\u4e66|\u6709\u58f0|\u5e7f\u64ad\u5267|\u58f0\u97f3\u5267"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/workbuddy/r1client/Fav;->PROG_ARTIST_RE:Ljava/util/regex/Pattern;

    const/4 v0, 0x0

    sput-object v0, Lcn/workbuddy/r1client/Fav;->prevMap:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 10

    if-nez p0, :cond_5

    const-string p0, "ERR \u6ca1\u6709\u66f2\u76ee\u4fe1\u606f"

    return-object p0

    :cond_5
    const-string v0, "title"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "artist"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_26

    const-string p0, "ERR \u8981\u5148\u6709\u6b4c\u540d\u624d\u77e5\u9053\u6536\u85cf\u54ea\u4e00\u9996"

    return-object p0

    :cond_26
    invoke-static {v0, v1}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    :try_start_2d
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v4

    const/4 v5, 0x0

    :goto_32
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_73

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_70

    const-string v7, "k"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_52

    invoke-static {v6, v2}, Lcn/workbuddy/r1client/Fav;->realHit(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_70

    :cond_52
    invoke-static {v6, p0}, Lcn/workbuddy/r1client/Fav;->fill(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {v4}, Lcn/workbuddy/r1client/Fav;->write(Lorg/json/JSONArray;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OK \u300a"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u300b\u672c\u6765\u5c31\u5728\u6536\u85cf\u91cc\uff08\u5df2\u8865\u9f50\u4fe1\u606f\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v3

    return-object p0

    :cond_70
    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    :cond_73
    invoke-static {p0, v2}, Lcn/workbuddy/r1client/Fav;->buildEntry(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_7d

    const-string p0, "ERR \u6536\u85cf\u6761\u76ee\u7ec4\u88c5\u5931\u8d25"

    monitor-exit v3

    return-object p0

    :cond_7d
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v5, 0x1388

    if-lt v2, v5, :cond_89

    const-string p0, "ERR \u6536\u85cf\u5230\u4e0a\u9650\u4e86\uff085000 \u9996\uff09\uff0c\u5148\u5220\u51e0\u9996\u518d\u52a0"

    monitor-exit v3

    return-object p0

    :cond_89
    invoke-virtual {v4, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-static {v4}, Lcn/workbuddy/r1client/Fav;->write(Lorg/json/JSONArray;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OK \u5df2\u6536\u85cf\u300a"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u300b"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_be

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\uff08"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_c0

    :cond_be
    const-string v0, ""

    :goto_c0
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u3000\u6536\u85cf\u91cc\u5171 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u9996"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v3

    return-object p0

    :catchall_da
    move-exception p0

    monitor-exit v3
    :try_end_dc
    .catchall {:try_start_2d .. :try_end_dc} :catchall_da

    throw p0
.end method

.method public static addBatch(Lorg/json/JSONArray;)Ljava/lang/String;
    .registers 12

    if-eqz p0, :cond_167

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_167

    :cond_a
    sget-object v0, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_d
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v1

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_18
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_61

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_25

    goto :goto_5e

    :cond_25
    const-string v6, "k"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6, v4}, Lcn/workbuddy/r1client/Fav;->batchIndex(Ljava/util/HashMap;Ljava/lang/String;I)V

    const-string v6, "rtitle"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "rartist"

    const-string v8, ""

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6, v4}, Lcn/workbuddy/r1client/Fav;->batchIndex(Ljava/util/HashMap;Ljava/lang/String;I)V

    const-string v6, "ltitle"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "lartist"

    const-string v8, ""

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5, v4}, Lcn/workbuddy/r1client/Fav;->batchIndex(Ljava/util/HashMap;Ljava/lang/String;I)V

    :goto_5e
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    :cond_61
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_64
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v3, v7, :cond_122

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_74

    :cond_70
    :goto_70
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_11e

    :cond_74
    const-string v8, "title"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_87

    goto :goto_70

    :cond_87
    const-string v9, "artist"

    const-string v10, ""

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    if-eqz v9, :cond_af

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_70

    invoke-static {v8, v7}, Lcn/workbuddy/r1client/Fav;->fill(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_11e

    :cond_af
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    const/16 v10, 0x1388

    if-lt v9, v10, :cond_cf

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ERR \u6536\u85cf\u5230\u4e0a\u9650\u4e86\uff085000 \u9996\uff09\uff0c\u672c\u8f6e\u5df2\u65b0\u589e "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u9996\uff0c\u5269\u4e0b\u7684\u6ca1\u5bfc"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :cond_cf
    invoke-static {v7, v8}, Lcn/workbuddy/r1client/Fav;->buildEntry(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_d6

    goto :goto_70

    :cond_d6
    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    invoke-static {v2, v8, v9}, Lcn/workbuddy/r1client/Fav;->batchIndex(Ljava/util/HashMap;Ljava/lang/String;I)V

    const-string v8, "rtitle"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "rartist"

    const-string v10, ""

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    invoke-static {v2, v8, v9}, Lcn/workbuddy/r1client/Fav;->batchIndex(Ljava/util/HashMap;Ljava/lang/String;I)V

    const-string v8, "ltitle"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "lartist"

    const-string v10, ""

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    invoke-static {v2, v7, v8}, Lcn/workbuddy/r1client/Fav;->batchIndex(Ljava/util/HashMap;Ljava/lang/String;I)V

    add-int/lit8 v5, v5, 0x1

    :goto_11e
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_64

    :cond_122
    invoke-static {v1}, Lcn/workbuddy/r1client/Fav;->write(Lorg/json/JSONArray;)V

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p0

    monitor-exit v0
    :try_end_12a
    .catchall {:try_start_d .. :try_end_12a} :catchall_164

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OK \u6279\u91cf\u5bfc\u5165\u5b8c\u6210\uff1a\u65b0\u589e "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\u3001\u5408\u5e76 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-lez v4, :cond_14d

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u3001\u8df3\u8fc7 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_14f

    :cond_14d
    const-string v1, ""

    :goto_14f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff0c\u6536\u85cf\u5171 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u9996"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_164
    move-exception p0

    :try_start_165
    monitor-exit v0
    :try_end_166
    .catchall {:try_start_165 .. :try_end_166} :catchall_164

    throw p0

    :cond_167
    :goto_167
    const-string p0, "ERR \u6ca1\u6709\u53ef\u5bfc\u5165\u7684\u6761\u76ee"

    return-object p0
.end method

.method public static artistSame(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    invoke-static {p0}, Lcn/workbuddy/r1client/Fav;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcn/workbuddy/r1client/Fav;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_52

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_16

    goto :goto_52

    :cond_16
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_52

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_52

    :cond_23
    invoke-static {p0}, Lcn/workbuddy/r1client/Fav;->tokens(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcn/workbuddy/r1client/Fav;->tokens(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2d
    array-length v2, p0

    if-ge v1, v2, :cond_51

    aget-object v2, p0, v1

    if-eqz v2, :cond_4e

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x2

    if-ge v2, v4, :cond_3c

    goto :goto_4e

    :cond_3c
    const/4 v2, 0x0

    :goto_3d
    array-length v4, p1

    if-ge v2, v4, :cond_4e

    aget-object v4, p0, v1

    aget-object v5, p1, v2

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4b

    return v3

    :cond_4b
    add-int/lit8 v2, v2, 0x1

    goto :goto_3d

    :cond_4e
    :goto_4e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    :cond_51
    return v0

    :cond_52
    :goto_52
    return v3
.end method

.method private static batchIndex(Ljava/util/HashMap;Ljava/lang/String;I)V
    .registers 4

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_15

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    return-void
.end method

.method private static buildEntry(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 15

    const-string v0, "kind"

    const-string v1, "duration"

    const-string v2, "rid"

    const-string v3, "source"

    const-string v4, "index"

    const-string v5, "url"

    const-string v6, "rman"

    const-string v7, "album"

    const-string v8, "artist"

    const-string v9, "title"

    const-string v10, ""

    :try_start_16
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    const-string v12, "k"

    invoke-virtual {v11, v12, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v9, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v8, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0, v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v5, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v5, 0x0

    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    invoke-virtual {v11, v4, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {p0, v3, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0, v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0, v1, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0, v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_7b

    invoke-virtual {v11, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcn/workbuddy/r1client/Fav;->detectKind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_7b
    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v11, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "rtitle"

    aput-object v2, v1, v5

    const-string v2, "rartist"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "ltitle"

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const-string v2, "lartist"

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const/4 v2, 0x0

    :goto_9e
    if-ge v2, v0, :cond_b4

    aget-object v3, v1, v2

    invoke-virtual {p0, v3, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_b1

    aget-object v4, v1, v2

    invoke-virtual {v11, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_b1
    add-int/lit8 v2, v2, 0x1

    goto :goto_9e

    :cond_b4
    invoke-virtual {p0, v6, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_c1

    invoke-virtual {p0, v6, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v11, v6, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_c1
    invoke-static {v11, p1}, Lcn/workbuddy/r1client/Fav;->restoreFromPrev(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_c4
    .catchall {:try_start_16 .. :try_end_c4} :catchall_c5

    return-object v11

    :catchall_c5
    const/4 p0, 0x0

    return-object p0
.end method

.method public static clear()Ljava/lang/String;
    .registers 5

    const-string v0, "clear delprev: "

    sget-object v1, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_5
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcn/workbuddy/r1client/Fav;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "r1_fav_prev.json"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_1c

    goto :goto_2e

    :catchall_1c
    move-exception v2

    :try_start_1d
    const-string v3, "R1Fav"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2e
    :goto_2e
    const/4 v0, 0x0

    sput-object v0, Lcn/workbuddy/r1client/Fav;->prevMap:Ljava/util/HashMap;

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/Fav;->cache:Lorg/json/JSONArray;

    invoke-static {v0}, Lcn/workbuddy/r1client/Fav;->write(Lorg/json/JSONArray;)V

    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_1d .. :try_end_3c} :catchall_3f

    const-string v0, "OK \u6536\u85cf\u5217\u8868\u5df2\u6e05\u7a7a\uff08\u89e3\u6790\u7f13\u5b58\u4e00\u5e76\u6e05\u6389\uff0c\u91cd\u4f20\u540e\u64ad\u5230\u65f6\u91cd\u65b0\u5339\u914d\uff09"

    return-object v0

    :catchall_3f
    move-exception v0

    :try_start_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    throw v0
.end method

.method public static clearCache(Ljava/lang/String;)V
    .registers 9

    if-eqz p0, :cond_7c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_7c

    :cond_a
    sget-object v0, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_d
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_13
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_77

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_74

    const-string v5, "k"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2e

    goto :goto_74

    :cond_2e
    const/16 p0, 0x8

    new-array v3, p0, [Ljava/lang/String;

    const-string v5, "ltitle"

    aput-object v5, v3, v2

    const-string v5, "lartist"

    const/4 v6, 0x1

    aput-object v5, v3, v6

    const-string v5, "rtitle"

    const/4 v7, 0x2

    aput-object v5, v3, v7

    const-string v5, "rartist"

    const/4 v7, 0x3

    aput-object v5, v3, v7

    const-string v5, "source"

    const/4 v7, 0x4

    aput-object v5, v3, v7

    const-string v5, "rid"

    const/4 v7, 0x5

    aput-object v5, v3, v7

    const-string v5, "url"

    const/4 v7, 0x6

    aput-object v5, v3, v7

    const-string v5, "nsTs"

    const/4 v7, 0x7

    aput-object v5, v3, v7

    const/4 v5, 0x0

    :goto_5a
    if-ge v2, p0, :cond_6d

    aget-object v7, v3, v2

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6a

    aget-object v5, v3, v2

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const/4 v5, 0x1

    :cond_6a
    add-int/lit8 v2, v2, 0x1

    goto :goto_5a

    :cond_6d
    if-eqz v5, :cond_72

    invoke-static {v1}, Lcn/workbuddy/r1client/Fav;->write(Lorg/json/JSONArray;)V

    :cond_72
    monitor-exit v0

    return-void

    :cond_74
    :goto_74
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_77
    monitor-exit v0

    return-void

    :catchall_79
    move-exception p0

    monitor-exit v0
    :try_end_7b
    .catchall {:try_start_d .. :try_end_7b} :catchall_79

    throw p0

    :cond_7c
    :goto_7c
    return-void
.end method

.method public static clearNoSrc(Ljava/lang/String;)V
    .registers 7

    if-eqz p0, :cond_45

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_45

    :cond_9
    sget-object v0, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_c
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    :goto_11
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_40

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_3d

    const-string v4, "k"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const-string v4, "nsTs"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3d

    const-string p0, "nsTs"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    invoke-static {v1}, Lcn/workbuddy/r1client/Fav;->write(Lorg/json/JSONArray;)V

    monitor-exit v0

    return-void

    :cond_3d
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_40
    monitor-exit v0

    return-void

    :catchall_42
    move-exception p0

    monitor-exit v0
    :try_end_44
    .catchall {:try_start_c .. :try_end_44} :catchall_42

    throw p0

    :cond_45
    :goto_45
    return-void
.end method

.method public static cover(Ljava/lang/String;Ljava/lang/String;)D
    .registers 10

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_89

    if-nez p1, :cond_8

    goto/16 :goto_89

    :cond_8
    const-string v2, " "

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_1f
    array-length v7, p1

    if-ge v5, v7, :cond_39

    aget-object v7, p1, v5

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_36

    aget-object v7, p1, v5

    invoke-virtual {v2, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    aget-object v7, p1, v5

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v6, v7

    :cond_36
    add-int/lit8 v5, v5, 0x1

    goto :goto_1f

    :cond_39
    const/4 p1, 0x0

    const/4 v5, 0x0

    :goto_3b
    array-length v7, p0

    if-ge p1, v7, :cond_50

    aget-object v7, p0, p1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_4d

    aget-object v7, p0, p1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v5, v7

    :cond_4d
    add-int/lit8 p1, p1, 0x1

    goto :goto_3b

    :cond_50
    if-eqz v5, :cond_89

    if-nez v6, :cond_55

    goto :goto_89

    :cond_55
    const/4 p1, 0x0

    :goto_56
    array-length v0, p0

    if-ge v4, v0, :cond_81

    aget-object v0, p0, v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_7e

    aget-object v0, p0, v4

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    aget-object v0, p0, v4

    invoke-virtual {v3, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7e

    aget-object v0, p0, v4

    invoke-virtual {v3, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    aget-object v0, p0, v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, p1

    move p1, v0

    :cond_7e
    add-int/lit8 v4, v4, 0x1

    goto :goto_56

    :cond_81
    int-to-double p0, p1

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-double v0, v0

    div-double/2addr p0, v0

    return-wide p0

    :cond_89
    :goto_89
    return-wide v0
.end method

.method public static coverQuery(Ljava/lang/String;Ljava/lang/String;)D
    .registers 9

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_7b

    if-nez p1, :cond_8

    goto/16 :goto_7b

    :cond_8
    const-string v2, " "

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1e
    array-length v6, p1

    if-ge v5, v6, :cond_31

    aget-object v6, p1, v5

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2e

    aget-object v6, p1, v5

    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_2e
    add-int/lit8 v5, v5, 0x1

    goto :goto_1e

    :cond_31
    const/4 p1, 0x0

    const/4 v5, 0x0

    :goto_33
    array-length v6, p0

    if-ge p1, v6, :cond_48

    aget-object v6, p0, p1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_45

    aget-object v6, p0, p1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v5, v6

    :cond_45
    add-int/lit8 p1, p1, 0x1

    goto :goto_33

    :cond_48
    if-nez v5, :cond_4b

    return-wide v0

    :cond_4b
    const/4 p1, 0x0

    :goto_4c
    array-length v0, p0

    if-ge v4, v0, :cond_77

    aget-object v0, p0, v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_74

    aget-object v0, p0, v4

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    aget-object v0, p0, v4

    invoke-virtual {v3, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_74

    aget-object v0, p0, v4

    invoke-virtual {v3, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    aget-object v0, p0, v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, p1

    move p1, v0

    :cond_74
    add-int/lit8 v4, v4, 0x1

    goto :goto_4c

    :cond_77
    int-to-double p0, p1

    int-to-double v0, v5

    div-double/2addr p0, v0

    return-wide p0

    :cond_7b
    :goto_7b
    return-wide v0
.end method

.method public static del(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_d

    :cond_9
    invoke-static {p0, p1}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_d
    :goto_d
    sget-object p0, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    :try_start_10
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_16
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_81

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_7e

    const-string v4, "k"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_36

    invoke-static {v3, p1}, Lcn/workbuddy/r1client/Fav;->realHit(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7e

    :cond_36
    const-string p1, "title"

    const-string v4, ""

    invoke-virtual {v3, p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    :goto_43
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_55

    if-eq v1, v2, :cond_52

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_52
    add-int/lit8 v1, v1, 0x1

    goto :goto_43

    :cond_55
    sput-object v3, Lcn/workbuddy/r1client/Fav;->cache:Lorg/json/JSONArray;

    invoke-static {v3}, Lcn/workbuddy/r1client/Fav;->write(Lorg/json/JSONArray;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OK \u5df2\u53d6\u6d88\u6536\u85cf\u300a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u300b\u3000\u6536\u85cf\u91cc\u8fd8\u5269 "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u9996"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :cond_7e
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_81
    monitor-exit p0
    :try_end_82
    .catchall {:try_start_10 .. :try_end_82} :catchall_85

    const-string p0, "ERR \u6536\u85cf\u91cc\u6ca1\u6709\u8fd9\u4e00\u9996"

    return-object p0

    :catchall_85
    move-exception p1

    :try_start_86
    monitor-exit p0
    :try_end_87
    .catchall {:try_start_86 .. :try_end_87} :catchall_85

    throw p1
.end method

.method public static detectKind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "program"

    if-eqz p1, :cond_11

    sget-object v1, Lcn/workbuddy/r1client/Fav;->PROG_ALBUM_RE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_11

    return-object v0

    :cond_11
    if-eqz p2, :cond_20

    sget-object p1, Lcn/workbuddy/r1client/Fav;->PROG_ARTIST_RE:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_20

    return-object v0

    :cond_20
    if-eqz p0, :cond_2f

    sget-object p1, Lcn/workbuddy/r1client/Fav;->PROG_ALBUM_RE:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_2f

    return-object v0

    :cond_2f
    if-eqz p0, :cond_4e

    const-string p1, "\u300a"

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_4e

    const-string p1, "\u300b"

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_4e

    sget-object p1, Lcn/workbuddy/r1client/Fav;->PROG_TITLE_RE:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_4e

    return-object v0

    :cond_4e
    const-string p0, ""

    return-object p0
.end method

.method public static entry(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_2d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_2d

    :cond_a
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    :goto_f
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2d

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_2a

    const-string v4, "k"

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

.method private static file()Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcn/workbuddy/r1client/Fav;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "r1_fav.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static fill(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .registers 13

    const-string v0, "url"

    const-string v1, "source"

    const-string v2, "rid"

    const-string v3, "album"

    const-string v4, "duration"

    const-string v5, "artist"

    const-string v6, "kind"

    const-string v7, "rtitle"

    const-string v8, "rartist"

    const-string v9, "ltitle"

    const-string v10, "lartist"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1c
    const/16 v3, 0xb

    if-ge v2, v3, :cond_3f

    aget-object v3, v0, v2

    const-string v4, ""

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2f

    goto :goto_3c

    :cond_2f
    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_3c

    :try_start_39
    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3c

    :catchall_3c
    :cond_3c
    :goto_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :cond_3f
    const-string v0, "rman"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-gtz v2, :cond_56

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_56

    :try_start_4d
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_54
    .catchall {:try_start_4d .. :try_end_54} :catchall_55

    goto :goto_56

    :catchall_55
    nop

    :cond_56
    :goto_56
    const-string v0, "index"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_6b

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_6b

    :try_start_64
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_6b
    .catchall {:try_start_64 .. :try_end_6b} :catchall_6b

    :catchall_6b
    :cond_6b
    return-void
.end method

.method public static fold(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    sget-object v0, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_16
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x20

    if-ge v2, v3, :cond_54

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v5

    if-eqz v5, :cond_30

    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_51

    :cond_30
    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v5

    if-nez v5, :cond_4e

    const/16 v5, 0x2d

    if-eq v3, v5, :cond_4e

    const/16 v5, 0x5f

    if-eq v3, v5, :cond_4e

    const/16 v5, 0x2f

    if-eq v3, v5, :cond_4e

    const/16 v5, 0x2c

    if-eq v3, v5, :cond_4e

    const/16 v5, 0xb7

    if-eq v3, v5, :cond_4e

    const/16 v5, 0x2e

    if-ne v3, v5, :cond_51

    :cond_4e
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_51
    :goto_51
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_54
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x1

    :goto_60
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-ge v3, v6, :cond_7a

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    if-ne v6, v4, :cond_73

    if-nez v5, :cond_77

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    goto :goto_77

    :cond_73
    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    :cond_77
    :goto_77
    add-int/lit8 v3, v3, 0x1

    goto :goto_60

    :cond_7a
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_8f
    return-object p0
.end method

.method public static force(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    if-eqz p0, :cond_82

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_82

    if-nez p1, :cond_c

    goto/16 :goto_82

    :cond_c
    sget-object v0, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_f
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    :goto_14
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_7d

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_7a

    const-string v4, "k"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_7f

    if-nez v4, :cond_2f

    goto :goto_7a

    :cond_2f
    if-eqz p2, :cond_4a

    :try_start_31
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_38

    goto :goto_4a

    :cond_38
    const-string p0, ""

    invoke-virtual {v3, p1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_42
    .catchall {:try_start_31 .. :try_end_42} :catchall_61

    if-eqz p0, :cond_46

    :try_start_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_7f

    return-void

    :cond_46
    :try_start_46
    invoke-virtual {v3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_5d

    :cond_4a
    :goto_4a
    const-string p0, ""

    invoke-virtual {v3, p1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_54
    .catchall {:try_start_46 .. :try_end_54} :catchall_61

    if-nez p0, :cond_58

    :try_start_56
    monitor-exit v0
    :try_end_57
    .catchall {:try_start_56 .. :try_end_57} :catchall_7f

    return-void

    :cond_58
    :try_start_58
    const-string p0, ""

    invoke-virtual {v3, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_5d
    invoke-static {v1}, Lcn/workbuddy/r1client/Fav;->write(Lorg/json/JSONArray;)V
    :try_end_60
    .catchall {:try_start_58 .. :try_end_60} :catchall_61

    goto :goto_78

    :catchall_61
    move-exception p0

    :try_start_62
    const-string p1, "R1Fav"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "force: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_78
    monitor-exit v0

    return-void

    :cond_7a
    :goto_7a
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_7d
    monitor-exit v0

    return-void

    :catchall_7f
    move-exception p0

    monitor-exit v0
    :try_end_81
    .catchall {:try_start_62 .. :try_end_81} :catchall_7f

    throw p0

    :cond_82
    :goto_82
    return-void
.end method

.method public static has(Ljava/lang/String;)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_34

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_34

    :cond_a
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    :goto_f
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_34

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_31

    const-string v4, "k"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2f

    invoke-static {v3, p0}, Lcn/workbuddy/r1client/Fav;->realHit(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_31

    :cond_2f
    const/4 p0, 0x1

    return p0

    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_34
    :goto_34
    return v0
.end method

.method public static has(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    invoke-static {p0, p1}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/Fav;->has(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static hit(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6

    invoke-static {p0}, Lcn/workbuddy/r1client/Fav;->entry(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    const/4 v0, 0x0

    if-eqz p0, :cond_2c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_11

    goto :goto_2c

    :cond_11
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    :goto_16
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2c

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_29

    invoke-static {v3, p0}, Lcn/workbuddy/r1client/Fav;->realHit(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_29

    return-object v3

    :cond_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_2c
    :goto_2c
    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcn/workbuddy/r1client/Fav;->app:Landroid/content/Context;

    return-void
.end method

.method private static join([Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_6
    array-length v2, p0

    if-ge v1, v2, :cond_18

    if-lez v1, :cond_10

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_10
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static json()Lorg/json/JSONObject;
    .registers 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v1

    const-string v2, "ok"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "total"

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "list"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_1e

    goto :goto_26

    :catchall_1e
    move-exception v1

    const-string v2, "json: "

    const-string v3, "R1Fav"

    .line 0
    invoke-static {v2, v1, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_26
    return-object v0
.end method

.method public static key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcn/workbuddy/r1client/Fav;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_25

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "~"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p0, :cond_16

    const-string p0, ""

    goto :goto_1e

    :cond_16
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    :goto_1e
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_25
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "|"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcn/workbuddy/r1client/Fav;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static list()Lorg/json/JSONArray;
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcn/workbuddy/r1client/Fav;->cache:Lorg/json/JSONArray;

    if-nez v1, :cond_d

    invoke-static {}, Lcn/workbuddy/r1client/Fav;->read()Lorg/json/JSONArray;

    move-result-object v1

    sput-object v1, Lcn/workbuddy/r1client/Fav;->cache:Lorg/json/JSONArray;

    :cond_d
    sget-object v1, Lcn/workbuddy/r1client/Fav;->cache:Lorg/json/JSONArray;

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public static markNoSrc(Ljava/lang/String;)V
    .registers 7

    if-eqz p0, :cond_5a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_5a

    :cond_9
    sget-object v0, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_c
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    :goto_11
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_55

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_52

    const-string v4, "k"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_29
    .catchall {:try_start_c .. :try_end_29} :catchall_57

    if-nez v4, :cond_2c

    goto :goto_52

    :cond_2c
    :try_start_2c
    const-string p0, "nsTs"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, p0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-static {v1}, Lcn/workbuddy/r1client/Fav;->write(Lorg/json/JSONArray;)V
    :try_end_38
    .catchall {:try_start_2c .. :try_end_38} :catchall_39

    goto :goto_50

    :catchall_39
    move-exception p0

    :try_start_3a
    const-string v1, "R1Fav"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "markNoSrc: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_50
    monitor-exit v0

    return-void

    :cond_52
    :goto_52
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_55
    monitor-exit v0

    return-void

    :catchall_57
    move-exception p0

    monitor-exit v0
    :try_end_59
    .catchall {:try_start_3a .. :try_end_59} :catchall_57

    throw p0

    :cond_5a
    :goto_5a
    return-void
.end method

.method public static nameScore([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)I
    .registers 15

    invoke-static {p0, p2}, Lcn/workbuddy/r1client/Fav;->tokScore([Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    array-length v1, p0

    const/4 v2, 0x0

    if-eqz v1, :cond_7f

    array-length v1, p2

    if-nez v1, :cond_d

    goto/16 :goto_7f

    :cond_d
    invoke-static {p0}, Lcn/workbuddy/r1client/Fav;->join([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p2}, Lcn/workbuddy/r1client/Fav;->join([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcn/workbuddy/r1client/Fav;->coverQuery(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v3

    array-length p0, p1

    const-wide/16 v5, 0x0

    if-lez p0, :cond_2e

    array-length p0, p3

    if-lez p0, :cond_2e

    invoke-static {p1}, Lcn/workbuddy/r1client/Fav;->join([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p3}, Lcn/workbuddy/r1client/Fav;->join([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcn/workbuddy/r1client/Fav;->coverQuery(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v7

    goto :goto_2f

    :cond_2e
    move-wide v7, v5

    :goto_2f
    array-length p0, p1

    if-lez p0, :cond_42

    array-length p0, p3

    if-lez p0, :cond_42

    invoke-static {p3}, Lcn/workbuddy/r1client/Fav;->join([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcn/workbuddy/r1client/Fav;->join([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcn/workbuddy/r1client/Fav;->coverQuery(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v9

    goto :goto_43

    :cond_42
    move-wide v9, v5

    :goto_43
    array-length p0, p1

    if-lez p0, :cond_78

    array-length p0, p3

    if-lez p0, :cond_78

    const-wide p0, 0x3fe6666666666666L    # 0.7

    cmpl-double p2, v7, p0

    if-gez p2, :cond_67

    cmpl-double p2, v9, p0

    if-ltz p2, :cond_57

    goto :goto_67

    :cond_57
    cmpg-double p0, v7, v5

    if-gtz p0, :cond_64

    cmpg-double p0, v9, v5

    if-gtz p0, :cond_64

    const/16 p0, 0x5c

    if-ge v0, p0, :cond_78

    return v2

    :cond_64
    add-int/lit8 v0, v0, 0x4

    goto :goto_78

    :cond_67
    :goto_67
    add-int/lit8 v0, v0, 0x14

    const/16 p0, 0x4a

    if-ge v0, p0, :cond_78

    const-wide p1, 0x3fd999999999999aL    # 0.4

    cmpl-double p3, v3, p1

    if-ltz p3, :cond_78

    const/16 v0, 0x4a

    :cond_78
    :goto_78
    const/16 p0, 0x64

    if-le v0, p0, :cond_7e

    const/16 v0, 0x64

    :cond_7e
    return v0

    :cond_7f
    :goto_7f
    return v2
.end method

.method private static norm(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_13
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_29

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v3

    if-eqz v3, :cond_26

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static patch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    if-eqz p0, :cond_6c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_6c

    if-eqz p1, :cond_6c

    if-eqz p2, :cond_6c

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_13

    goto :goto_6c

    :cond_13
    sget-object v0, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_16
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    :goto_1b
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_67

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_64

    const-string v4, "k"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_36

    goto :goto_64

    :cond_36
    const-string p0, ""

    invoke-virtual {v3, p1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_44

    monitor-exit v0
    :try_end_43
    .catchall {:try_start_16 .. :try_end_43} :catchall_69

    return-void

    :cond_44
    :try_start_44
    invoke-virtual {v3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v1}, Lcn/workbuddy/r1client/Fav;->write(Lorg/json/JSONArray;)V
    :try_end_4a
    .catchall {:try_start_44 .. :try_end_4a} :catchall_4b

    goto :goto_62

    :catchall_4b
    move-exception p0

    :try_start_4c
    const-string p1, "R1Fav"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "patch: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_62
    monitor-exit v0

    return-void

    :cond_64
    :goto_64
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    :cond_67
    monitor-exit v0

    return-void

    :catchall_69
    move-exception p0

    monitor-exit v0
    :try_end_6b
    .catchall {:try_start_4c .. :try_end_6b} :catchall_69

    throw p0

    :cond_6c
    :goto_6c
    return-void
.end method

.method public static patchBatch(Ljava/util/List;)I
    .registers 15

    const/4 v0, 0x0

    if-eqz p0, :cond_b3

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto/16 :goto_b3

    :cond_b
    sget-object v1, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_e
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v2

    new-instance v3, Ljava/util/HashMap;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x2

    mul-int/lit8 v4, v4, 0x2

    const/16 v6, 0x10

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(I)V

    const/4 v4, 0x0

    :goto_25
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_3f

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_3c

    const-string v7, "k"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3c
    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    :cond_3f
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_42
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v8

    if-ge v4, v8, :cond_a9

    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    if-eqz v8, :cond_a6

    array-length v9, v8

    const/4 v10, 0x3

    if-lt v9, v10, :cond_a6

    aget-object v9, v8, v0

    if-eqz v9, :cond_a6

    const/4 v9, 0x1

    aget-object v10, v8, v9

    if-eqz v10, :cond_a6

    aget-object v10, v8, v5

    if-eqz v10, :cond_a6

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_68

    goto :goto_a6

    :cond_68
    aget-object v10, v8, v0

    invoke-virtual {v3, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/json/JSONObject;

    if-nez v10, :cond_73

    goto :goto_a6

    :cond_73
    aget-object v11, v8, v5

    aget-object v12, v8, v9

    const-string v13, ""

    invoke-virtual {v10, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_81
    .catchall {:try_start_e .. :try_end_81} :catchall_b0

    if-eqz v11, :cond_84

    goto :goto_a6

    :cond_84
    :try_start_84
    aget-object v11, v8, v9

    aget-object v8, v8, v5

    invoke-virtual {v10, v11, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_8b
    .catchall {:try_start_84 .. :try_end_8b} :catchall_8f

    add-int/lit8 v7, v7, 0x1

    const/4 v6, 0x1

    goto :goto_a6

    :catchall_8f
    move-exception v8

    :try_start_90
    const-string v9, "R1Fav"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "patchBatch: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a6
    :goto_a6
    add-int/lit8 v4, v4, 0x1

    goto :goto_42

    :cond_a9
    if-eqz v6, :cond_ae

    invoke-static {v2}, Lcn/workbuddy/r1client/Fav;->write(Lorg/json/JSONArray;)V

    :cond_ae
    monitor-exit v1

    return v7

    :catchall_b0
    move-exception p0

    monitor-exit v1
    :try_end_b2
    .catchall {:try_start_90 .. :try_end_b2} :catchall_b0

    throw p0

    :cond_b3
    :goto_b3
    return v0
.end method

.method public static purgeUnrelated()I
    .registers 15

    sget-object v0, Lcn/workbuddy/r1client/Fav;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v1

    const/16 v2, 0x8

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "ltitle"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "lartist"

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-string v4, "rtitle"

    const/4 v7, 0x2

    aput-object v4, v3, v7

    const-string v4, "rartist"

    const/4 v7, 0x3

    aput-object v4, v3, v7

    const-string v4, "source"

    const/4 v7, 0x4

    aput-object v4, v3, v7

    const-string v4, "rid"

    const/4 v7, 0x5

    aput-object v4, v3, v7

    const-string v4, "url"

    const/4 v7, 0x6

    aput-object v4, v3, v7

    const-string v4, "nsTs"

    const/4 v7, 0x7

    aput-object v4, v3, v7

    const/4 v4, 0x0

    const/4 v7, 0x0

    :goto_35
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v4, v8, :cond_108

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_43

    goto/16 :goto_104

    :cond_43
    const-string v9, "title"

    const-string v10, ""

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_53

    goto/16 :goto_104

    :cond_53
    const-string v10, "artist"

    const-string v11, ""

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10
    :try_end_5b
    .catchall {:try_start_3 .. :try_end_5b} :catchall_10f

    :try_start_5b
    invoke-static {v9, v10}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "k"

    const-string v13, ""

    invoke-virtual {v8, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_74

    const-string v12, "k"

    invoke-virtual {v8, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_72
    .catchall {:try_start_5b .. :try_end_72} :catchall_74

    add-int/lit8 v7, v7, 0x1

    :catchall_74
    :cond_74
    :try_start_74
    const-string v11, "1"

    const-string v12, "rman"

    const-string v13, ""

    invoke-virtual {v8, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_86

    goto/16 :goto_104

    :cond_86
    const-string v11, "ltitle"

    const-string v12, ""

    invoke-virtual {v8, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "rtitle"

    const-string v13, ""

    invoke-virtual {v8, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v13

    if-lez v13, :cond_ac

    const-string v13, "lartist"

    const-string v14, ""

    invoke-virtual {v8, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v9, v10, v11, v13}, Lcn/workbuddy/r1client/Fav;->relatedName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_ac

    const/4 v13, 0x1

    goto :goto_ad

    :cond_ac
    const/4 v13, 0x0

    :goto_ad
    if-nez v13, :cond_c4

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_c4

    const-string v11, "lartist"

    const-string v14, ""

    invoke-virtual {v8, v11, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcn/workbuddy/r1client/Fav;->artistSame(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_c4

    const/4 v13, 0x1

    :cond_c4
    if-nez v13, :cond_db

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_db

    const-string v11, "rartist"

    const-string v14, ""

    invoke-virtual {v8, v11, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v10, v12, v11}, Lcn/workbuddy/r1client/Fav;->relatedName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_db

    const/4 v13, 0x1

    :cond_db
    if-nez v13, :cond_ec

    const-string v9, "rartist"

    const-string v11, ""

    invoke-virtual {v8, v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v10, v9}, Lcn/workbuddy/r1client/Fav;->artistSame(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_ec

    const/4 v13, 0x1

    :cond_ec
    if-nez v13, :cond_ef

    goto :goto_104

    :cond_ef
    const/4 v9, 0x0

    :goto_f0
    if-ge v9, v2, :cond_102

    aget-object v10, v3, v9

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_ff

    aget-object v10, v3, v9

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :cond_ff
    add-int/lit8 v9, v9, 0x1

    goto :goto_f0

    :cond_102
    add-int/lit8 v7, v7, 0x1

    :goto_104
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_35

    :cond_108
    if-lez v7, :cond_10d

    invoke-static {v1}, Lcn/workbuddy/r1client/Fav;->write(Lorg/json/JSONArray;)V

    :cond_10d
    monitor-exit v0

    return v7

    :catchall_10f
    move-exception v1

    monitor-exit v0
    :try_end_111
    .catchall {:try_start_74 .. :try_end_111} :catchall_10f

    throw v1
.end method

.method private static read()Lorg/json/JSONArray;
    .registers 9

    const-string v0, ""

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    :try_start_7
    invoke-static {}, Lcn/workbuddy/r1client/Fav;->file()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_12

    return-object v1

    :cond_12
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1c
    .catchall {:try_start_7 .. :try_end_1c} :catchall_7c

    const/16 v4, 0x2000

    :try_start_1e
    new-array v4, v4, [B

    :goto_20
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, 0x0

    if-lez v5, :cond_32

    new-instance v7, Ljava/lang/String;

    const-string v8, "UTF-8"

    invoke-direct {v7, v4, v6, v5, v8}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_31
    .catchall {:try_start_1e .. :try_end_31} :catchall_77

    goto :goto_20

    :cond_32
    :try_start_32
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "list"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2
    :try_end_44
    .catchall {:try_start_32 .. :try_end_44} :catchall_7c

    if-eqz v2, :cond_84

    :goto_46
    :try_start_46
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v6, v1, :cond_72

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_53

    goto :goto_6f

    :cond_53
    const-string v3, "title"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4
    :try_end_5d
    .catchall {:try_start_46 .. :try_end_5d} :catchall_74

    if-nez v4, :cond_60

    goto :goto_6f

    :cond_60
    :try_start_60
    const-string v4, "k"

    const-string v5, "artist"

    invoke-virtual {v1, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6f
    .catchall {:try_start_60 .. :try_end_6f} :catchall_6f

    :catchall_6f
    :goto_6f
    add-int/lit8 v6, v6, 0x1

    goto :goto_46

    :cond_72
    move-object v1, v2

    goto :goto_84

    :catchall_74
    move-exception v0

    move-object v1, v2

    goto :goto_7d

    :catchall_77
    move-exception v0

    :try_start_78
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    throw v0
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_7c

    :catchall_7c
    move-exception v0

    :goto_7d
    const-string v2, "read: "

    const-string v3, "R1Fav"

    .line 0
    invoke-static {v2, v0, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_84
    :goto_84
    return-object v1
.end method

.method private static realHit(Lorg/json/JSONObject;Ljava/lang/String;)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_49

    if-eqz p1, :cond_49

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_c

    goto :goto_49

    :cond_c
    const-string v1, "rtitle"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-lez v3, :cond_2c

    const-string v3, "rartist"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    return v4

    :cond_2c
    const-string v1, "ltitle"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_49

    const-string v3, "lartist"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_49

    return v4

    :cond_49
    :goto_49
    return v0
.end method

.method public static relatedName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 11

    invoke-static {p0}, Lcn/workbuddy/r1client/Fav;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p2}, Lcn/workbuddy/r1client/Fav;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7b

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_16

    goto :goto_7b

    :cond_16
    const-string v0, " "

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_2a

    return v4

    :cond_2a
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v5, 0x3

    if-lt v2, v5, :cond_44

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v2, v5, :cond_44

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_43

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_44

    :cond_43
    return v4

    :cond_44
    invoke-static {p0, p2}, Lcn/workbuddy/r1client/Fav;->coverQuery(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v2

    const-wide v5, 0x3fe3333333333333L    # 0.6

    cmpl-double p0, v2, v5

    if-ltz p0, :cond_52

    return v4

    :cond_52
    invoke-static {p1}, Lcn/workbuddy/r1client/Fav;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p3}, Lcn/workbuddy/r1client/Fav;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_7b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_7b

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_7a

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_7a

    invoke-static {p0, p1}, Lcn/workbuddy/r1client/Fav;->coverQuery(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide p0

    cmpl-double p2, p0, v5

    if-ltz p2, :cond_7b

    :cond_7a
    return v4

    :cond_7b
    :goto_7b
    return v1
.end method

.method private static restoreFromPrev(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 14

    const-string v0, "rid"

    const-string v1, "source"

    const-string v2, "rman"

    :try_start_6
    sget-object v3, Lcn/workbuddy/r1client/Fav;->prevMap:Ljava/util/HashMap;
    :try_end_8
    .catchall {:try_start_6 .. :try_end_8} :catchall_ed

    const-string v4, ""

    const/4 v5, 0x0

    if-nez v3, :cond_6b

    :try_start_d
    new-instance v3, Ljava/io/File;

    sget-object v6, Lcn/workbuddy/r1client/Fav;->app:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    const-string v7, "r1_fav_prev.json"

    invoke-direct {v3, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_69

    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v8, 0x2000

    new-array v8, v8, [B

    :goto_33
    invoke-virtual {v7, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9

    if-lez v9, :cond_44

    new-instance v10, Ljava/lang/String;

    const-string v11, "UTF-8"

    invoke-direct {v10, v8, v5, v9, v11}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_33

    :cond_44
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    new-instance v7, Lorg/json/JSONArray;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v7, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    :goto_51
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v3, v8, :cond_69

    invoke-virtual {v7, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_66

    const-string v9, "k"

    invoke-virtual {v8, v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_66
    add-int/lit8 v3, v3, 0x1

    goto :goto_51

    :cond_69
    sput-object v6, Lcn/workbuddy/r1client/Fav;->prevMap:Ljava/util/HashMap;

    :cond_6b
    sget-object v3, Lcn/workbuddy/r1client/Fav;->prevMap:Ljava/util/HashMap;

    invoke-virtual {v3, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    if-nez p1, :cond_76

    return-void

    :cond_76
    const/4 v3, 0x5

    new-array v6, v3, [Ljava/lang/String;

    const-string v7, "ltitle"

    aput-object v7, v6, v5

    const-string v7, "lartist"

    const/4 v8, 0x1

    aput-object v7, v6, v8

    const-string v7, "rtitle"

    const/4 v8, 0x2

    aput-object v7, v6, v8

    const-string v7, "rartist"

    const/4 v8, 0x3

    aput-object v7, v6, v8

    const-string v7, "nsTs"

    const/4 v8, 0x4

    aput-object v7, v6, v8

    const/4 v7, 0x0

    :goto_92
    if-ge v7, v3, :cond_b5

    aget-object v8, v6, v7

    invoke-virtual {p0, v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_a1

    goto :goto_b2

    :cond_a1
    aget-object v8, v6, v7

    invoke-virtual {p1, v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_b2

    aget-object v9, v6, v7

    invoke-virtual {p0, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_b2
    :goto_b2
    add-int/lit8 v7, v7, 0x1

    goto :goto_92

    :cond_b5
    invoke-virtual {p0, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-gtz v3, :cond_c8

    invoke-virtual {p1, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-lez v3, :cond_c8

    invoke-virtual {p1, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_c8
    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_f5

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_f5

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_f5

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_ec
    .catchall {:try_start_d .. :try_end_ec} :catchall_ed

    goto :goto_f5

    :catchall_ed
    move-exception p0

    const-string p1, "restoreFromPrev: "

    const-string v0, "R1Fav"

    .line 0
    invoke-static {p1, p0, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_f5
    :goto_f5
    return-void
.end method

.method public static skipSearch(Lorg/json/JSONObject;)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "nsTs"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long p0, v4, v2

    if-lez p0, :cond_1d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v4

    const-wide/32 v3, 0x1499700

    cmp-long p0, v1, v3

    if-gez p0, :cond_1d

    const/4 v0, 0x1

    :cond_1d
    return v0
.end method

.method public static tokScore([Ljava/lang/String;[Ljava/lang/String;)I
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_6e

    if-eqz p1, :cond_6e

    array-length v1, p0

    if-eqz v1, :cond_6e

    array-length v1, p1

    if-nez v1, :cond_c

    goto :goto_6e

    :cond_c
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const/4 v2, 0x0

    :goto_12
    array-length v3, p1

    if-ge v2, v3, :cond_1d

    aget-object v3, p1, v2

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_1d
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    const/4 v3, 0x0

    :goto_23
    array-length v4, p0

    if-ge v3, v4, :cond_36

    aget-object v4, p0, v3

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_33

    aget-object v4, p0, v3

    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    :cond_36
    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v1

    if-nez v1, :cond_3d

    return v0

    :cond_3d
    array-length v2, p0

    if-ne v1, v2, :cond_46

    array-length v2, p1

    if-ne v1, v2, :cond_46

    const/16 p0, 0x64

    return p0

    :cond_46
    array-length v2, p0

    if-ne v1, v2, :cond_4c

    const/16 p0, 0x5c

    return p0

    :cond_4c
    array-length v2, p1

    if-ne v1, v2, :cond_56

    array-length v1, p1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_56

    const/16 p0, 0x58

    return p0

    :cond_56
    invoke-static {p0}, Lcn/workbuddy/r1client/Fav;->join([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcn/workbuddy/r1client/Fav;->join([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/workbuddy/r1client/Fav;->coverQuery(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide p0

    const-wide v1, 0x3fe6666666666666L    # 0.7

    cmpl-double v3, p0, v1

    if-ltz v3, :cond_6e

    const/16 p0, 0x4a

    return p0

    :cond_6e
    :goto_6e
    return v0
.end method

.method public static tokens(Ljava/lang/String;)[Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcn/workbuddy/r1client/Fav;->fold(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    new-array p0, v1, [Ljava/lang/String;

    return-object p0

    :cond_e
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_19
    array-length v2, p0

    if-ge v1, v2, :cond_2c

    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_29

    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_2c
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static total()I
    .registers 1

    invoke-static {}, Lcn/workbuddy/r1client/Fav;->list()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    return v0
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

    invoke-static {}, Lcn/workbuddy/r1client/Fav;->file()Ljava/io/File;

    move-result-object p0

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/Fav;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "r1_fav.json.tmp"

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

    const-string v1, "R1Fav"

    .line 0
    invoke-static {v0, p0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_47
    return-void
.end method
