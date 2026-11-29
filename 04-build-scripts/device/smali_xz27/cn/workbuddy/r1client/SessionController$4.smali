.class Lcn/workbuddy/r1client/SessionController$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$4;->this$0:Lcn/workbuddy/r1client/SessionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$4;->this$0:Lcn/workbuddy/r1client/SessionController;

    const/4 v1, 0x0

    const-string v2, "45s timer"

    # invokes: Lcn/workbuddy/r1client/SessionController;->setMediaMute(ZLjava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcn/workbuddy/r1client/SessionController;->access$1400(Lcn/workbuddy/r1client/SessionController;ZLjava/lang/String;)V

    return-void
.end method
