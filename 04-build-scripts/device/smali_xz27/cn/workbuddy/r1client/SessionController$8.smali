.class Lcn/workbuddy/r1client/SessionController$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$8;->this$0:Lcn/workbuddy/r1client/SessionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$8;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->alwaysOnRequested:Z
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$1800(Lcn/workbuddy/r1client/SessionController;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$8;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->mic:Lcn/workbuddy/r1client/AudioCapture;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$1900(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/AudioCapture;

    move-result-object v0

    invoke-virtual {v0}, Lcn/workbuddy/r1client/AudioCapture;->isRunning()Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "R1CLIENT"

    const-string v1, "always-on mic retry"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$8;->this$0:Lcn/workbuddy/r1client/SessionController;

    # invokes: Lcn/workbuddy/r1client/SessionController;->acquireMicLoop()V
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$1700(Lcn/workbuddy/r1client/SessionController;)V

    :cond_20
    return-void
.end method
