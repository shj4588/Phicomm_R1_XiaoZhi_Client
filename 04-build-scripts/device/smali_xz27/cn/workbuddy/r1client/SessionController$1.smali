.class Lcn/workbuddy/r1client/SessionController$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private polls:I

.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$1;->this$0:Lcn/workbuddy/r1client/SessionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lcn/workbuddy/r1client/SessionController$1;->polls:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$1;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->state:Lcn/workbuddy/r1client/SessionController$State;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$000(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/SessionController$State;

    move-result-object v0

    sget-object v1, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_76

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$1;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->farewellActive:Z
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$100(Lcn/workbuddy/r1client/SessionController;)Z

    move-result v0

    if-nez v0, :cond_14

    goto :goto_76

    :cond_14
    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$1;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->player:Lcn/workbuddy/r1client/TtsPlayer;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$200(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/TtsPlayer;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Lcn/workbuddy/r1client/TtsPlayer;->isPlaying()Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-virtual {v0}, Lcn/workbuddy/r1client/TtsPlayer;->isDrained()Z

    move-result v0

    if-nez v0, :cond_2b

    const/4 v0, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    if-eqz v0, :cond_43

    iget v0, p0, Lcn/workbuddy/r1client/SessionController$1;->polls:I

    const/16 v3, 0x14

    if-ge v0, v3, :cond_43

    add-int/2addr v0, v1

    iput v0, p0, Lcn/workbuddy/r1client/SessionController$1;->polls:I

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$1;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->main:Landroid/os/Handler;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$300(Lcn/workbuddy/r1client/SessionController;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_43
    iput v2, p0, Lcn/workbuddy/r1client/SessionController$1;->polls:I

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$1;->this$0:Lcn/workbuddy/r1client/SessionController;

    # setter for: Lcn/workbuddy/r1client/SessionController;->farewellActive:Z
    invoke-static {v0, v2}, Lcn/workbuddy/r1client/SessionController;->access$102(Lcn/workbuddy/r1client/SessionController;Z)Z

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$1;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->endCloseReason:Ljava/lang/String;
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionController;->access$400(Lcn/workbuddy/r1client/SessionController;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController$1;->this$0:Lcn/workbuddy/r1client/SessionController;

    const-string v2, "farewell"

    # setter for: Lcn/workbuddy/r1client/SessionController;->endCloseReason:Ljava/lang/String;
    invoke-static {v1, v2}, Lcn/workbuddy/r1client/SessionController;->access$402(Lcn/workbuddy/r1client/SessionController;Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "one-shot"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_62

    const-string v1, "one-shot mode: reply played -> closing session (\u8fde\u7eed\u5bf9\u8bdd\u5df2\u5173\uff0c\u4e0d\u518d\u8046\u542c)"

    goto :goto_64

    :cond_62
    const-string v1, "server farewell playback done -> closing session (server already ended it; next wake = fresh session)"

    :goto_64
    const-string v2, "R1CLIENT"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController$1;->this$0:Lcn/workbuddy/r1client/SessionController;

    # getter for: Lcn/workbuddy/r1client/SessionController;->ws:Lcn/workbuddy/r1client/XiaoZhiWs;
    invoke-static {v1}, Lcn/workbuddy/r1client/SessionController;->access$500(Lcn/workbuddy/r1client/SessionController;)Lcn/workbuddy/r1client/XiaoZhiWs;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->close(Ljava/lang/String;)V

    return-void

    :cond_76
    :goto_76
    iput v2, p0, Lcn/workbuddy/r1client/SessionController$1;->polls:I

    return-void
.end method
