.class Lcn/workbuddy/r1client/PlayerBridge$11;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$cb:Lcn/workbuddy/r1client/PlayerBridge$StateCallback;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/PlayerBridge$StateCallback;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/PlayerBridge$11;->val$cb:Lcn/workbuddy/r1client/PlayerBridge$StateCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "PlayerBridge"

    const-string v1, "GetTransportInfo -> "

    const/4 v2, 0x0

    :try_start_5
    const-string v3, "GetTransportInfo"

    const-string v4, "<u:GetTransportInfo xmlns:u=\"urn:schemas-upnp-org:service:AVTransport:1\"><InstanceID>0</InstanceID></u:GetTransportInfo>"

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->avt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v3, v4}, Lcn/workbuddy/r1client/PlayerBridge;->access$2400(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "CurrentTransportState"

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->tag(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v3, v4}, Lcn/workbuddy/r1client/PlayerBridge;->access$2500(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    # setter for: Lcn/workbuddy/r1client/PlayerBridge;->dlnaState:Ljava/lang/String;
    invoke-static {v3}, Lcn/workbuddy/r1client/PlayerBridge;->access$1202(Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "PLAYING"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_38

    const/4 v1, 0x1

    # setter for: Lcn/workbuddy/r1client/PlayerBridge;->softPlaying:Z
    invoke-static {v1}, Lcn/workbuddy/r1client/PlayerBridge;->access$302(Z)Z
    :try_end_31
    .catchall {:try_start_5 .. :try_end_31} :catchall_32

    goto :goto_38

    :catchall_32
    move-exception v1

    const-string v3, "queryPlayingStateAsync failed: "

    .line 0
    invoke-static {v3, v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 0
    :cond_38
    :goto_38
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcn/workbuddy/r1client/PlayerBridge$11$1;

    invoke-direct {v1, p0, v2}, Lcn/workbuddy/r1client/PlayerBridge$11$1;-><init>(Lcn/workbuddy/r1client/PlayerBridge$11;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
