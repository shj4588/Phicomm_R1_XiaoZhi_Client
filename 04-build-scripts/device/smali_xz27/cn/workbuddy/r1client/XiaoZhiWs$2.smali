.class Lcn/workbuddy/r1client/XiaoZhiWs$2;
.super Lokhttp3/WebSocketListener;
.source "SourceFile"


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XiaoZhiWs;I)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    iput p2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->val$gen:I

    invoke-direct {p0}, Lokhttp3/WebSocketListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onClosed(Lokhttp3/WebSocket;ILjava/lang/String;)V
    .registers 7

    iget p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->val$gen:I

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->connGen:I
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$000(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    move-result v0

    if-eq p1, v0, :cond_b

    return-void

    :cond_b
    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->open:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$200(Lcn/workbuddy/r1client/XiaoZhiWs;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    const/4 v0, 0x0

    # setter for: Lcn/workbuddy/r1client/XiaoZhiWs;->ws:Lokhttp3/WebSocket;
    invoke-static {p1, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$102(Lcn/workbuddy/r1client/XiaoZhiWs;Lokhttp3/WebSocket;)Lokhttp3/WebSocket;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "uplink summary: sent="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkSent:I
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$500(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " fail="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$600(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ws closed code="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " reason="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "R1CLIENT"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "code="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;
    invoke-static {p2}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$900(Lcn/workbuddy/r1client/XiaoZhiWs;)Landroid/os/Handler;

    move-result-object p2

    new-instance p3, Lcn/workbuddy/r1client/XiaoZhiWs$2$4;

    invoke-direct {p3, p0, p1}, Lcn/workbuddy/r1client/XiaoZhiWs$2$4;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs$2;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onFailure(Lokhttp3/WebSocket;Ljava/lang/Throwable;Lokhttp3/Response;)V
    .registers 7

    iget p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->val$gen:I

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->connGen:I
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$000(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    move-result v0

    if-eq p1, v0, :cond_b

    return-void

    :cond_b
    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->open:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$200(Lcn/workbuddy/r1client/XiaoZhiWs;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    const/4 v0, 0x0

    # setter for: Lcn/workbuddy/r1client/XiaoZhiWs;->ws:Lokhttp3/WebSocket;
    invoke-static {p1, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$102(Lcn/workbuddy/r1client/XiaoZhiWs;Lokhttp3/WebSocket;)Lokhttp3/WebSocket;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "uplink summary: sent="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkSent:I
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$500(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " fail="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$600(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    if-eqz p3, :cond_55

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "http="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Lokhttp3/Response;->code()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_57

    :cond_55
    const-string p1, ""

    :goto_57
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "ws failure "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " : "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v2, "R1CLIENT"

    invoke-static {v2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object p3, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;
    invoke-static {p3}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$900(Lcn/workbuddy/r1client/XiaoZhiWs;)Landroid/os/Handler;

    move-result-object p3

    new-instance v0, Lcn/workbuddy/r1client/XiaoZhiWs$2$3;

    invoke-direct {v0, p0, p1, p2}, Lcn/workbuddy/r1client/XiaoZhiWs$2$3;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs$2;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onMessage(Lokhttp3/WebSocket;Ljava/lang/String;)V
    .registers 4

    iget p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->val$gen:I

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->connGen:I
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$000(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    move-result v0

    if-ne p1, v0, :cond_f

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # invokes: Lcn/workbuddy/r1client/XiaoZhiWs;->handleText(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$1000(Lcn/workbuddy/r1client/XiaoZhiWs;Ljava/lang/String;)V

    :cond_f
    return-void
.end method

.method public onMessage(Lokhttp3/WebSocket;Lokio/ByteString;)V
    .registers 7

    iget p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->val$gen:I

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->connGen:I
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$000(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    move-result v0

    if-eq p1, v0, :cond_b

    return-void

    :cond_b
    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->binLogged:I
    invoke-static {p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$400(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    move-result p1

    const/4 v0, 0x2

    if-ge p1, v0, :cond_65

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # operator++ for: Lcn/workbuddy/r1client/XiaoZhiWs;->binLogged:I
    invoke-static {p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$408(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "<- bin#"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->binLogged:I
    invoke-static {v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$400(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lokio/ByteString;->size()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "B"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "R1CLIENT"

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->binLogged:I
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$400(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lokio/ByteString;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_65
    invoke-virtual {p2}, Lokio/ByteString;->toByteArray()[B

    move-result-object p1

    iget-object p2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;
    invoke-static {p2}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$900(Lcn/workbuddy/r1client/XiaoZhiWs;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcn/workbuddy/r1client/XiaoZhiWs$2$2;

    invoke-direct {v0, p0, p1}, Lcn/workbuddy/r1client/XiaoZhiWs$2$2;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs$2;[B)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onOpen(Lokhttp3/WebSocket;Lokhttp3/Response;)V
    .registers 5

    iget p2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->val$gen:I

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->connGen:I
    invoke-static {v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$000(Lcn/workbuddy/r1client/XiaoZhiWs;)I

    move-result v0

    if-eq p2, v0, :cond_12

    :try_start_a
    const-string p2, "stale"

    const/16 v0, 0x3e8

    invoke-interface {p1, v0, p2}, Lokhttp3/WebSocket;->close(ILjava/lang/String;)Z
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_11

    :catchall_11
    return-void

    :cond_12
    iget-object p2, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # setter for: Lcn/workbuddy/r1client/XiaoZhiWs;->ws:Lokhttp3/WebSocket;
    invoke-static {p2, p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$102(Lcn/workbuddy/r1client/XiaoZhiWs;Lokhttp3/WebSocket;)Lokhttp3/WebSocket;

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->open:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$200(Lcn/workbuddy/r1client/XiaoZhiWs;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    const-wide/16 v0, 0x3e8

    # setter for: Lcn/workbuddy/r1client/XiaoZhiWs;->reconnectBackoff:J
    invoke-static {p1, v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$302(Lcn/workbuddy/r1client/XiaoZhiWs;J)J

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    const/4 p2, 0x0

    # setter for: Lcn/workbuddy/r1client/XiaoZhiWs;->binLogged:I
    invoke-static {p1, p2}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$402(Lcn/workbuddy/r1client/XiaoZhiWs;I)I

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # setter for: Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkSent:I
    invoke-static {p1, p2}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$502(Lcn/workbuddy/r1client/XiaoZhiWs;I)I

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # setter for: Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I
    invoke-static {p1, p2}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$602(Lcn/workbuddy/r1client/XiaoZhiWs;I)I

    const-string p1, "R1CLIENT"

    const-string p2, "ws open"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # invokes: Lcn/workbuddy/r1client/XiaoZhiWs;->sendHello()V
    invoke-static {p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$700(Lcn/workbuddy/r1client/XiaoZhiWs;)V

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$2;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    # getter for: Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;
    invoke-static {p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->access$900(Lcn/workbuddy/r1client/XiaoZhiWs;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcn/workbuddy/r1client/XiaoZhiWs$2$1;

    invoke-direct {p2, p0}, Lcn/workbuddy/r1client/XiaoZhiWs$2$1;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs$2;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
