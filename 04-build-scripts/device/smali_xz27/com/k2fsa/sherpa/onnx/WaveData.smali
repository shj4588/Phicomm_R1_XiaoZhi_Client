.class public final Lcom/k2fsa/sherpa/onnx/WaveData;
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

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->samples:[F

    iput p2, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->sampleRate:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/WaveData;[FIILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/WaveData;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->samples:[F

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget p2, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->sampleRate:I

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/k2fsa/sherpa/onnx/WaveData;->copy([FI)Lcom/k2fsa/sherpa/onnx/WaveData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()[F
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->samples:[F

    return-object v0
.end method

.method public final component2()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->sampleRate:I

    return v0
.end method

.method public final copy([FI)Lcom/k2fsa/sherpa/onnx/WaveData;
    .registers 4

    const-string v0, "samples"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/WaveData;

    invoke-direct {v0, p1, p2}, Lcom/k2fsa/sherpa/onnx/WaveData;-><init>([FI)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    const-class v2, Lcom/k2fsa/sherpa/onnx/WaveData;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_16

    return v2

    :cond_16
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull$1(Ljava/lang/Object;)V

    check-cast p1, Lcom/k2fsa/sherpa/onnx/WaveData;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->samples:[F

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/WaveData;->samples:[F

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([F[F)Z

    move-result v1

    if-nez v1, :cond_26

    return v2

    :cond_26
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->sampleRate:I

    iget p1, p1, Lcom/k2fsa/sherpa/onnx/WaveData;->sampleRate:I

    if-eq v1, p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getSampleRate()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->sampleRate:I

    return v0
.end method

.method public final getSamples()[F
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->samples:[F

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->samples:[F

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->sampleRate:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WaveData(samples="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->samples:[F

    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", sampleRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/WaveData;->sampleRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
