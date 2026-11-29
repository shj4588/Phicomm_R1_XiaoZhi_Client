.class Lcn/workbuddy/r1client/ActivationHud$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/ActivationHud$2;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/ActivationHud$2;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/ActivationHud$2$1;->this$0:Lcn/workbuddy/r1client/ActivationHud$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    # invokes: Lcn/workbuddy/r1client/ActivationHud;->apply()V
    invoke-static {}, Lcn/workbuddy/r1client/ActivationHud;->access$000()V

    return-void
.end method
