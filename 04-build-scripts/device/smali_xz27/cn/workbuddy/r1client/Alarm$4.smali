.class Lcn/workbuddy/r1client/Alarm$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$song:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/Alarm$4;->val$song:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcn/workbuddy/r1client/Alarm$4;->val$song:Lorg/json/JSONObject;

    # invokes: Lcn/workbuddy/r1client/Alarm;->playRing(Lorg/json/JSONObject;)V
    invoke-static {v0}, Lcn/workbuddy/r1client/Alarm;->access$300(Lorg/json/JSONObject;)V

    return-void
.end method
