.class Lcn/workbuddy/r1client/AudioCapture$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/AudioCapture;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/AudioCapture;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/AudioCapture$1;->this$0:Lcn/workbuddy/r1client/AudioCapture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcn/workbuddy/r1client/AudioCapture$1;->this$0:Lcn/workbuddy/r1client/AudioCapture;

    # invokes: Lcn/workbuddy/r1client/AudioCapture;->loop()V
    invoke-static {v0}, Lcn/workbuddy/r1client/AudioCapture;->access$000(Lcn/workbuddy/r1client/AudioCapture;)V

    return-void
.end method
