.class Lcn/workbuddy/r1client/WakeupBridge$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/WakeupBridge;

.field final synthetic val$word:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/WakeupBridge;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/WakeupBridge$2;->this$0:Lcn/workbuddy/r1client/WakeupBridge;

    iput-object p2, p0, Lcn/workbuddy/r1client/WakeupBridge$2;->val$word:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/WakeupBridge$2;->this$0:Lcn/workbuddy/r1client/WakeupBridge;

    # getter for: Lcn/workbuddy/r1client/WakeupBridge;->cb:Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;
    invoke-static {v0}, Lcn/workbuddy/r1client/WakeupBridge;->access$200(Lcn/workbuddy/r1client/WakeupBridge;)Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;

    move-result-object v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcn/workbuddy/r1client/WakeupBridge$2;->this$0:Lcn/workbuddy/r1client/WakeupBridge;

    # getter for: Lcn/workbuddy/r1client/WakeupBridge;->cb:Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;
    invoke-static {v0}, Lcn/workbuddy/r1client/WakeupBridge;->access$200(Lcn/workbuddy/r1client/WakeupBridge;)Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;

    move-result-object v0

    iget-object v1, p0, Lcn/workbuddy/r1client/WakeupBridge$2;->val$word:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;->onWakeup(Ljava/lang/String;)V

    :cond_13
    return-void
.end method
