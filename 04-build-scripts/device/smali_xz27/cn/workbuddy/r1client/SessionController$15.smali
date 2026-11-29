.class Lcn/workbuddy/r1client/SessionController$15;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$15;->this$0:Lcn/workbuddy/r1client/SessionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$15;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$000(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/SessionController$State;

    move-result-object v0

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v0, v1, :cond_20

    sget-boolean v0, Lcn/workbuddy/r1client/SessionController;->idleAlertEnabled:Z

    if-nez v0, :cond_f

    goto :goto_20

    :cond_f
    const-string v0, "R1CLIENT"

    const-string v1, "idle alert: no server prompt, cueing local disconnect hint"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "idle alert: cueing local disconnect hint"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$15;->this$0:Lcn/workbuddy/r1client/SessionController;

    # invokes: Lcn/workbuddy/r1client/SessionController;->playLocalCue()V
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$2100(Lcn/workbuddy/r1client/SessionController;)V

    :cond_20
    :goto_20
    return-void
.end method
