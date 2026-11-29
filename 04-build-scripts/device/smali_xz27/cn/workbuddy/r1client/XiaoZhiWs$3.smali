.class Lcn/workbuddy/r1client/XiaoZhiWs$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/XiaoZhiWs;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XiaoZhiWs;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$3;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$3;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->wantConnected:Z
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$1100(Lcn/workbuddy/r1client/XiaoZhiWs;)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$3;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->open:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$200(Lcn/workbuddy/r1client/XiaoZhiWs;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$3;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->connect()V

    :cond_19
    return-void
.end method
