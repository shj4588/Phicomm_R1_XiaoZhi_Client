.class Lcn/workbuddy/r1client/PlayerBridge$5$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcn/workbuddy/r1client/PlayerBridge$StateCallback;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/PlayerBridge$5;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/PlayerBridge$5;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/PlayerBridge$5$1;->this$0:Lcn/workbuddy/r1client/PlayerBridge$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Z)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "music warm-up: DLNA="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lcn/workbuddy/r1client/PlayerBridge;->dlnaState:Ljava/lang/String;
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$1200()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_13

    const-string p1, " \u21d2 \u63a2\u6d4b\u5230\u64ad\u653e\u4e2d"

    goto :goto_2b

    :cond_13
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, " \u21d2 \u6ca1\u5728\u64ad\uff08\u4fdd\u7559\u672c\u5730\u8bb0\u5f55\uff1a"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lcn/workbuddy/r1client/PlayerBridge;->softPlaying:Z
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->access$300()Z

    move-result v1

    if-eqz v1, :cond_23

    const-string v1, "\u5728\u64ad"

    goto :goto_25

    :cond_23
    const-string v1, "\u672a\u5728\u64ad"

    :goto_25
    const-string v2, "\uff09"

    .line 0
    invoke-static {p1, v1, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 0
    :goto_2b
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method
