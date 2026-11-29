.class Lcn/workbuddy/r1client/XiaoZhiWs$2$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

.field final synthetic val$frame:[B


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XiaoZhiWs$2;[B)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$2;->this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

    iput-object p2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$2;->val$frame:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$2;->this$1:Lcn/workbuddy/r1client/XiaoZhiWs$2;

    iget-object v0, v0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->listener:Lcn/workbuddy/r1client/XiaoZhiWs$Listener;
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$800(Lcn/workbuddy/r1client/XiaoZhiWs;)Lcn/workbuddy/r1client/XiaoZhiWs$Listener;

    move-result-object v0

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2$2;->val$frame:[B

    invoke-interface {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs$Listener;->onTtsAudio([B)V

    return-void
.end method
