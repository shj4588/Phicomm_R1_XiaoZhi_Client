.class Lcn/workbuddy/r1client/PlayerBridge$12;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$fa:Ljava/lang/String;

.field final synthetic val$fbt:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/PlayerBridge$12;->val$fbt:Ljava/lang/String;

    iput-object p2, p0, Lcn/workbuddy/r1client/PlayerBridge$12;->val$fa:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/PlayerBridge$12;->val$fbt:Ljava/lang/String;

    iget-object v1, p0, Lcn/workbuddy/r1client/PlayerBridge$12;->val$fa:Ljava/lang/String;

    # invokes: Lcn/workbuddy/r1client/PlayerBridge;->warmBook(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcn/workbuddy/r1client/PlayerBridge;->access$2600(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
