.class Lcn/workbuddy/r1client/XzBootstrap$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcn/workbuddy/r1client/XiaoZhiWs$Listener;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClosed(Ljava/lang/String;)V
    .registers 3

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Lcn/workbuddy/r1client/SessionController;->onClosed(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method public onConnected()V
    .registers 2

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcn/workbuddy/r1client/SessionController;->onConnected()V

    :cond_9
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .registers 3

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Lcn/workbuddy/r1client/SessionController;->onError(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method public onHandshakeDone()V
    .registers 2

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcn/workbuddy/r1client/SessionController;->onHandshakeDone()V

    :cond_9
    return-void
.end method

.method public onStt(Ljava/lang/String;)V
    .registers 3

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Lcn/workbuddy/r1client/SessionController;->onStt(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method public onTtsAudio([B)V
    .registers 3

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Lcn/workbuddy/r1client/SessionController;->onTtsAudio([B)V

    :cond_9
    return-void
.end method

.method public onTtsStart()V
    .registers 2

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcn/workbuddy/r1client/SessionController;->onTtsStart()V

    :cond_9
    return-void
.end method

.method public onTtsStop()V
    .registers 2

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcn/workbuddy/r1client/SessionController;->onTtsStop()V

    :cond_9
    return-void
.end method
