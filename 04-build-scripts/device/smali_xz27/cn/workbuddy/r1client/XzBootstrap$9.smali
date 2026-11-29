.class Lcn/workbuddy/r1client/XzBootstrap$9;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$ok:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XzBootstrap$9;->val$ok:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const/4 v0, 0x1

    :try_start_1
    new-instance v1, Lcn/workbuddy/r1client/TtsPlayer;

    invoke-direct {v1}, Lcn/workbuddy/r1client/TtsPlayer;-><init>()V

    invoke-virtual {v1}, Lcn/workbuddy/r1client/TtsPlayer;->start()V

    invoke-virtual {v1}, Lcn/workbuddy/r1client/TtsPlayer;->isStarted()Z

    move-result v2

    if-eqz v2, :cond_29

    # setter for: Lcn/workbuddy/r1client/XzBootstrap;->player:Lcn/workbuddy/r1client/TtsPlayer;
    invoke-static {v1}, Lcn/workbuddy/r1client/XzBootstrap;->access$1002(Lcn/workbuddy/r1client/TtsPlayer;)Lcn/workbuddy/r1client/TtsPlayer;

    iget-object v2, p0, Lcn/workbuddy/r1client/XzBootstrap$9;->val$ok:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v2

    if-eqz v2, :cond_29

    invoke-virtual {v2, v1}, Lcn/workbuddy/r1client/SessionController;->setPlayer(Lcn/workbuddy/r1client/TtsPlayer;)V
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_21

    goto :goto_29

    :catchall_21
    move-exception v1

    :try_start_22
    const-string v2, "XZ"

    const-string v3, "TtsPlayer.start threw"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_29
    .catchall {:try_start_22 .. :try_end_29} :catchall_31

    :cond_29
    :goto_29
    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->ttsAttemptDone:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$1100()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_31
    move-exception v1

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->ttsAttemptDone:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$1100()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v1
.end method
