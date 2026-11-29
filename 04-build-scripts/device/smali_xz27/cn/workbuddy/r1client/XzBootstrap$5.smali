.class Lcn/workbuddy/r1client/XzBootstrap$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$c:Lcn/workbuddy/r1client/XiaoZhiWs;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XiaoZhiWs;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XzBootstrap$5;->val$c:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcn/workbuddy/r1client/XzBootstrap$5;->val$c:Lcn/workbuddy/r1client/XiaoZhiWs;

    const-string v1, "web-restart"

    invoke-virtual {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->close(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    goto :goto_10

    :catchall_8
    move-exception v0

    const-string v1, "ws close: "

    const-string v2, "XZ"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    :goto_10
    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->mainHandler:Landroid/os/Handler;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$300()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/workbuddy/r1client/XzBootstrap$5$1;

    invoke-direct {v1, p0}, Lcn/workbuddy/r1client/XzBootstrap$5$1;-><init>(Lcn/workbuddy/r1client/XzBootstrap$5;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
