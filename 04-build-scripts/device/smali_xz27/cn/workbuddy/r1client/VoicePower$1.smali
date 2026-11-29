.class Lcn/workbuddy/r1client/VoicePower$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$delayMs:J

.field final synthetic val$why:Ljava/lang/String;


# direct methods
.method constructor <init>(JLjava/lang/String;)V
    .registers 4

    iput-wide p1, p0, Lcn/workbuddy/r1client/VoicePower$1;->val$delayMs:J

    iput-object p3, p0, Lcn/workbuddy/r1client/VoicePower$1;->val$why:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    :try_start_0
    iget-wide v0, p0, Lcn/workbuddy/r1client/VoicePower$1;->val$delayMs:J

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_5

    :catchall_5
    iget-object v0, p0, Lcn/workbuddy/r1client/VoicePower$1;->val$why:Ljava/lang/String;

    # invokes: Lcn/workbuddy/r1client/VoicePower;->apply(Ljava/lang/String;)V
    invoke-static {v0}, Lcn/workbuddy/r1client/VoicePower;->access$000(Ljava/lang/String;)V

    return-void
.end method
