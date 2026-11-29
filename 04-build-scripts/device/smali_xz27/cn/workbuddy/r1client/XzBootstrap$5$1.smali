.class Lcn/workbuddy/r1client/XzBootstrap$5$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/XzBootstrap$5;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XzBootstrap$5;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XzBootstrap$5$1;->this$0:Lcn/workbuddy/r1client/XzBootstrap$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcn/workbuddy/r1client/XzBootstrap$5$1;->this$0:Lcn/workbuddy/r1client/XzBootstrap$5;

    iget-object v0, v0, Lcn/workbuddy/r1client/XzBootstrap$5;->val$c:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-virtual {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->probe()V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    goto :goto_10

    :catchall_8
    move-exception v0

    const-string v1, "ws probe: "

    const-string v2, "XZ"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_10
    return-void
.end method
