.class Lcn/workbuddy/r1client/SessionController$12;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$12;->this$0:Lcn/workbuddy/r1client/SessionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$12;->this$0:Lcn/workbuddy/r1client/SessionController;

    # invokes: Lcn/workbuddy/r1client/SessionController;->pacedFlushLoop()V
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$2200(Lcn/workbuddy/r1client/SessionController;)V

    return-void
.end method
