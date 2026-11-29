.class Lcn/workbuddy/r1client/XzBootstrap$8$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcn/workbuddy/r1client/KwsEngine$OnKeyword;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/XzBootstrap$8;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XzBootstrap$8;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XzBootstrap$8$1;->this$0:Lcn/workbuddy/r1client/XzBootstrap$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKeyword(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcn/workbuddy/r1client/XzBootstrap$8$1;->this$0:Lcn/workbuddy/r1client/XzBootstrap$8;

    iget-object v0, v0, Lcn/workbuddy/r1client/XzBootstrap$8;->val$h:Landroid/os/Handler;

    new-instance v1, Lcn/workbuddy/r1client/XzBootstrap$8$1$1;

    invoke-direct {v1, p0, p1}, Lcn/workbuddy/r1client/XzBootstrap$8$1$1;-><init>(Lcn/workbuddy/r1client/XzBootstrap$8$1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
