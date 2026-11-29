.class Lcn/workbuddy/r1client/XzBootstrap$8$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$1:Lcn/workbuddy/r1client/XzBootstrap$8$1;

.field final synthetic val$kw:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XzBootstrap$8$1;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/XzBootstrap$8$1$1;->this$1:Lcn/workbuddy/r1client/XzBootstrap$8$1;

    iput-object p2, p0, Lcn/workbuddy/r1client/XzBootstrap$8$1$1;->val$kw:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v1, p0, Lcn/workbuddy/r1client/XzBootstrap$8$1$1;->val$kw:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcn/workbuddy/r1client/SessionController;->onKeyword(Ljava/lang/String;)V

    :cond_b
    return-void
.end method
