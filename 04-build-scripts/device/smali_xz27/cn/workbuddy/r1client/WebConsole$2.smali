.class Lcn/workbuddy/r1client/WebConsole$2;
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
    .registers 1

    # invokes: Lcn/workbuddy/r1client/WebConsole;->serveMirror()V
    invoke-static {}, Lcn/workbuddy/r1client/WebConsole;->access$100()V

    return-void
.end method
