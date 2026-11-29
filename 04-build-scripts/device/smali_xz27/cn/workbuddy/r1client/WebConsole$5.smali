.class Lcn/workbuddy/r1client/WebConsole$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$fa:Ljava/lang/String;

.field final synthetic val$fep:I

.field final synthetic val$fpos:I


# direct methods
.method constructor <init>(Ljava/lang/String;II)V
    .registers 4

    iput-object p1, p0, Lcn/workbuddy/r1client/WebConsole$5;->val$fa:Ljava/lang/String;

    iput p2, p0, Lcn/workbuddy/r1client/WebConsole$5;->val$fep:I

    iput p3, p0, Lcn/workbuddy/r1client/WebConsole$5;->val$fpos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcn/workbuddy/r1client/WebConsole$5;->val$fa:Ljava/lang/String;

    iget v1, p0, Lcn/workbuddy/r1client/WebConsole$5;->val$fep:I

    iget v2, p0, Lcn/workbuddy/r1client/WebConsole$5;->val$fpos:I

    invoke-static {v0, v1, v2}, Lcn/workbuddy/r1client/PlayerBridge;->progPosReport(Ljava/lang/String;II)V

    return-void
.end method
