.class Lcn/workbuddy/r1client/PlayerBridge$11$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/PlayerBridge$11;

.field final synthetic val$p:Z


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/PlayerBridge$11;Z)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/PlayerBridge$11$1;->this$0:Lcn/workbuddy/r1client/PlayerBridge$11;

    iput-boolean p2, p0, Lcn/workbuddy/r1client/PlayerBridge$11$1;->val$p:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/PlayerBridge$11$1;->this$0:Lcn/workbuddy/r1client/PlayerBridge$11;

    iget-object v0, v0, Lcn/workbuddy/r1client/PlayerBridge$11;->val$cb:Lcn/workbuddy/r1client/PlayerBridge$StateCallback;

    iget-boolean v1, p0, Lcn/workbuddy/r1client/PlayerBridge$11$1;->val$p:Z

    invoke-interface {v0, v1}, Lcn/workbuddy/r1client/PlayerBridge$StateCallback;->onResult(Z)V

    return-void
.end method
