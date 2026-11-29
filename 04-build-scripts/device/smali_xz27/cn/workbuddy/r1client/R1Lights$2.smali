.class Lcn/workbuddy/r1client/R1Lights$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$st:[I


# direct methods
.method constructor <init>([I)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/R1Lights$2;->val$st:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const/16 v0, 0x40

    const/4 v1, 0x1

    const/4 v2, 0x4

    :try_start_4
    # invokes: Lcn/workbuddy/r1client/R1Lights;->sendRaw(III)V
    invoke-static {v2, v0, v1}, Lcn/workbuddy/r1client/R1Lights;->access$100(III)V

    iget-object v0, p0, Lcn/workbuddy/r1client/R1Lights$2;->val$st:[I

    const/4 v1, 0x2

    aget v0, v0, v1

    if-ltz v0, :cond_13

    const/16 v1, 0x41

    # invokes: Lcn/workbuddy/r1client/R1Lights;->sendRaw(III)V
    invoke-static {v2, v1, v0}, Lcn/workbuddy/r1client/R1Lights;->access$100(III)V

    :cond_13
    iget-object v0, p0, Lcn/workbuddy/r1client/R1Lights$2;->val$st:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    if-ltz v0, :cond_1f

    const/16 v1, 0x42

    # invokes: Lcn/workbuddy/r1client/R1Lights;->sendRaw(III)V
    invoke-static {v2, v1, v0}, Lcn/workbuddy/r1client/R1Lights;->access$100(III)V

    :cond_1f
    const-string v0, "light \u591c\u706f off\uff1a\u539f\u5382\u6c1b\u56f4\u706f\u5df2\u63a5\u56de"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_24
    .catchall {:try_start_4 .. :try_end_24} :catchall_25

    goto :goto_2f

    :catchall_25
    move-exception v0

    const-string v1, "light \u6062\u590d\u6c1b\u56f4\u706f\u5931\u8d25: "

    .line 0
    invoke-static {v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 0
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :goto_2f
    return-void
.end method
