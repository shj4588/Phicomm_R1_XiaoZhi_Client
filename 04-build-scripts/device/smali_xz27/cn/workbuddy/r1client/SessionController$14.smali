.class Lcn/workbuddy/r1client/SessionController$14;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$14;->this$0:Lcn/workbuddy/r1client/SessionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$14;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$000(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/SessionController$State;

    move-result-object v0

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->TTS_PLAYING:Lcn/workbuddy/r1client/SessionController$State;

    if-eq v0, v1, :cond_b

    return-void

    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Lcn/workbuddy/r1client/SessionController$14;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->lastTtsFrameMs:J
    invoke-static {v2}, Lcn/workbuddy/r1client/SessionController;->access$2500(Lcn/workbuddy/r1client/SessionController;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3a98

    cmp-long v4, v0, v2

    if-lez v4, :cond_43

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "TTS stream stalled "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "ms (no audio, no tts stop) -> server likely ended session, closing"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "R1CLIENT"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$14;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$500(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/XiaoZhiWs;

    move-result-object v0

    const-string v1, "tts-stale"

    invoke-virtual {v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->close(Ljava/lang/String;)V

    return-void

    :cond_43
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$14;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$300(Lcn/workbuddy/r1client/SessionController;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
