.class Lcn/workbuddy/r1client/SessionController$11;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$11;->this$0:Lcn/workbuddy/r1client/SessionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v0, "mic RELEASED -> unisound KWS back on duty"

    const-string v1, "R1CLIENT"

    :try_start_4
    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController$11;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->mic:Lcn/workbuddy/r1client/AudioCapture;
    invoke-static {v2}, Lcn/workbuddy/r1client/SessionController;->access$1900(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/AudioCapture;

    move-result-object v2

    invoke-virtual {v2}, Lcn/workbuddy/r1client/AudioCapture;->stop()V

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_14

    goto :goto_2b

    :catchall_14
    move-exception v0

    const-string v2, "mic.stop threw"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mic.stop threw: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :goto_2b
    return-void
.end method
