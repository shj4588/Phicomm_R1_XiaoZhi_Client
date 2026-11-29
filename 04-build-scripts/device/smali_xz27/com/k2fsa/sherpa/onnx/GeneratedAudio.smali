.class public final Lcom/k2fsa/sherpa/onnx/GeneratedAudio;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final sampleRate:I

.field private final samples:[F


# direct methods
.method public constructor <init>([FI)V
    .registers 4

    const-string v0, "samples"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/GeneratedAudio;->samples:[F

    iput p2, p0, Lcom/k2fsa/sherpa/onnx/GeneratedAudio;->sampleRate:I

    return-void
.end method

.method private final native saveImpl(Ljava/lang/String;[FI)Z
.end method


# virtual methods
.method public final getSampleRate()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/GeneratedAudio;->sampleRate:I

    return v0
.end method

.method public final getSamples()[F
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/GeneratedAudio;->samples:[F

    return-object v0
.end method

.method public final save(Ljava/lang/String;)Z
    .registers 4

    const-string v0, "filename"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/GeneratedAudio;->samples:[F

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GeneratedAudio;->sampleRate:I

    invoke-direct {p0, p1, v0, v1}, Lcom/k2fsa/sherpa/onnx/GeneratedAudio;->saveImpl(Ljava/lang/String;[FI)Z

    move-result p1

    return p1
.end method
