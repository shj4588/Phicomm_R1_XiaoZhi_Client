.class Lcn/workbuddy/r1client/XzBootstrap$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$h:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XzBootstrap$8;->val$h:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    const-string v0, "XZ"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    :try_start_6
    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->r1LibDir:Ljava/lang/String;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$400()Ljava/lang/String;

    move-result-object v3

    # invokes: Lcn/workbuddy/r1client/XzBootstrap;->injectNativeLibDir(Ljava/lang/String;)V
    invoke-static {v3}, Lcn/workbuddy/r1client/XzBootstrap;->access$500(Ljava/lang/String;)V

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->r1Apk:Ljava/lang/String;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$600()Ljava/lang/String;

    move-result-object v3

    # invokes: Lcn/workbuddy/r1client/XzBootstrap;->injectAssets(Ljava/lang/String;)V
    invoke-static {v3}, Lcn/workbuddy/r1client/XzBootstrap;->access$700(Ljava/lang/String;)V

    new-instance v3, Lcn/workbuddy/r1client/KwsEngine;

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->app:Landroid/content/Context;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$900()Landroid/content/Context;

    move-result-object v4

    new-instance v5, Lcn/workbuddy/r1client/XzBootstrap$8$1;

    invoke-direct {v5, p0}, Lcn/workbuddy/r1client/XzBootstrap$8$1;-><init>(Lcn/workbuddy/r1client/XzBootstrap$8;)V

    invoke-direct {v3, v4, v5}, Lcn/workbuddy/r1client/KwsEngine;-><init>(Landroid/content/Context;Lcn/workbuddy/r1client/KwsEngine$OnKeyword;)V

    # setter for: Lcn/workbuddy/r1client/XzBootstrap;->kws:Lcn/workbuddy/r1client/KwsEngine;
    invoke-static {v3}, Lcn/workbuddy/r1client/XzBootstrap;->access$802(Lcn/workbuddy/r1client/KwsEngine;)Lcn/workbuddy/r1client/KwsEngine;

    # getter for: Lcn/workbuddy/r1client/XzBootstrap;->kws:Lcn/workbuddy/r1client/KwsEngine;
    invoke-static {}, Lcn/workbuddy/r1client/XzBootstrap;->access$800()Lcn/workbuddy/r1client/KwsEngine;

    move-result-object v3

    invoke-virtual {v3}, Lcn/workbuddy/r1client/KwsEngine;->init()Z

    move-result v3
    :try_end_2d
    .catchall {:try_start_6 .. :try_end_2d} :catchall_2e

    goto :goto_46

    :catchall_2e
    move-exception v3

    const-string v4, "kws init threw (java-level)"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "kws init threw: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const/4 v3, 0x0

    :goto_46
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "kws init="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " ("

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v1

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "ms)"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/XzBootstrap$8;->val$h:Landroid/os/Handler;

    new-instance v1, Lcn/workbuddy/r1client/XzBootstrap$8$2;

    invoke-direct {v1, p0, v3}, Lcn/workbuddy/r1client/XzBootstrap$8$2;-><init>(Lcn/workbuddy/r1client/XzBootstrap$8;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
