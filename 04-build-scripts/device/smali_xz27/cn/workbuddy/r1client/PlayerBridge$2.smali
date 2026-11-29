.class Lcn/workbuddy/r1client/PlayerBridge$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$fjobs:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/PlayerBridge$2;->val$fjobs:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcn/workbuddy/r1client/PlayerBridge$2;->val$fjobs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v4, v2, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    aget-object v5, v2, v4

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_2c
    .catchall {:try_start_1 .. :try_end_2c} :catchall_a8

    :try_start_2c
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v5
    :try_end_30
    .catchall {:try_start_2c .. :try_end_30} :catchall_97

    const/4 v6, 0x0

    :goto_31
    const-string v7, ""

    if-eqz v5, :cond_61

    :try_start_35
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v6, v8, :cond_61

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_5e

    aget-object v9, v2, v0

    const-string v10, "albumId"

    invoke-virtual {v8, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5e

    const-string v5, "source"

    invoke-virtual {v8, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    goto :goto_62

    :cond_5e
    add-int/lit8 v6, v6, 0x1

    goto :goto_31

    :cond_61
    move-object v5, v7

    :goto_62
    aget-object v6, v2, v0

    aget-object v2, v2, v4

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/16 v4, 0xc8

    invoke-static {v7, v6, v2, v4, v5}, Lcn/workbuddy/r1client/ProgPlay;->fetchAndMerge(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_79

    # getter for: Lcn/workbuddy/r1client/PlayerBridge;->sProgPrefetchPages:Ljava/util/Set;
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$500()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_79
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "prog prefetch "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " got="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_95
    .catchall {:try_start_35 .. :try_end_95} :catchall_97

    goto/16 :goto_7

    :catchall_97
    :try_start_97
    # getter for: Lcn/workbuddy/r1client/PlayerBridge;->sProgPrefetchPages:Ljava/util/Set;
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$500()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_9e
    .catchall {:try_start_97 .. :try_end_9e} :catchall_a8

    goto/16 :goto_7

    :cond_a0
    # getter for: Lcn/workbuddy/r1client/PlayerBridge;->sProgPrefetchBusy:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$600()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_a8
    move-exception v1

    # getter for: Lcn/workbuddy/r1client/PlayerBridge;->sProgPrefetchBusy:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$600()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v1
.end method
