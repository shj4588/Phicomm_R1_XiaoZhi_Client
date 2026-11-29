.class Lcn/workbuddy/r1client/PlayerBridge$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$artist:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/PlayerBridge$8;->val$title:Ljava/lang/String;

    iput-object p2, p0, Lcn/workbuddy/r1client/PlayerBridge$8;->val$artist:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcn/workbuddy/r1client/PlayerBridge$8;->val$title:Ljava/lang/String;

    iget-object v1, p0, Lcn/workbuddy/r1client/PlayerBridge$8;->val$artist:Ljava/lang/String;

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->ridOf(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    invoke-static {v0, v1}, Lcn/workbuddy/r1client/PlayerBridge;->access$1900(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    aget-object v3, v0, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aget-object v0, v0, v2

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->picOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v0}, Lcn/workbuddy/r1client/PlayerBridge;->access$2000(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_48

    iget-object v1, p0, Lcn/workbuddy/r1client/PlayerBridge$8;->val$title:Ljava/lang/String;

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->songKey(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1}, Lcn/workbuddy/r1client/PlayerBridge;->access$2100(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->curTitle()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->songKey(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2}, Lcn/workbuddy/r1client/PlayerBridge;->access$2100(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    # setter for: Lcn/workbuddy/r1client/PlayerBridge;->curPic:Ljava/lang/String;
    invoke-static {v0}, Lcn/workbuddy/r1client/PlayerBridge;->access$2202(Ljava/lang/String;)Ljava/lang/String;
    :try_end_48
    .catchall {:try_start_0 .. :try_end_48} :catchall_48

    :catchall_48
    :cond_48
    return-void
.end method
