.class Lcn/workbuddy/r1client/ProgKeeper$1;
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
    .registers 4

    const-wide/16 v0, 0x1f40

    :goto_2
    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_5

    :catchall_5
    :try_start_5
    # invokes: Lcn/workbuddy/r1client/ProgKeeper;->tick()V
    invoke-static {}, Lcn/workbuddy/r1client/ProgKeeper;->access$000()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    goto :goto_11

    :catchall_9
    move-exception v0

    const-string v1, "tick: "

    const-string v2, "R1ProgKeeper"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_11
    const-wide/32 v0, 0x15f90

    goto :goto_2
.end method
