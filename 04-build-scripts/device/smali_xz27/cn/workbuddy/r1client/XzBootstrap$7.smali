.class Lcn/workbuddy/r1client/XzBootstrap$7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$s:Lcn/workbuddy/r1client/SessionController;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XzBootstrap$7;->val$s:Lcn/workbuddy/r1client/SessionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcn/workbuddy/r1client/XzBootstrap$7;->val$s:Lcn/workbuddy/r1client/SessionController;

    invoke-virtual {v0}, Lcn/workbuddy/r1client/SessionController;->debugWakeup()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_e

    :catchall_6
    move-exception v0

    const-string v1, "debugWakeup: "

    const-string v2, "XZ"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_e
    return-void
.end method
