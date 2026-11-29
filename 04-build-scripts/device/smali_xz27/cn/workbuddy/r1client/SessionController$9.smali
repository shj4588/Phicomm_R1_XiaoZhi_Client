.class Lcn/workbuddy/r1client/SessionController$9;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;

.field final synthetic val$done:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$ok:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 4

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$9;->this$0:Lcn/workbuddy/r1client/SessionController;

    iput-object p2, p0, Lcn/workbuddy/r1client/SessionController$9;->val$ok:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lcn/workbuddy/r1client/SessionController$9;->val$done:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const/4 v0, 0x1

    :try_start_1
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController$9;->val$ok:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController$9;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->mic:Lcn/workbuddy/r1client/AudioCapture;
    invoke-static {v2}, Lcn/workbuddy/r1client/SessionController;->access$1900(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/AudioCapture;

    move-result-object v2

    invoke-virtual {v2}, Lcn/workbuddy/r1client/AudioCapture;->start()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_11

    goto :goto_19

    :catchall_11
    move-exception v1

    :try_start_12
    const-string v2, "R1CLIENT"

    const-string v3, "mic.start threw"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_19
    .catchall {:try_start_12 .. :try_end_19} :catchall_1f

    :goto_19
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController$9;->val$done:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_1f
    move-exception v1

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController$9;->val$done:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v1
.end method
