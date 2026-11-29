.class Lcn/workbuddy/r1client/TtsPlayer$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/TtsPlayer;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/TtsPlayer;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/TtsPlayer$1;->this$0:Lcn/workbuddy/r1client/TtsPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcn/workbuddy/r1client/TtsPlayer$1;->this$0:Lcn/workbuddy/r1client/TtsPlayer;

    # invokes: Lcn/workbuddy/r1client/TtsPlayer;->loop()V
    invoke-static {v0}, Lcn/workbuddy/r1client/TtsPlayer;->access$000(Lcn/workbuddy/r1client/TtsPlayer;)V

    return-void
.end method
