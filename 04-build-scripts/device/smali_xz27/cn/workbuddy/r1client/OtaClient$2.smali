.class Lcn/workbuddy/r1client/OtaClient$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljavax/net/ssl/HostnameVerifier;


# instance fields
.field final synthetic this$0:Lcn/workbuddy/r1client/OtaClient;


# direct methods
.method constructor <init>(Lcn/workbuddy/r1client/OtaClient;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/OtaClient$2;->this$0:Lcn/workbuddy/r1client/OtaClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .registers 3

    const/4 p1, 0x1

    return p1
.end method
