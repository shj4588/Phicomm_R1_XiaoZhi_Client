.class Lcn/workbuddy/r1client/XiaoZhiWs$2$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XiaoZhiWs$2;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$3;->this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

    iput-object p2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$3;->val$code:Ljava/lang/String;

    iput-object p3, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$3;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$3;->this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

    iget-object v0, v0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->listener:Lcn/workbuddy/r1client/XiaoZhiWs$Listener;
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$800(Lcn/workbuddy/r1client/XiaoZhiWs;)Lcn/workbuddy/r1client/XiaoZhiWs$Listener;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ws failure "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$3;->val$code:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$3;->val$t:Ljava/lang/Throwable;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs$Listener;->onError(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$3;->this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

    iget-object v0, v0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->wantConnected:Z
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$1100(Lcn/workbuddy/r1client/XiaoZhiWs;)Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$3;->this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

    iget-object v0, v0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # invokes: Lcn/workbuddy/r1client/XiaoZhiWs;->scheduleReconnect()V
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$1200(Lcn/workbuddy/r1client/XiaoZhiWs;)V

    goto :goto_48

    :cond_3b
    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$3;->this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

    iget-object v0, v0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->listener:Lcn/workbuddy/r1client/XiaoZhiWs$Listener;
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$800(Lcn/workbuddy/r1client/XiaoZhiWs;)Lcn/workbuddy/r1client/XiaoZhiWs$Listener;

    move-result-object v0

    const-string v1, "failure"

    invoke-interface {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs$Listener;->onClosed(Ljava/lang/String;)V

    :goto_48
    return-void
.end method
