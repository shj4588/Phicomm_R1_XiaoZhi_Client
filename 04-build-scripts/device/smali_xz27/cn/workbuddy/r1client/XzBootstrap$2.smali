.class Lcn/workbuddy/r1client/XzBootstrap$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onWakeup(Ljava/lang/String;)V
    .registers 4

    invoke-static {}, Lcn/workbuddy/r1client/VoicePower;->isOff()Z

    move-result v0

    if-eqz v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "wakeup ignored (\u7701\u7535\u6a21\u5f0f): "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "XZ"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1a
    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v0

    if-eqz v0, :cond_23

    invoke-virtual {v0, p1}, Lcn/workbuddy/r1client/SessionController;->onWakeup(Ljava/lang/String;)V

    :cond_23
    return-void
.end method
