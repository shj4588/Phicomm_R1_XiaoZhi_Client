.class Lcn/workbuddy/r1client/PlayerBridge$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$dbgTitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/PlayerBridge$5;->val$dbgTitle:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->restorePlayState()V
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$700()V

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->loadIndex()V
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$800()V

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->msgReady()Z
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$900()Z

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->discover()Z
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$1000()Z

    move-result v0

    if-eqz v0, :cond_2d

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dlna warm up ok: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lcn/workbuddy/r1client/PlayerBridge;->avtUrl:Ljava/lang/String;
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$1100()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v0, Lcn/workbuddy/r1client/PlayerBridge$5$1;

    invoke-direct {v0, p0}, Lcn/workbuddy/r1client/PlayerBridge$5$1;-><init>(Lcn/workbuddy/r1client/PlayerBridge$5;)V

    invoke-static {v0}, Lcn/workbuddy/r1client/PlayerBridge;->queryPlayingStateAsync(Lcn/workbuddy/r1client/PlayerBridge$StateCallback;)V

    goto :goto_32

    :cond_2d
    const-string v0, "dlna warm up FAIL (will retry on call)"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :goto_32
    iget-object v0, p0, Lcn/workbuddy/r1client/PlayerBridge$5;->val$dbgTitle:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_6c

    const-wide/16 v0, 0xbb8

    :try_start_3c
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_3f

    :catchall_3f
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_44
    const-string v1, "title"

    iget-object v2, p0, Lcn/workbuddy/r1client/PlayerBridge$5;->val$dbgTitle:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4b
    .catchall {:try_start_44 .. :try_end_4b} :catchall_4b

    :catchall_4b
    const-string v1, "play_song"

    invoke-static {v1, v0}, Lcn/workbuddy/r1client/PlayerBridge;->dispatch(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dbg_play \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/workbuddy/r1client/PlayerBridge$5;->val$dbgTitle:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_6c
    return-void
.end method
