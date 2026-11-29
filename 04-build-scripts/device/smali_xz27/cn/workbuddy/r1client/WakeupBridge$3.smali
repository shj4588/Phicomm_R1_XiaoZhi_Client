.class Lcn/workbuddy/r1client/WakeupBridge$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$arg:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/WakeupBridge$3;->val$arg:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v0, "R1CLIENT"

    const-string v1, "[tail-kick] play => "

    :try_start_4
    iget-object v2, p0, Lcn/workbuddy/r1client/WakeupBridge$3;->val$arg:Lorg/json/JSONObject;

    invoke-static {v2}, Lcn/workbuddy/r1client/ProgPlay;->play(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_14

    const-string v2, "ab_play"

    iget-object v3, p0, Lcn/workbuddy/r1client/WakeupBridge$3;->val$arg:Lorg/json/JSONObject;

    invoke-static {v2, v3}, Lcn/workbuddy/r1client/PlayerBridge;->dispatch(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    :cond_14
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catchall {:try_start_4 .. :try_end_23} :catchall_24

    goto :goto_2a

    :catchall_24
    move-exception v1

    const-string v2, "[tail-kick] dispatch: "

    .line 0
    invoke-static {v2, v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_2a
    return-void
.end method
