.class Lcn/workbuddy/r1client/XzBootstrap$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcn/workbuddy/r1client/OtaClient$Callback;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/String;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OTA failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "XZ"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -> ws without token"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onToken(Ljava/lang/String;)V
    .registers 5

    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->serverToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "XZ"

    if-lez v0, :cond_12

    const-string p1, "server token present (files/server_token) -> skip OTA token"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_12
    if-nez p1, :cond_17

    const-string v0, "null"

    goto :goto_18

    :cond_17
    move-object v0, p1

    :goto_18
    const-string v2, "got token from OTA: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$200()Lcn/workbuddy/r1client/XiaoZhiWs;

    move-result-object v0

    if-eqz v0, :cond_2e

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$200()Lcn/workbuddy/r1client/XiaoZhiWs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->setToken(Ljava/lang/String;)V

    :cond_2e
    return-void
.end method

.method public onWsUrl(Ljava/lang/String;)V
    .registers 3

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$200()Lcn/workbuddy/r1client/XiaoZhiWs;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->wsOverride()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_13

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$200()Lcn/workbuddy/r1client/XiaoZhiWs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->setUrl(Ljava/lang/String;)V

    :cond_13
    return-void
.end method
