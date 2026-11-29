.class Lcn/workbuddy/r1client/MusicResume$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcn/workbuddy/r1client/PlayerBridge$StateCallback;


# instance fields
.field final synthetic val$t0:J

.field final synthetic val$why:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;J)V
    .registers 4

    iput-object p1, p0, Lcn/workbuddy/r1client/MusicResume$2;->val$why:Ljava/lang/String;

    iput-wide p2, p0, Lcn/workbuddy/r1client/MusicResume$2;->val$t0:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Z)V
    .registers 9

    # getter for: Lcn/workbuddy/r1client/MusicResume;->enabled:Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$000()Z

    move-result v0

    const-string v1, "music yield-probe("

    if-eqz v0, :cond_74

    # getter for: Lcn/workbuddy/r1client/MusicResume;->userPaused:Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$200()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_74

    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcn/workbuddy/r1client/MusicResume$2;->val$t0:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xbb8

    const/4 v0, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_30

    # setter for: Lcn/workbuddy/r1client/MusicResume;->pending:Z
    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->access$102(Z)Z

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/MusicResume$2;->val$why:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") skip: DLNA \u8fd4\u56de\u592a\u6162\uff0c\u64a4\u9500\u8ba9\u8def\u6807\u8bb0"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_96

    :cond_30
    if-eqz p1, :cond_60

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->pauseMusic()Z

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "yield-probe("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/MusicResume$2;->val$why:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_4c

    const-string p1, "sent"

    goto :goto_4e

    :cond_4c
    const-string p1, "FAIL"

    :goto_4e
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "R1CLIENT/Music"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcn/workbuddy/r1client/MusicResume$2;->val$why:Ljava/lang/String;

    invoke-static {p1}, Lcn/workbuddy/r1client/MusicResume;->markPaused(Ljava/lang/String;)V

    goto :goto_73

    :cond_60
    # setter for: Lcn/workbuddy/r1client/MusicResume;->pending:Z
    invoke-static {v0}, Lcn/workbuddy/r1client/MusicResume;->access$102(Z)Z

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/MusicResume$2;->val$why:Ljava/lang/String;

    const-string v1, ") -> DLNA \u8bf4\u6ca1\u5728\u64ad\uff0c\u64a4\u9500\u8ba9\u8def\u6807\u8bb0\uff08\u4e0d\u6682\u505c\u4e5f\u4e0d\u6062\u590d\uff09\uff1b\u6ce8\u610f DLNA \u5bf9 player \u81ea\u5df1\u7684\u64ad\u653e\u6052\u62a5 NO_MEDIA_PRESENT\uff0c\u9634\u6027**\u4e0d\u80fd**\u8bc1\u660e\u6ca1\u5728\u64ad"

    .line 0
    invoke-static {p1, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 0
    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :goto_73
    return-void

    :cond_74
    :goto_74
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/MusicResume$2;->val$why:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") skip: enabled="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Lcn/workbuddy/r1client/MusicResume;->enabled:Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$000()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " userPaused="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # getter for: Lcn/workbuddy/r1client/MusicResume;->userPaused:Z
    invoke-static {}, Lcn/workbuddy/r1client/MusicResume;->access$200()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    :goto_96
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method
