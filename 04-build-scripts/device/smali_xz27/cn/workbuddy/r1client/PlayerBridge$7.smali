.class Lcn/workbuddy/r1client/PlayerBridge$7;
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
    .registers 3

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->loadIndex()V
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$800()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "web: reload music index -> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lcn/workbuddy/r1client/PlayerBridge;->indexUrl:Ljava/lang/String;
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$1800()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method
