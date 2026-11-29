.class Lcn/workbuddy/r1client/XiaoZhiWs$2$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

.field final synthetic val$why:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XiaoZhiWs$2;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$4;->this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

    iput-object p2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$4;->val$why:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$4;->this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

    iget-object v0, v0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->wantConnected:Z
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$1100(Lcn/workbuddy/r1client/XiaoZhiWs;)Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$4;->this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

    iget-object v0, v0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->listener:Lcn/workbuddy/r1client/XiaoZhiWs$Listener;
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$800(Lcn/workbuddy/r1client/XiaoZhiWs;)Lcn/workbuddy/r1client/XiaoZhiWs$Listener;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$4;->val$why:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (will reconnect)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs$Listener;->onClosed(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$4;->this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

    iget-object v0, v0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # invokes: Lcn/workbuddy/r1client/XiaoZhiWs;->scheduleReconnect()V
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$1200(Lcn/workbuddy/r1client/XiaoZhiWs;)V

    goto :goto_3d

    :cond_30
    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$4;->this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

    iget-object v0, v0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->listener:Lcn/workbuddy/r1client/XiaoZhiWs$Listener;
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$800(Lcn/workbuddy/r1client/XiaoZhiWs;)Lcn/workbuddy/r1client/XiaoZhiWs$Listener;

    move-result-object v0

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$4;->val$why:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs$Listener;->onClosed(Ljava/lang/String;)V

    :goto_3d
    return-void
.end method
