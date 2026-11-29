.class public final Lcom/k2fsa/sherpa/onnx/SpeechSegment;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final samples:[F

.field private final start:I


# direct methods
.method public constructor <init>(I[F)V
    .registers 4

    const-string v0, "samples"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/SpeechSegment;->start:I

    iput-object p2, p0, Lcom/k2fsa/sherpa/onnx/SpeechSegment;->samples:[F

    return-void
.end method


# virtual methods
.method public final getSamples()[F
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SpeechSegment;->samples:[F

    return-object v0
.end method

.method public final getStart()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SpeechSegment;->start:I

    return v0
.end method
