.class Lcn/workbuddy/r1client/MusicResume$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    # getter for: Lcn/workbuddy/r1client/MusicResume;->enabled:Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$000()Z

    move-result v0

    if-eqz v0, :cond_99

    # getter for: Lcn/workbuddy/r1client/MusicResume;->pending:Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$100()Z

    move-result v0

    if-eqz v0, :cond_99

    # getter for: Lcn/workbuddy/r1client/MusicResume;->userPaused:Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$200()Z

    move-result v0

    if-nez v0, :cond_99

    # getter for: Lcn/workbuddy/r1client/MusicResume;->fired:Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$300()Z

    move-result v0

    if-eqz v0, :cond_1a

    goto/16 :goto_99

    :cond_1a
    # invokes: Lcn/workbuddy/r1client/MusicResume;->ttsAudible()Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$400()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_46

    # getter for: Lcn/workbuddy/r1client/MusicResume;->resumeWaitMs:J
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$500()J

    move-result-wide v3

    const-wide/16 v5, 0x3a98

    cmp-long v0, v3, v5

    if-gez v0, :cond_46

    # getter for: Lcn/workbuddy/r1client/MusicResume;->resumeWaitMs:J
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$500()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-nez v0, :cond_39

    const-string v0, "music auto-resume: \u5c0f\u667a\u8fd8\u5728\u8bf4\u8bdd\uff08TTS \u672a\u64ad\u5b8c\uff09\u21d2 \u4e0d\u8bb8\u8d77\u64ad\uff0c\u7b49\u771f\u9759\u97f3"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_39
    const-wide/16 v0, 0xc8

    # += operator for: Lcn/workbuddy/r1client/MusicResume;->resumeWaitMs:J
    invoke-static {v0, v1}, Lcn/workbuddy/r1client/MusicResume;->access$514(J)J

    # invokes: Lcn/workbuddy/r1client/MusicResume;->handler()Landroid/os/Handler;
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$600()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_46
    # getter for: Lcn/workbuddy/r1client/MusicResume;->resumeWaitMs:J
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$500()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-lez v0, :cond_68

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "music auto-resume: TTS \u5df2\u9759\u97f3\uff08\u4e3a\u6b64\u591a\u7b49\u4e86 "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lcn/workbuddy/r1client/MusicResume;->resumeWaitMs:J
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$500()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "ms\uff09\u21d2 \u7acb\u5373\u8d77\u64ad"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_68
    # setter for: Lcn/workbuddy/r1client/MusicResume;->resumeWaitMs:J
    invoke-static {v1, v2}, Lcn/workbuddy/r1client/MusicResume;->access$502(J)J

    const/4 v0, 0x1

    # setter for: Lcn/workbuddy/r1client/MusicResume;->fired:Z
    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->access$302(Z)Z

    const/4 v0, 0x0

    # setter for: Lcn/workbuddy/r1client/MusicResume;->pending:Z
    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->access$102(Z)Z

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->resumeMusic()Z

    move-result v0

    const-string v1, "sent"

    if-eqz v0, :cond_7d

    move-object v2, v1

    goto :goto_7f

    :cond_7d
    const-string v2, "FAIL"

    :goto_7f
    const-string v3, "auto-resume -> "

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "R1CLIENT/Music"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_8d

    goto :goto_8f

    :cond_8d
    const-string v1, "msgcenter FAIL"

    :goto_8f
    const-string v0, "music auto-resume (\u5c0f\u667a\u8bf4\u5b8c\u8bdd\uff0c\u63a5\u56de\u5524\u9192\u65f6\u88ab\u6682\u505c\u7684\u64ad\u653e): "

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void

    :cond_99
    :goto_99
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "music auto-resume skip: enabled="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lcn/workbuddy/r1client/MusicResume;->enabled:Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$000()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " pending="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Lcn/workbuddy/r1client/MusicResume;->pending:Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$100()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " userPaused="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Lcn/workbuddy/r1client/MusicResume;->userPaused:Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$200()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " fired="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Lcn/workbuddy/r1client/MusicResume;->fired:Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$300()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method
