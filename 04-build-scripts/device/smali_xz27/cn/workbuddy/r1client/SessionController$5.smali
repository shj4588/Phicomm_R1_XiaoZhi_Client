.class Lcn/workbuddy/r1client/SessionController$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$5;->this$0:Lcn/workbuddy/r1client/SessionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$5;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$000(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/SessionController$State;

    move-result-object v0

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->CONNECTING:Lcn/workbuddy/r1client/SessionController$State;

    if-eq v0, v1, :cond_e

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    if-ne v0, v1, :cond_53

    :cond_e
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "no TTS within "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController$5;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->watchdogMs:J
    invoke-static {v2}, Lcn/workbuddy/r1client/SessionController;->access$1500(Lcn/workbuddy/r1client/SessionController;)J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "s (state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$5;->this$0:Lcn/workbuddy/r1client/SessionController;

    # invokes: Lcn/workbuddy/r1client/SessionController;->voiceStats()Ljava/lang/String;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$1600(Lcn/workbuddy/r1client/SessionController;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " -> closing session, mic goes back to unisound"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "R1CLIENT"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$5;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$500(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/XiaoZhiWs;

    move-result-object v0

    const-string v1, "no-tts-timeout"

    invoke-virtual {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->close(Ljava/lang/String;)V

    :cond_53
    return-void
.end method
