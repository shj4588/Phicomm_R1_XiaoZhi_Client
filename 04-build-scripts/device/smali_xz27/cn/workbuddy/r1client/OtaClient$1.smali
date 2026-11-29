.class Lcn/workbuddy/r1client/OtaClient$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/OtaClient;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/OtaClient;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/OtaClient$1;->this$0:Lcn/workbuddy/r1client/OtaClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    const-string v0, "R1CLIENT"

    const/4 v1, 0x1

    :goto_3
    const/4 v2, 0x3

    if-gt v1, v2, :cond_8b

    :try_start_6
    iget-object v3, p0, Lcn/workbuddy/r1client/OtaClient$1;->this$0:Lcn/workbuddy/r1client/OtaClient;

    # invokes: Lcn/workbuddy/r1client/OtaClient;->doFetch()Z
    invoke-static {v3}, Lcn/workbuddy/r1client/OtaClient;->access$000(Lcn/workbuddy/r1client/OtaClient;)Z

    move-result v3
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_d

    goto :goto_44

    :catchall_d
    move-exception v3

    const-string v4, "OTA fetch threw"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "OTA exception: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v4, p0, Lcn/workbuddy/r1client/OtaClient$1;->this$0:Lcn/workbuddy/r1client/OtaClient;

    # getter for: Lcn/workbuddy/r1client/OtaClient;->cb:Lcn/workbuddy/r1client/OtaClient$Callback;
    invoke-static {v4}, Lcn/workbuddy/r1client/OtaClient;->access$100(Lcn/workbuddy/r1client/OtaClient;)Lcn/workbuddy/r1client/OtaClient$Callback;

    move-result-object v4

    if-eqz v4, :cond_43

    iget-object v4, p0, Lcn/workbuddy/r1client/OtaClient$1;->this$0:Lcn/workbuddy/r1client/OtaClient;

    # getter for: Lcn/workbuddy/r1client/OtaClient;->cb:Lcn/workbuddy/r1client/OtaClient$Callback;
    invoke-static {v4}, Lcn/workbuddy/r1client/OtaClient;->access$100(Lcn/workbuddy/r1client/OtaClient;)Lcn/workbuddy/r1client/OtaClient$Callback;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "exception: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Lcn/workbuddy/r1client/OtaClient$Callback;->onFail(Ljava/lang/String;)V

    :cond_43
    const/4 v3, 0x0

    :goto_44
    if-eqz v3, :cond_47

    return-void

    :cond_47
    if-ge v1, v2, :cond_87

    const-wide/16 v2, 0x1388

    int-to-long v4, v1

    mul-long v4, v4, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "OTA retry in "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "ms"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "ms (attempt "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "/3)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :try_start_82
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_85
    .catch Ljava/lang/InterruptedException; {:try_start_82 .. :try_end_85} :catch_86

    goto :goto_87

    :catch_86
    return-void

    :cond_87
    :goto_87
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3

    :cond_8b
    return-void
.end method
