.class Lcn/workbuddy/r1client/Alarm$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    const-wide/16 v0, 0x4e20

    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_5} :catch_5

    :catch_5
    :try_start_5
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->dfltSong()Lorg/json/JSONObject;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_7b

    const-string v1, "k"

    const-string v2, "artist"

    const-string v3, "title"

    const-string v4, ""

    if-eqz v0, :cond_2e

    :try_start_13
    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2e

    invoke-static {v5}, Lcn/workbuddy/r1client/AlarmCache;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2e

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    # invokes: Lcn/workbuddy/r1client/Alarm;->cacheSongAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v5, v6, v0}, Lcn/workbuddy/r1client/Alarm;->access$000(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2e
    # invokes: Lcn/workbuddy/r1client/Alarm;->list()Lorg/json/JSONArray;
    invoke-static {}, Lcn/workbuddy/r1client/Alarm;->access$100()Lorg/json/JSONArray;

    move-result-object v0

    const/4 v5, 0x0

    :goto_33
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_83

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_41

    const/4 v6, 0x0

    goto :goto_47

    :cond_41
    const-string v7, "song"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    :goto_47
    if-nez v6, :cond_4a

    goto :goto_78

    :cond_4a
    invoke-virtual {v6, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_60

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :cond_60
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_78

    invoke-static {v7}, Lcn/workbuddy/r1client/AlarmCache;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6d

    goto :goto_78

    :cond_6d
    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    # invokes: Lcn/workbuddy/r1client/Alarm;->cacheSongAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v7, v8, v6}, Lcn/workbuddy/r1client/Alarm;->access$000(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_78
    .catchall {:try_start_13 .. :try_end_78} :catchall_7b

    :cond_78
    :goto_78
    add-int/lit8 v5, v5, 0x1

    goto :goto_33

    :catchall_7b
    move-exception v0

    const-string v1, "warmCache: "

    const-string v2, "R1Alarm"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_83
    return-void
.end method
