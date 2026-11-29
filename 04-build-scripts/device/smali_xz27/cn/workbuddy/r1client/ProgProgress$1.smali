.class Lcn/workbuddy/r1client/ProgProgress$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    const-wide/16 v0, 0x2710

    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_5

    :catchall_5
    const-wide/16 v0, 0x0

    const-string v2, ""

    :catchall_9
    :goto_9
    :try_start_9
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->playerFingerprint()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-lez v6, :cond_20

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_20

    const/4 v6, 0x1

    goto :goto_21

    :cond_20
    const/4 v6, 0x0

    :goto_21
    if-nez v6, :cond_2b

    sub-long v8, v4, v0

    const-wide/16 v10, 0x3a98

    cmp-long v12, v8, v10

    if-ltz v12, :cond_30

    :cond_2b
    # invokes: Lcn/workbuddy/r1client/ProgProgress;->tick()Z
    invoke-static {}, Lcn/workbuddy/r1client/ProgProgress;->access$000()Z

    move-result v7

    move-wide v0, v4

    :cond_30
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4
    :try_end_34
    .catchall {:try_start_9 .. :try_end_34} :catchall_3c

    if-lez v4, :cond_44

    if-nez v7, :cond_3a

    if-nez v6, :cond_44

    :cond_3a
    move-object v2, v3

    goto :goto_44

    :catchall_3c
    move-exception v3

    const-string v4, "tick: "

    const-string v5, "R1ProgPos"

    .line 0
    invoke-static {v4, v3, v5}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_44
    :goto_44
    const-wide/16 v3, 0x7d0

    .line 0
    :try_start_46
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_9

    goto :goto_9
.end method
