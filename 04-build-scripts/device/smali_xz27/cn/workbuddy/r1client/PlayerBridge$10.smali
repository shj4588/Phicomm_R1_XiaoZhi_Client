.class Lcn/workbuddy/r1client/PlayerBridge$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$onPlaying:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/PlayerBridge$10;->val$onPlaying:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v0, "PlayerBridge"

    const-string v1, "GetTransportInfo -> "

    :try_start_4
    const-string v2, "GetTransportInfo"

    const-string v3, "<u:GetTransportInfo xmlns:u=\"urn:schemas-upnp-org:service:AVTransport:1\"><InstanceID>0</InstanceID></u:GetTransportInfo>"

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->avt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2, v3}, Lcn/workbuddy/r1client/PlayerBridge;->access$2400(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "CurrentTransportState"

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->tag(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2, v3}, Lcn/workbuddy/r1client/PlayerBridge;->access$2500(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    # setter for: Lcn/workbuddy/r1client/PlayerBridge;->dlnaState:Ljava/lang/String;
    invoke-static {v2}, Lcn/workbuddy/r1client/PlayerBridge;->access$1202(Ljava/lang/String;)Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "PLAYING"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_45

    const/4 v1, 0x1

    # setter for: Lcn/workbuddy/r1client/PlayerBridge;->softPlaying:Z
    invoke-static {v1}, Lcn/workbuddy/r1client/PlayerBridge;->access$302(Z)Z

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object v2, p0, Lcn/workbuddy/r1client/PlayerBridge$10;->val$onPlaying:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3e
    .catchall {:try_start_4 .. :try_end_3e} :catchall_3f

    goto :goto_45

    :catchall_3f
    move-exception v1

    const-string v2, "queryPlayingAsync failed: "

    .line 0
    invoke-static {v2, v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_45
    :goto_45
    return-void
.end method
