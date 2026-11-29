.class public final Lcom/k2fsa/sherpa/onnx/FeatureConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private dither:F

.field private featureDim:I

.field private sampleRate:I


# direct methods
.method public constructor <init>()V
    .registers 7

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/k2fsa/sherpa/onnx/FeatureConfig;-><init>(IIFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(IIF)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->sampleRate:I

    iput p2, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->featureDim:I

    iput p3, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->dither:F

    return-void
.end method

.method public synthetic constructor <init>(IIFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    const/16 p1, 0x3e80

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    const/16 p2, 0x50

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_11

    const/4 p3, 0x0

    :cond_11
    invoke-direct {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/FeatureConfig;-><init>(IIF)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/FeatureConfig;IIFILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/FeatureConfig;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget p1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->sampleRate:I

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget p2, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->featureDim:I

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget p3, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->dither:F

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->copy(IIF)Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->sampleRate:I

    return v0
.end method

.method public final component2()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->featureDim:I

    return v0
.end method

.method public final component3()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->dither:F

    return v0
.end method

.method public final copy(IIF)Lcom/k2fsa/sherpa/onnx/FeatureConfig;
    .registers 5

    new-instance v0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    invoke-direct {v0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/FeatureConfig;-><init>(IIF)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->sampleRate:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->sampleRate:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->featureDim:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->featureDim:I

    if-eq v1, v3, :cond_1a

    return v2

    :cond_1a
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->dither:F

    iget p1, p1, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->dither:F

    invoke-static {v1, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_25

    return v2

    :cond_25
    return v0
.end method

.method public final getDither()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->dither:F

    return v0
.end method

.method public final getFeatureDim()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->featureDim:I

    return v0
.end method

.method public final getSampleRate()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->sampleRate:I

    return v0
.end method

.method public hashCode()I
    .registers 3

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->sampleRate:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->featureDim:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->dither:F

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final setDither(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->dither:F

    return-void
.end method

.method public final setFeatureDim(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->featureDim:I

    return-void
.end method

.method public final setSampleRate(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->sampleRate:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FeatureConfig(sampleRate="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->sampleRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", featureDim="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->featureDim:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", dither="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->dither:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
