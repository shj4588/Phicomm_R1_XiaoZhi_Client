.class Lcn/workbuddy/r1client/UscTap$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$ctx:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/UscTap$1;->val$ctx:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-wide/16 v0, 0x190

    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_5

    :catchall_5
    iget-object v0, p0, Lcn/workbuddy/r1client/UscTap$1;->val$ctx:Ljava/lang/Object;

    invoke-static {v0}, Lcn/workbuddy/r1client/UscTap;->enterAsr(Ljava/lang/Object;)Z

    return-void
.end method
