.class Lcn/workbuddy/r1client/SessionController$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$10;->this$0:Lcn/workbuddy/r1client/SessionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$10;->this$0:Lcn/workbuddy/r1client/SessionController;

    # invokes: Lcn/workbuddy/r1client/SessionController;->soundOff()Z
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$2000(Lcn/workbuddy/r1client/SessionController;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$10;->this$0:Lcn/workbuddy/r1client/SessionController;

    # invokes: Lcn/workbuddy/r1client/SessionController;->playLocalCue()V
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$2100(Lcn/workbuddy/r1client/SessionController;)V

    :cond_d
    return-void
.end method
