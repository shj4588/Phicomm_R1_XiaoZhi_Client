.class Lcn/workbuddy/r1client/XiaoZhiWs$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/XiaoZhiWs;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XiaoZhiWs;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$6;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$6;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->listener:Lcn/workbuddy/r1client/XiaoZhiWs$Listener;
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$800(Lcn/workbuddy/r1client/XiaoZhiWs;)Lcn/workbuddy/r1client/XiaoZhiWs$Listener;

    move-result-object v0

    invoke-interface {v0}, Lcn/workbuddy/r1client/XiaoZhiWs$Listener;->onTtsStop()V

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$6;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->markIdle()V

    return-void
.end method
