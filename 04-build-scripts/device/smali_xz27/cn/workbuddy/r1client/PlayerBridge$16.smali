.class Lcn/workbuddy/r1client/PlayerBridge$16;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$ep:I

.field final synthetic val$posSec:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    iput p1, p0, Lcn/workbuddy/r1client/PlayerBridge$16;->val$posSec:I

    iput p2, p0, Lcn/workbuddy/r1client/PlayerBridge$16;->val$ep:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    const-string v0, "PlayerBridge"

    const-string v1, "askPlayerResumeSeek pos="

    const-string v2, "http://127.0.0.1:8080/api/ab/resume?pos="

    const-wide/16 v3, 0x12c

    :try_start_8
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/workbuddy/r1client/PlayerBridge$16;->val$posSec:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "&ep="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcn/workbuddy/r1client/PlayerBridge$16;->val$ep:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x10000

    const-wide/16 v4, 0xfa0

    const/16 v6, 0x9c4

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->httpGet(Ljava/lang/String;IIJ)Ljava/lang/String;
    invoke-static {v2, v6, v3, v4, v5}, Lcn/workbuddy/r1client/PlayerBridge;->access$2900(Ljava/lang/String;IIJ)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcn/workbuddy/r1client/PlayerBridge$16;->val$posSec:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "s ep="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcn/workbuddy/r1client/PlayerBridge$16;->val$ep:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " => "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_50
    .catchall {:try_start_8 .. :try_end_50} :catchall_51

    goto :goto_57

    :catchall_51
    move-exception v1

    const-string v2, "askPlayerResumeSeek: "

    .line 0
    invoke-static {v2, v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_57
    return-void
.end method
