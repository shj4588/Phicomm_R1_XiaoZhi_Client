.class Lcn/workbuddy/r1client/WebConsole$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$mirror:Z

.field final synthetic val$s:Ljava/net/Socket;


# direct methods
.method constructor <init>(ZLjava/net/Socket;)V
    .registers 3

    iput-boolean p1, p0, Lcn/workbuddy/r1client/WebConsole$3;->val$mirror:Z

    iput-object p2, p0, Lcn/workbuddy/r1client/WebConsole$3;->val$s:Ljava/net/Socket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    # getter for: Lcn/workbuddy/r1client/WebConsole;->VIA_MIRROR:Ljava/lang/ThreadLocal;
    invoke-static {}, Lcn/workbuddy/r1client/WebConsole;->access$200()Ljava/lang/ThreadLocal;

    move-result-object v0

    iget-boolean v1, p0, Lcn/workbuddy/r1client/WebConsole$3;->val$mirror:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :try_start_d
    iget-object v0, p0, Lcn/workbuddy/r1client/WebConsole$3;->val$s:Ljava/net/Socket;

    # invokes: Lcn/workbuddy/r1client/WebConsole;->handle(Ljava/net/Socket;)V
    invoke-static {v0}, Lcn/workbuddy/r1client/WebConsole;->access$300(Ljava/net/Socket;)V
    :try_end_12
    .catchall {:try_start_d .. :try_end_12} :catchall_1a

    # getter for: Lcn/workbuddy/r1client/WebConsole;->VIA_MIRROR:Ljava/lang/ThreadLocal;
    invoke-static {}, Lcn/workbuddy/r1client/WebConsole;->access$200()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-void

    :catchall_1a
    move-exception v0

    # getter for: Lcn/workbuddy/r1client/WebConsole;->VIA_MIRROR:Ljava/lang/ThreadLocal;
    invoke-static {}, Lcn/workbuddy/r1client/WebConsole;->access$200()Ljava/lang/ThreadLocal;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    throw v0
.end method
