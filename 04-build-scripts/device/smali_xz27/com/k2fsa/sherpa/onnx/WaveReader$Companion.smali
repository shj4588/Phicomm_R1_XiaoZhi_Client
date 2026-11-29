.class public final Lcom/k2fsa/sherpa/onnx/WaveReader$Companion;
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

    invoke-direct {p0}, Lcom/k2fsa/sherpa/onnx/WaveReader$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final readWave(Landroid/content/res/AssetManager;Ljava/lang/String;)Lcom/k2fsa/sherpa/onnx/WaveData;
    .registers 4

    const-string v0, "assetManager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "filename"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lcom/k2fsa/sherpa/onnx/WaveReader$Companion;->readWaveFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Lcom/k2fsa/sherpa/onnx/WaveData;

    move-result-object p1

    return-object p1
.end method

.method public final readWave(Ljava/lang/String;)Lcom/k2fsa/sherpa/onnx/WaveData;
    .registers 3

    const-string v0, "filename"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/k2fsa/sherpa/onnx/WaveReader$Companion;->readWaveFromFile(Ljava/lang/String;)Lcom/k2fsa/sherpa/onnx/WaveData;

    move-result-object p1

    return-object p1
.end method

.method public final native readWaveFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Lcom/k2fsa/sherpa/onnx/WaveData;
.end method

.method public final native readWaveFromFile(Ljava/lang/String;)Lcom/k2fsa/sherpa/onnx/WaveData;
.end method
