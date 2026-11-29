.class Lcn/workbuddy/r1client/SessionController$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/SessionController;

.field final synthetic val$pcm:[B

.field final synthetic val$probe:[B


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/SessionController;[B[B)V
    .registers 4

    iput-object p1, p0, Lcn/workbuddy/r1client/SessionController$2;->this$0:Lcn/workbuddy/r1client/SessionController;

    iput-object p2, p0, Lcn/workbuddy/r1client/SessionController$2;->val$pcm:[B

    iput-object p3, p0, Lcn/workbuddy/r1client/SessionController$2;->val$probe:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$2;->this$0:Lcn/workbuddy/r1client/SessionController;

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController$2;->val$pcm:[B

    const/4 v2, 0x1

    const-string v3, "uplink dump written"

    const-string v4, "r1-uplink.wav"

    # invokes: Lcn/workbuddy/r1client/SessionController;->writeWavFile(Ljava/lang/String;[BILjava/lang/String;)V
    invoke-static {v0, v4, v1, v2, v3}, Lcn/workbuddy/r1client/SessionController;->access$600(Lcn/workbuddy/r1client/SessionController;Ljava/lang/String;[BILjava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/SessionController$2;->val$probe:[B

    if-eqz v0, :cond_1a

    iget-object v1, p0, Lcn/workbuddy/r1client/SessionController$2;->this$0:Lcn/workbuddy/r1client/SessionController;

    const/4 v2, 0x2

    const-string v3, "stereo probe written"

    const-string v4, "r1-probe.wav"

    # invokes: Lcn/workbuddy/r1client/SessionController;->writeWavFile(Ljava/lang/String;[BILjava/lang/String;)V
    invoke-static {v1, v4, v0, v2, v3}, Lcn/workbuddy/r1client/SessionController;->access$600(Lcn/workbuddy/r1client/SessionController;Ljava/lang/String;[BILjava/lang/String;)V

    :cond_1a
    return-void
.end method
