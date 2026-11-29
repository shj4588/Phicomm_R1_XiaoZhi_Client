.class Lcn/workbuddy/r1client/SessionController$13;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    const-wide/16 v1, 0x96

    # += operator for: Lcn/workbuddy/r1client/SessionController;->resumeWaitedMs:J
    invoke-static {v0, v1, v2}, Lcn/workbuddy/r1client/SessionController;->access$2314(Lcn/workbuddy/r1client/SessionController;J)J

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$000(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/SessionController$State;

    move-result-object v0

    sget-object v3, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    const-string v4, "ms)"

    const-string v5, "R1CLIENT"

    const-wide/16 v6, 0x384

    const/4 v8, 0x0

    if-eq v0, v3, :cond_74

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->resumeWaitedMs:J
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$2300(Lcn/workbuddy/r1client/SessionController;)J

    move-result-wide v9

    cmp-long v0, v9, v6

    if-ltz v0, :cond_6a

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # setter for: Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z
    invoke-static {v0, v8}, Lcn/workbuddy/r1client/SessionController;->access$2402(Lcn/workbuddy/r1client/SessionController;Z)Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "uplink force-resumed (state="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;
    invoke-static {v2}, Lcn/workbuddy/r1client/SessionController;->access$000(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/SessionController$State;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " stuck, "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->resumeWaitedMs:J
    invoke-static {v2}, Lcn/workbuddy/r1client/SessionController;->access$2300(Lcn/workbuddy/r1client/SessionController;)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;
    invoke-static {v1}, Lcn/workbuddy/r1client/SessionController;->access$000(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/SessionController$State;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " stuck)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_6a
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$300(Lcn/workbuddy/r1client/SessionController;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_74
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$200(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/TtsPlayer;

    move-result-object v0

    if-eqz v0, :cond_85

    invoke-virtual {v0}, Lcn/workbuddy/r1client/TtsPlayer;->isDrained()Z

    move-result v0

    if-eqz v0, :cond_83

    goto :goto_85

    :cond_83
    const/4 v0, 0x0

    goto :goto_86

    :cond_85
    :goto_85
    const/4 v0, 0x1

    :goto_86
    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->resumeWaitedMs:J
    invoke-static {v3}, Lcn/workbuddy/r1client/SessionController;->access$2300(Lcn/workbuddy/r1client/SessionController;)J

    move-result-wide v9

    const-wide/16 v11, 0xfa

    cmp-long v3, v9, v11

    if-ltz v3, :cond_e1

    if-nez v0, :cond_9f

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->resumeWaitedMs:J
    invoke-static {v3}, Lcn/workbuddy/r1client/SessionController;->access$2300(Lcn/workbuddy/r1client/SessionController;)J

    move-result-wide v9

    cmp-long v3, v9, v6

    if-gez v3, :cond_9f

    goto :goto_e1

    :cond_9f
    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # setter for: Lcn/workbuddy/r1client/SessionController;->suppressUplink:Z
    invoke-static {v1, v8}, Lcn/workbuddy/r1client/SessionController;->access$2402(Lcn/workbuddy/r1client/SessionController;Z)Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "uplink resumed after TTS (waited="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->resumeWaitedMs:J
    invoke-static {v3}, Lcn/workbuddy/r1client/SessionController;->access$2300(Lcn/workbuddy/r1client/SessionController;)J

    move-result-wide v6

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "ms drained="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->resumeWaitedMs:J
    invoke-static {v1}, Lcn/workbuddy/r1client/SessionController;->access$2300(Lcn/workbuddy/r1client/SessionController;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_e1
    :goto_e1
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$13;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$300(Lcn/workbuddy/r1client/SessionController;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
