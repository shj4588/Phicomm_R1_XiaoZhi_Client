.class Lcn/workbuddy/r1client/AudioCapture$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/AudioCapture;

.field final synthetic val$t:Landroid/media/AudioTrack;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/AudioCapture;Landroid/media/AudioTrack;)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/AudioCapture$2;->this$0:Lcn/workbuddy/r1client/AudioCapture;

    iput-object p2, p0, Lcn/workbuddy/r1client/AudioCapture$2;->val$t:Landroid/media/AudioTrack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const/16 v0, 0x280

    new-array v1, v0, [B

    :goto_4
    iget-object v2, p0, Lcn/workbuddy/r1client/AudioCapture$2;->this$0:Lcn/workbuddy/r1client/AudioCapture;

    # getter for: Lcn/workbuddy/r1client/AudioCapture;->running:Z
    invoke-static {v2}, Lcn/workbuddy/r1client/AudioCapture;->access$100(Lcn/workbuddy/r1client/AudioCapture;)Z

    move-result v2

    if-eqz v2, :cond_1b

    iget-object v2, p0, Lcn/workbuddy/r1client/AudioCapture$2;->this$0:Lcn/workbuddy/r1client/AudioCapture;

    # getter for: Lcn/workbuddy/r1client/AudioCapture;->keepAlive:Landroid/media/AudioTrack;
    invoke-static {v2}, Lcn/workbuddy/r1client/AudioCapture;->access$200(Lcn/workbuddy/r1client/AudioCapture;)Landroid/media/AudioTrack;

    move-result-object v2

    iget-object v3, p0, Lcn/workbuddy/r1client/AudioCapture$2;->val$t:Landroid/media/AudioTrack;

    if-ne v2, v3, :cond_1b

    const/4 v2, 0x0

    :try_start_17
    invoke-virtual {v3, v1, v2, v0}, Landroid/media/AudioTrack;->write([BII)I
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    goto :goto_4

    :catchall_1b
    :cond_1b
    return-void
.end method
