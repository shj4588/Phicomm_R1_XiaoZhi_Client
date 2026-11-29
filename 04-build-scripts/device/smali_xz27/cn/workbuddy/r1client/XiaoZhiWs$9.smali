.class Lcn/workbuddy/r1client/XiaoZhiWs$9;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

.field final synthetic val$safeReason:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XiaoZhiWs;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$9;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    iput-object p2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$9;->val$safeReason:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$9;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    const/4 v1, 0x0

    # setter for: Lcn/workbuddy/r1client/XiaoZhiWs;->quitPending:Z
    invoke-static {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$1602(Lcn/workbuddy/r1client/XiaoZhiWs;Z)Z

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$9;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "user-quit:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$9;->val$safeReason:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->close(Ljava/lang/String;)V

    return-void
.end method
