.class Lcn/workbuddy/r1client/XzBootstrap$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private n:I


# direct methods
.method constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcn/workbuddy/r1client/XzBootstrap$10;->n:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget v0, p0, Lcn/workbuddy/r1client/XzBootstrap$10;->n:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcn/workbuddy/r1client/XzBootstrap$10;->n:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "xz alive "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/workbuddy/r1client/XzBootstrap$10;->n:I

    mul-int/lit8 v2, v2, 0x1e

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "s (tts="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->player:Lcn/workbuddy/r1client/TtsPlayer;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$1000()Lcn/workbuddy/r1client/TtsPlayer;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_22

    const/4 v2, 0x1

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    :goto_23
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mic="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->mic:Lcn/workbuddy/r1client/AudioCapture;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$1200()Lcn/workbuddy/r1client/AudioCapture;

    move-result-object v2

    if-eqz v2, :cond_3d

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->mic:Lcn/workbuddy/r1client/AudioCapture;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$1200()Lcn/workbuddy/r1client/AudioCapture;

    move-result-object v2

    invoke-virtual {v2}, Lcn/workbuddy/r1client/AudioCapture;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_3d

    const/4 v2, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v2, 0x0

    :goto_3e
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " sess="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v2

    if-eqz v2, :cond_59

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v2

    invoke-virtual {v2}, Lcn/workbuddy/r1client/SessionController;->getState()Lcn/workbuddy/r1client/SessionController$State;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    goto :goto_5b

    :cond_59
    const-string v2, "-"

    :goto_5b
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " bus="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->wakeup:Lcn/workbuddy/r1client/WakeupBridge;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$1300()Lcn/workbuddy/r1client/WakeupBridge;

    move-result-object v2

    if-eqz v2, :cond_6a

    goto :goto_6b

    :cond_6a
    const/4 v1, 0x0

    :goto_6b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XZ"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->mainHandler:Landroid/os/Handler;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$300()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
