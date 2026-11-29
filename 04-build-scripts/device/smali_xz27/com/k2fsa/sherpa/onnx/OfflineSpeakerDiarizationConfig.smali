.class public final Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private clustering:Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

.field private embedding:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;

.field private minDurationOff:F

.field private minDurationOn:F

.field private segmentation:Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;


# direct methods
.method public constructor <init>()V
    .registers 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x1f

    const/4 v7, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;FFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;FF)V
    .registers 7

    const-string v0, "segmentation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "embedding"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "clustering"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->segmentation:Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;

    iput-object p2, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->embedding:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;

    iput-object p3, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->clustering:Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    iput p4, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOn:F

    iput p5, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOff:F

    return-void
.end method

.method public synthetic constructor <init>(Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;FFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 15

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_11

    new-instance p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xf

    const/4 v6, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationPyannoteModelConfig;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :cond_11
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_22

    new-instance p2, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xf

    const/4 v6, 0x0

    move-object v0, p2

    invoke-direct/range {v0 .. v6}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;-><init>(Ljava/lang/String;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :cond_22
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_33

    new-instance p3, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p3

    invoke-direct/range {v0 .. v5}, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;-><init>(IFZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_34

    :cond_33
    move-object v0, p3

    :goto_34
    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3f

    const p4, 0x3e4ccccd    # 0.2f

    const v1, 0x3e4ccccd    # 0.2f

    goto :goto_40

    :cond_3f
    move v1, p4

    :goto_40
    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_49

    const/high16 p5, 0x3f000000    # 0.5f

    const/high16 v2, 0x3f000000    # 0.5f

    goto :goto_4a

    :cond_49
    move v2, p5

    :goto_4a
    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move p6, v1

    move p7, v2

    invoke-direct/range {p2 .. p7}, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;FF)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;FFILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;
    .registers 11

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->segmentation:Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;

    :cond_6
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_c

    iget-object p2, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->embedding:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;

    :cond_c
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_13

    iget-object p3, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->clustering:Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    :cond_13
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_1a

    iget p4, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOn:F

    :cond_1a
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_21

    iget p5, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOff:F

    :cond_21
    move v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move p6, v1

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->copy(Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;FF)Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->segmentation:Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;

    return-object v0
.end method

.method public final component2()Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->embedding:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;

    return-object v0
.end method

.method public final component3()Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->clustering:Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    return-object v0
.end method

.method public final component4()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOn:F

    return v0
.end method

.method public final component5()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOff:F

    return v0
.end method

.method public final copy(Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;FF)Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;
    .registers 13

    const-string v0, "segmentation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "embedding"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "clustering"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;FF)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->segmentation:Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->segmentation:Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->embedding:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->embedding:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->clustering:Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->clustering:Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOn:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOn:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_38

    return v2

    :cond_38
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOff:F

    iget p1, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOff:F

    invoke-static {v1, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_43

    return v2

    :cond_43
    return v0
.end method

.method public final getClustering()Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->clustering:Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    return-object v0
.end method

.method public final getEmbedding()Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->embedding:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;

    return-object v0
.end method

.method public final getMinDurationOff()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOff:F

    return v0
.end method

.method public final getMinDurationOn()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOn:F

    return v0
.end method

.method public final getSegmentation()Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->segmentation:Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->segmentation:Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->embedding:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->clustering:Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOn:F

    const/16 v2, 0x1f

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(FII)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOff:F

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final setClustering(Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->clustering:Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    return-void
.end method

.method public final setEmbedding(Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->embedding:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;

    return-void
.end method

.method public final setMinDurationOff(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOff:F

    return-void
.end method

.method public final setMinDurationOn(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOn:F

    return-void
.end method

.method public final setSegmentation(Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->segmentation:Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OfflineSpeakerDiarizationConfig(segmentation="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->segmentation:Lcom/k2fsa/sherpa/onnx/OfflineSpeakerSegmentationModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", embedding="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->embedding:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", clustering="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->clustering:Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", minDurationOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOn:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", minDurationOff="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationConfig;->minDurationOff:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
