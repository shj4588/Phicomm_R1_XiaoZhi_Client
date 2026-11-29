.class public final Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final confidence:F

.field private final end:F

.field private final speaker:I

.field private final start:F


# direct methods
.method public constructor <init>(FFIF)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->start:F

    iput p2, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->end:F

    iput p3, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->speaker:I

    iput p4, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->confidence:F

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;FFIFILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->start:F

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget p2, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->end:F

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget p3, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->speaker:I

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget p4, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->confidence:F

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->copy(FFIF)Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->start:F

    return v0
.end method

.method public final component2()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->end:F

    return v0
.end method

.method public final component3()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->speaker:I

    return v0
.end method

.method public final component4()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->confidence:F

    return v0
.end method

.method public final copy(FFIF)Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;
    .registers 6

    new-instance v0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;-><init>(FFIF)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->start:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->start:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_17

    return v2

    :cond_17
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->end:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->end:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_22

    return v2

    :cond_22
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->speaker:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->speaker:I

    if-eq v1, v3, :cond_29

    return v2

    :cond_29
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->confidence:F

    iget p1, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->confidence:F

    invoke-static {v1, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_34

    return v2

    :cond_34
    return v0
.end method

.method public final getConfidence()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->confidence:F

    return v0
.end method

.method public final getEnd()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->end:F

    return v0
.end method

.method public final getSpeaker()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->speaker:I

    return v0
.end method

.method public final getStart()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->start:F

    return v0
.end method

.method public hashCode()I
    .registers 4

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->start:F

    invoke-static {v0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->end:F

    const/16 v2, 0x1f

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(FII)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->speaker:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->confidence:F

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OfflineSpeakerDiarizationSegment(start="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->start:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", end="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->end:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", speaker="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->speaker:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", confidence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeakerDiarizationSegment;->confidence:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
