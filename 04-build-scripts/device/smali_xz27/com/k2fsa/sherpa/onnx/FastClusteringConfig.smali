.class public final Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private computeConfidence:Z

.field private numClusters:I

.field private threshold:F


# direct methods
.method public constructor <init>()V
    .registers 7

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;-><init>(IFZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(IFZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->numClusters:I

    iput p2, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->threshold:F

    iput-boolean p3, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->computeConfidence:Z

    return-void
.end method

.method public synthetic constructor <init>(IFZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_5

    const/4 p1, -0x1

    :cond_5
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_b

    const/high16 p2, 0x3f000000    # 0.5f

    :cond_b
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_10

    const/4 p3, 0x0

    :cond_10
    invoke-direct {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;-><init>(IFZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;IFZILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget p1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->numClusters:I

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget p2, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->threshold:F

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-boolean p3, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->computeConfidence:Z

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->copy(IFZ)Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->numClusters:I

    return v0
.end method

.method public final component2()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->threshold:F

    return v0
.end method

.method public final component3()Z
    .registers 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->computeConfidence:Z

    return v0
.end method

.method public final copy(IFZ)Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;
    .registers 5

    new-instance v0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    invoke-direct {v0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;-><init>(IFZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->numClusters:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->numClusters:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->threshold:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->threshold:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_1e

    return v2

    :cond_1e
    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->computeConfidence:Z

    iget-boolean p1, p1, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->computeConfidence:Z

    if-eq v1, p1, :cond_25

    return v2

    :cond_25
    return v0
.end method

.method public final getComputeConfidence()Z
    .registers 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->computeConfidence:Z

    return v0
.end method

.method public final getNumClusters()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->numClusters:I

    return v0
.end method

.method public final getThreshold()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->threshold:F

    return v0
.end method

.method public hashCode()I
    .registers 4

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->numClusters:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->threshold:F

    const/16 v2, 0x1f

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(FII)I

    move-result v0

    .line 0
    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->computeConfidence:Z

    if-eqz v1, :cond_11

    const/4 v1, 0x1

    :cond_11
    add-int/2addr v0, v1

    return v0
.end method

.method public final setComputeConfidence(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->computeConfidence:Z

    return-void
.end method

.method public final setNumClusters(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->numClusters:I

    return-void
.end method

.method public final setThreshold(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->threshold:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FastClusteringConfig(numClusters="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->numClusters:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", threshold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->threshold:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", computeConfidence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/FastClusteringConfig;->computeConfidence:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
