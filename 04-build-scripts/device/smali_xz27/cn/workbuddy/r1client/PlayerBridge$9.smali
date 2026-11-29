.class Lcn/workbuddy/r1client/PlayerBridge$9;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$b:Ljava/lang/String;

.field final synthetic val$from:I

.field final synthetic val$got:[Ljava/lang/String;

.field final synthetic val$items:Ljava/util/List;

.field final synthetic val$perMs:I

.field final synthetic val$to:I


# direct methods
.method constructor <init>(IILjava/util/List;Ljava/lang/String;I[Ljava/lang/String;)V
    .registers 7

    iput p1, p0, Lcn/workbuddy/r1client/PlayerBridge$9;->val$from:I

    iput p2, p0, Lcn/workbuddy/r1client/PlayerBridge$9;->val$to:I

    iput-object p3, p0, Lcn/workbuddy/r1client/PlayerBridge$9;->val$items:Ljava/util/List;

    iput-object p4, p0, Lcn/workbuddy/r1client/PlayerBridge$9;->val$b:Ljava/lang/String;

    iput p5, p0, Lcn/workbuddy/r1client/PlayerBridge$9;->val$perMs:I

    iput-object p6, p0, Lcn/workbuddy/r1client/PlayerBridge$9;->val$got:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v0, "UTF-8"

    const-string v1, ""

    iget v2, p0, Lcn/workbuddy/r1client/PlayerBridge$9;->val$from:I

    :goto_6
    iget v3, p0, Lcn/workbuddy/r1client/PlayerBridge$9;->val$to:I

    if-ge v2, v3, :cond_90

    :try_start_a
    iget-object v3, p0, Lcn/workbuddy/r1client/PlayerBridge$9;->val$items:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcn/workbuddy/r1client/PlayerBridge$9;->val$b:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/api/url?rid="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "rid"

    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "&source="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "source"

    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "&q=128k&title="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "title"

    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "&artist="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "artist"

    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcn/workbuddy/r1client/PlayerBridge$9;->val$perMs:I

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->httpGet(Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {v3, v4}, Lcn/workbuddy/r1client/PlayerBridge;->access$2300(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_8c

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_77

    goto :goto_8c

    :cond_77
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "url"

    invoke-virtual {v4, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_8c

    iget-object v4, p0, Lcn/workbuddy/r1client/PlayerBridge$9;->val$got:[Ljava/lang/String;

    aput-object v3, v4, v2
    :try_end_8c
    .catchall {:try_start_a .. :try_end_8c} :catchall_8c

    :catchall_8c
    :cond_8c
    :goto_8c
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_6

    :cond_90
    return-void
.end method
