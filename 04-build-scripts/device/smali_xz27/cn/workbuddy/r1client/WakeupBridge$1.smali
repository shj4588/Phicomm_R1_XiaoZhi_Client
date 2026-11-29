.class Lcn/workbuddy/r1client/WakeupBridge$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/WakeupBridge;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/WakeupBridge;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/WakeupBridge$1;->this$0:Lcn/workbuddy/r1client/WakeupBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    const-string v0, "R1WakeupReceiver@"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    :try_start_6
    const-string v2, "notifyMsg"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_85

    const-string v2, "sendMessage"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_85

    const-string v2, "onMessage"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    goto :goto_85

    :cond_1f
    const-string v2, "equals"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v2, :cond_38

    if-eqz p3, :cond_30

    array-length v0, p3

    if-lez v0, :cond_30

    aget-object v3, p3, v4

    :cond_30
    if-ne p1, v3, :cond_33

    const/4 v4, 0x1

    :cond_33
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_38
    const-string p3, "hashCode"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_49

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_49
    const-string p3, "toString"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_66

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_66
    const-string p1, "asBinder"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6f

    return-object v3

    :cond_6f
    const-string p1, "describeContents"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7c

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_7c
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    # invokes: Lcn/workbuddy/r1client/WakeupBridge;->primitiveDefault(Ljava/lang/Class;)Ljava/lang/Object;
    invoke-static {p1}, Lcn/workbuddy/r1client/WakeupBridge;->access$100(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_85
    :goto_85
    iget-object p1, p0, Lcn/workbuddy/r1client/WakeupBridge$1;->this$0:Lcn/workbuddy/r1client/WakeupBridge;

    # invokes: Lcn/workbuddy/r1client/WakeupBridge;->handleMessage(Ljava/lang/reflect/Method;[Ljava/lang/Object;)V
    invoke-static {p1, p2, p3}, Lcn/workbuddy/r1client/WakeupBridge;->access$000(Lcn/workbuddy/r1client/WakeupBridge;Ljava/lang/reflect/Method;[Ljava/lang/Object;)V

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    # invokes: Lcn/workbuddy/r1client/WakeupBridge;->primitiveDefault(Ljava/lang/Class;)Ljava/lang/Object;
    invoke-static {p1}, Lcn/workbuddy/r1client/WakeupBridge;->access$100(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1
    :try_end_92
    .catchall {:try_start_6 .. :try_end_92} :catchall_93

    return-object p1

    :catchall_93
    move-exception p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "receiver.invoke("

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") threw"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "R1CLIENT"

    invoke-static {v0, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    # invokes: Lcn/workbuddy/r1client/WakeupBridge;->primitiveDefault(Ljava/lang/Class;)Ljava/lang/Object;
    invoke-static {p1}, Lcn/workbuddy/r1client/WakeupBridge;->access$100(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
