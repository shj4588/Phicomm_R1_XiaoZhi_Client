.class Lcn/workbuddy/r1client/PlayerBridge$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$delayMs:J

.field final synthetic val$times:I

.field final synthetic val$why:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;IJ)V
    .registers 5

    iput-object p1, p0, Lcn/workbuddy/r1client/PlayerBridge$1;->val$why:Ljava/lang/String;

    iput p2, p0, Lcn/workbuddy/r1client/PlayerBridge$1;->val$times:I

    iput-wide p3, p0, Lcn/workbuddy/r1client/PlayerBridge$1;->val$delayMs:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->isSessionActive()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcn/workbuddy/r1client/PlayerBridge$1;->val$why:Ljava/lang/String;

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->awaitTtsSilent(Ljava/lang/String;)V
    invoke-static {v0}, Lcn/workbuddy/r1client/PlayerBridge;->access$000(Ljava/lang/String;)V

    :cond_b
    const/4 v0, 0x0

    :cond_c
    iget v1, p0, Lcn/workbuddy/r1client/PlayerBridge$1;->val$times:I

    if-ge v0, v1, :cond_7e

    if-nez v0, :cond_1b

    :try_start_12
    iget-wide v1, p0, Lcn/workbuddy/r1client/PlayerBridge$1;->val$delayMs:J

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->firstKickDelay(J)J
    invoke-static {v1, v2}, Lcn/workbuddy/r1client/PlayerBridge;->access$100(J)J

    move-result-wide v1

    goto :goto_1d

    :catchall_19
    nop

    goto :goto_20

    :cond_1b
    const-wide/16 v1, 0x3e8

    :goto_1d
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_20
    .catchall {:try_start_12 .. :try_end_20} :catchall_19

    :goto_20
    const/4 v1, 0x3

    const/4 v2, 0x0

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->msg(ILjava/lang/String;)Z
    invoke-static {v1, v2}, Lcn/workbuddy/r1client/PlayerBridge;->access$200(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2c

    const/4 v2, 0x1

    # setter for: Lcn/workbuddy/r1client/PlayerBridge;->softPlaying:Z
    invoke-static {v2}, Lcn/workbuddy/r1client/PlayerBridge;->access$302(Z)Z

    :cond_2c
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "kick play ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcn/workbuddy/r1client/PlayerBridge$1;->val$why:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ") #"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_4c

    const-string v1, "sent"

    goto :goto_4e

    :cond_4c
    const-string v1, "msgcenter FAIL"

    :goto_4e
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const-wide/16 v1, 0x4b0

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->musicActiveWithin(J)Z
    invoke-static {v1, v2}, Lcn/workbuddy/r1client/PlayerBridge;->access$400(J)Z

    move-result v1

    if-eqz v1, :cond_c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/workbuddy/r1client/PlayerBridge$1;->val$why:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "): #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u540e\u5df2\u5728\u51fa\u58f0 \u21d2 \u505c\u6b62\u8865\u8e22\uff08\u907f\u514d\u91cd\u5f00\u58f0\u5361\u89c1\u5e95\uff09"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_7e
    return-void
.end method
