.class Lcn/workbuddy/r1client/SessionController$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$3;->this$0:Lcn/workbuddy/r1client/SessionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$3;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->probeArmed:Z
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$700(Lcn/workbuddy/r1client/SessionController;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$3;->this$0:Lcn/workbuddy/r1client/SessionController;

    const/4 v1, 0x0

    # setter for: Lcn/workbuddy/r1client/SessionController;->probeArmed:Z
    invoke-static {v0, v1}, Lcn/workbuddy/r1client/SessionController;->access$702(Lcn/workbuddy/r1client/SessionController;Z)Z

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$3;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$000(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/SessionController$State;

    move-result-object v0

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    if-eq v0, v1, :cond_1f

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$3;->this$0:Lcn/workbuddy/r1client/SessionController;

    # invokes: Lcn/workbuddy/r1client/SessionController;->clearShadow()V
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$800(Lcn/workbuddy/r1client/SessionController;)V

    return-void

    :cond_1f
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$3;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->shadowPeak:I
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$900(Lcn/workbuddy/r1client/SessionController;)I

    move-result v0

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController$3;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->shadowBuf:Ljava/util/ArrayList;
    invoke-static {v1}, Lcn/workbuddy/r1client/SessionController;->access$1000(Lcn/workbuddy/r1client/SessionController;)Ljava/util/ArrayList;

    move-result-object v1

    monitor-enter v1

    :try_start_2c
    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController$3;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->shadowBuf:Ljava/util/ArrayList;
    invoke-static {v2}, Lcn/workbuddy/r1client/SessionController;->access$1000(Lcn/workbuddy/r1client/SessionController;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    monitor-exit v1
    :try_end_37
    .catchall {:try_start_2c .. :try_end_37} :catchall_a2

    if-eqz v2, :cond_79

    const/16 v1, 0x104

    if-ge v0, v1, :cond_3e

    goto :goto_79

    :cond_3e
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "wake probe: server silent "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lcn/workbuddy/r1client/SessionController;->wakeProbeSec:I
    invoke-static {}, Lcn/workbuddy/r1client/SessionController;->access$1100()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "s after wake (frames="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " peak="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") -> session likely dead, hard restart + replay"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "R1CLIENT"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$3;->this$0:Lcn/workbuddy/r1client/SessionController;

    const/4 v1, 0x1

    # setter for: Lcn/workbuddy/r1client/SessionController;->replayShadow:Z
    invoke-static {v0, v1}, Lcn/workbuddy/r1client/SessionController;->access$1202(Lcn/workbuddy/r1client/SessionController;Z)Z

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$3;->this$0:Lcn/workbuddy/r1client/SessionController;

    # invokes: Lcn/workbuddy/r1client/SessionController;->hardRestart()V
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$1300(Lcn/workbuddy/r1client/SessionController;)V

    return-void

    :cond_79
    :goto_79
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "wake probe: no speech in shadow (frames="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " peak="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") -> session kept, no restart"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "R1CLIENT"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$3;->this$0:Lcn/workbuddy/r1client/SessionController;

    # invokes: Lcn/workbuddy/r1client/SessionController;->clearShadow()V
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$800(Lcn/workbuddy/r1client/SessionController;)V

    return-void

    :catchall_a2
    move-exception v0

    :try_start_a3
    monitor-exit v1
    :try_end_a4
    .catchall {:try_start_a3 .. :try_end_a4} :catchall_a2

    throw v0
.end method
