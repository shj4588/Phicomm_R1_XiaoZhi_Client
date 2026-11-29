.class Lcn/workbuddy/r1client/XiaoZhiWs$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

.field final synthetic val$why:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XiaoZhiWs;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$4;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    iput-object p2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$4;->val$why:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$4;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->listener:Lcn/workbuddy/r1client/XiaoZhiWs$Listener;
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$800(Lcn/workbuddy/r1client/XiaoZhiWs;)Lcn/workbuddy/r1client/XiaoZhiWs$Listener;

    move-result-object v0

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$4;->val$why:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs$Listener;->onClosed(Ljava/lang/String;)V

    return-void
.end method
