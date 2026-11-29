.class Lcn/workbuddy/r1client/PlayerBridge$14;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$todo:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/PlayerBridge$14;->val$todo:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_8
    iget-object v6, p0, Lcn/workbuddy/r1client/PlayerBridge$14;->val$todo:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_99

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v1

    const-wide/32 v8, 0x2bf20

    cmp-long v10, v6, v8

    if-lez v10, :cond_1e

    goto/16 :goto_99

    :cond_1e
    iget-object v6, p0, Lcn/workbuddy/r1client/PlayerBridge$14;->val$todo:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    if-eqz v6, :cond_95

    array-length v7, v6

    const/4 v8, 0x2

    if-lt v7, v8, :cond_95

    aget-object v7, v6, v0

    if-nez v7, :cond_32

    goto/16 :goto_95

    :cond_32
    const/4 v8, 0x1

    aget-object v9, v6, v8
    :try_end_35
    .catchall {:try_start_1 .. :try_end_35} :catchall_bb

    const-string v10, ""

    if-nez v9, :cond_3b

    move-object v11, v10

    goto :goto_3c

    :cond_3b
    move-object v11, v9

    :goto_3c
    :try_start_3c
    invoke-static {v7, v11}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcn/workbuddy/r1client/Fav;->entry(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    const-string v12, "kind"

    invoke-virtual {v11, v12, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0x1388

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->favSearchOne(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lorg/json/JSONObject;
    invoke-static {v7, v9, v12, v11}, Lcn/workbuddy/r1client/PlayerBridge;->access$2700(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7
    :try_end_50
    .catchall {:try_start_3c .. :try_end_50} :catchall_bb

    const-string v9, "source"

    if-nez v7, :cond_56

    move-object v11, v10

    goto :goto_5a

    :cond_56
    :try_start_56
    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11
    :try_end_5a
    .catchall {:try_start_56 .. :try_end_5a} :catchall_bb

    :goto_5a
    const-string v12, "rid"

    if-nez v7, :cond_60

    move-object v13, v10

    goto :goto_64

    :cond_60
    :try_start_60
    invoke-virtual {v7, v12, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    :goto_64
    aget-object v14, v6, v0

    aget-object v6, v6, v8

    if-nez v6, :cond_6b

    goto :goto_6c

    :cond_6b
    move-object v10, v6

    :goto_6c
    invoke-static {v14, v10}, Lcn/workbuddy/r1client/Fav;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v7, :cond_7b

    const-string v8, "unsure"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_7b

    goto :goto_90

    :cond_7b
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_90

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_90

    invoke-static {v6, v9, v11}, Lcn/workbuddy/r1client/Fav;->patch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v6, v12, v13}, Lcn/workbuddy/r1client/Fav;->patch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_95

    :cond_90
    :goto_90
    invoke-static {v6}, Lcn/workbuddy/r1client/Fav;->markNoSrc(Ljava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    :cond_95
    :goto_95
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_8

    :cond_99
    :goto_99
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fav warm: \u540e\u53f0\u8865\u6e90 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u9996\uff0c\u65e0\u6e90 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u9996"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_ba
    .catchall {:try_start_60 .. :try_end_ba} :catchall_bb

    goto :goto_d0

    :catchall_bb
    move-exception v1

    :try_start_bc
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fav warm \u5f02\u5e38: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_d0
    .catchall {:try_start_bc .. :try_end_d0} :catchall_d4

    :goto_d0
    # setter for: Lcn/workbuddy/r1client/PlayerBridge;->sFavWarm:Z
    invoke-static {v0}, Lcn/workbuddy/r1client/PlayerBridge;->access$2802(Z)Z

    return-void

    :catchall_d4
    move-exception v1

    # setter for: Lcn/workbuddy/r1client/PlayerBridge;->sFavWarm:Z
    invoke-static {v0}, Lcn/workbuddy/r1client/PlayerBridge;->access$2802(Z)Z

    throw v1
.end method
