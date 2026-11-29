.class Lcn/workbuddy/r1client/XzBootstrap$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$c:Lcn/workbuddy/r1client/XiaoZhiWs;

.field final synthetic val$why:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XiaoZhiWs;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/XzBootstrap$6;->val$c:Lcn/workbuddy/r1client/XiaoZhiWs;

    iput-object p2, p0, Lcn/workbuddy/r1client/XzBootstrap$6;->val$why:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v0, "web-drop:"

    :try_start_2
    iget-object v1, p0, Lcn/workbuddy/r1client/XzBootstrap$6;->val$c:Lcn/workbuddy/r1client/XiaoZhiWs;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/XzBootstrap$6;->val$why:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->close(Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_2 .. :try_end_15} :catchall_16

    goto :goto_1e

    :catchall_16
    move-exception v0

    const-string v1, "ws drop close: "

    const-string v2, "XZ"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_1e
    return-void
.end method
