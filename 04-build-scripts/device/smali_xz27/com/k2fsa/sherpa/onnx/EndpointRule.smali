.class public final Lcom/k2fsa/sherpa/onnx/EndpointRule;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private minTrailingSilence:F

.field private minUtteranceLength:F

.field private mustContainNonSilence:Z


# direct methods
.method public constructor <init>(ZFF)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    iput p2, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    iput p3, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/EndpointRule;ZFFILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/EndpointRule;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-boolean p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget p2, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget p3, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/EndpointRule;->copy(ZFF)Lcom/k2fsa/sherpa/onnx/EndpointRule;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .registers 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    return v0
.end method

.method public final component2()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    return v0
.end method

.method public final component3()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    return v0
.end method

.method public final copy(ZFF)Lcom/k2fsa/sherpa/onnx/EndpointRule;
    .registers 5

    new-instance v0, Lcom/k2fsa/sherpa/onnx/EndpointRule;

    invoke-direct {v0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/EndpointRule;-><init>(ZFF)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/EndpointRule;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/EndpointRule;

    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    iget-boolean v3, p1, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_1e

    return v2

    :cond_1e
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    iget p1, p1, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    invoke-static {v1, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_29

    return v2

    :cond_29
    return v0
.end method

.method public final getMinTrailingSilence()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    return v0
.end method

.method public final getMinUtteranceLength()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    return v0
.end method

.method public final getMustContainNonSilence()Z
    .registers 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    return v0
.end method

.method public hashCode()I
    .registers 4

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    if-eqz v0, :cond_5

    const/4 v0, 0x1

    :cond_5
    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    const/16 v2, 0x1f

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(FII)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final setMinTrailingSilence(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    return-void
.end method

.method public final setMinUtteranceLength(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    return-void
.end method

.method public final setMustContainNonSilence(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EndpointRule(mustContainNonSilence="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", minTrailingSilence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", minUtteranceLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
