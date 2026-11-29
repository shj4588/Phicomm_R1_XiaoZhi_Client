.class Lcn/workbuddy/r1client/XzBootstrap$8$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/XzBootstrap$8;

.field final synthetic val$okF:Z


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XzBootstrap$8;Z)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/XzBootstrap$8$2;->this$0:Lcn/workbuddy/r1client/XzBootstrap$8;

    iput-boolean p2, p0, Lcn/workbuddy/r1client/XzBootstrap$8$2;->val$okF:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->session:Lcn/workbuddy/r1client/SessionController;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$100()Lcn/workbuddy/r1client/SessionController;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget-boolean v1, p0, Lcn/workbuddy/r1client/XzBootstrap$8$2;->val$okF:Z

    if-eqz v1, :cond_f

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->kws:Lcn/workbuddy/r1client/KwsEngine;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$800()Lcn/workbuddy/r1client/KwsEngine;

    move-result-object v1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    invoke-virtual {v0, v1}, Lcn/workbuddy/r1client/SessionController;->setKws(Lcn/workbuddy/r1client/KwsEngine;)V

    iget-boolean v1, p0, Lcn/workbuddy/r1client/XzBootstrap$8$2;->val$okF:Z

    if-eqz v1, :cond_1a

    invoke-virtual {v0}, Lcn/workbuddy/r1client/SessionController;->startAlwaysOnMic()V

    :cond_1a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "kws wired="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcn/workbuddy/r1client/XzBootstrap$8$2;->val$okF:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcn/workbuddy/r1client/XzBootstrap$8$2;->val$okF:Z

    if-eqz v1, :cond_2d

    const-string v1, " (mic -> always-on)"

    goto :goto_2f

    :cond_2d
    const-string v1, " (bus fallback)"

    :goto_2f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XZ"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
