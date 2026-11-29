.class public final Lcom/k2fsa/sherpa/onnx/VersionInfo$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/k2fsa/sherpa/onnx/VersionInfo$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getGitDate()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/k2fsa/sherpa/onnx/VersionInfo$Companion;->getGitDate2()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final native getGitDate2()Ljava/lang/String;
.end method

.method public final getGitSha1()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/k2fsa/sherpa/onnx/VersionInfo$Companion;->getGitSha12()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final native getGitSha12()Ljava/lang/String;
.end method

.method public final getOnnxruntimeVersion()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/k2fsa/sherpa/onnx/VersionInfo$Companion;->getOnnxruntimeVersionStr2()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final native getOnnxruntimeVersionStr2()Ljava/lang/String;
.end method

.method public final getVersion()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/k2fsa/sherpa/onnx/VersionInfo$Companion;->getVersionStr2()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final native getVersionStr2()Ljava/lang/String;
.end method
