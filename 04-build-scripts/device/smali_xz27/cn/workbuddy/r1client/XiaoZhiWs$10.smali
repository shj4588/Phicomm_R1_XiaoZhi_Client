.class Lcn/workbuddy/r1client/XiaoZhiWs$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljavax/net/ssl/X509TrustManager;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/XiaoZhiWs;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/XiaoZhiWs;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs$10;->this$0:Lcn/workbuddy/r1client/XiaoZhiWs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public getAcceptedIssuers()[Ljava/security/cert/X509Certificate;
    .registers 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/security/cert/X509Certificate;

    return-object v0
.end method
