.class public final Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private maxSpeechDuration:F

.field private minSilenceDuration:F

.field private minSpeechDuration:F

.field private model:Ljava/lang/String;

.field private threshold:F

.field private windowSize:I


# direct methods
.method public constructor <init>()V
    .registers 10

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x3f

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;-><init>(Ljava/lang/String;FFFIFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;FFFIF)V
    .registers 8

    const-string v0, "model"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->model:Ljava/lang/String;

    iput p2, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->threshold:F

    iput p3, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSilenceDuration:F

    iput p4, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSpeechDuration:F

    iput p5, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->windowSize:I

    iput p6, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->maxSpeechDuration:F

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;FFFIFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 13

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_6

    const-string p1, ""

    :cond_6
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_f

    const/high16 p2, 0x3f000000    # 0.5f

    const/high16 p8, 0x3f000000    # 0.5f

    goto :goto_10

    :cond_f
    move p8, p2

    :goto_10
    and-int/lit8 p2, p7, 0x4

    const/high16 v0, 0x3e800000    # 0.25f

    if-eqz p2, :cond_19

    const/high16 v1, 0x3e800000    # 0.25f

    goto :goto_1a

    :cond_19
    move v1, p3

    :goto_1a
    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_1f

    goto :goto_20

    :cond_1f
    move v0, p4

    :goto_20
    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_29

    const/16 p5, 0x200

    const/16 v2, 0x200

    goto :goto_2a

    :cond_29
    move v2, p5

    :goto_2a
    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_33

    const/high16 p6, 0x40a00000    # 5.0f

    const/high16 v3, 0x40a00000    # 5.0f

    goto :goto_34

    :cond_33
    move v3, p6

    :goto_34
    move-object p2, p0

    move-object p3, p1

    move p4, p8

    move p5, v1

    move p6, v0

    move p7, v2

    move p8, v3

    invoke-direct/range {p2 .. p8}, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;-><init>(Ljava/lang/String;FFFIF)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;Ljava/lang/String;FFFIFILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;
    .registers 13

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->model:Ljava/lang/String;

    :cond_6
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_c

    iget p2, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->threshold:F

    :cond_c
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_13

    iget p3, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSilenceDuration:F

    :cond_13
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_1a

    iget p4, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSpeechDuration:F

    :cond_1a
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_21

    iget p5, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->windowSize:I

    :cond_21
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_28

    iget p6, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->maxSpeechDuration:F

    :cond_28
    move v3, p6

    move-object p2, p0

    move-object p3, p1

    move p4, p8

    move p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->copy(Ljava/lang/String;FFFIF)Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->model:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->threshold:F

    return v0
.end method

.method public final component3()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSilenceDuration:F

    return v0
.end method

.method public final component4()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSpeechDuration:F

    return v0
.end method

.method public final component5()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->windowSize:I

    return v0
.end method

.method public final component6()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->maxSpeechDuration:F

    return v0
.end method

.method public final copy(Ljava/lang/String;FFFIF)Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;
    .registers 15

    const-string v0, "model"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;

    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;-><init>(Ljava/lang/String;FFFIF)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->model:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->model:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->threshold:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->threshold:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_22

    return v2

    :cond_22
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSilenceDuration:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSilenceDuration:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_2d

    return v2

    :cond_2d
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSpeechDuration:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSpeechDuration:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_38

    return v2

    :cond_38
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->windowSize:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->windowSize:I

    if-eq v1, v3, :cond_3f

    return v2

    :cond_3f
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->maxSpeechDuration:F

    iget p1, p1, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->maxSpeechDuration:F

    invoke-static {v1, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_4a

    return v2

    :cond_4a
    return v0
.end method

.method public final getMaxSpeechDuration()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->maxSpeechDuration:F

    return v0
.end method

.method public final getMinSilenceDuration()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSilenceDuration:F

    return v0
.end method

.method public final getMinSpeechDuration()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSpeechDuration:F

    return v0
.end method

.method public final getModel()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->model:Ljava/lang/String;

    return-object v0
.end method

.method public final getThreshold()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->threshold:F

    return v0
.end method

.method public final getWindowSize()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->windowSize:I

    return v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->model:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->threshold:F

    const/16 v2, 0x1f

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(FII)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSilenceDuration:F

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(FII)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSpeechDuration:F

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(FII)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->windowSize:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->maxSpeechDuration:F

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final setMaxSpeechDuration(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->maxSpeechDuration:F

    return-void
.end method

.method public final setMinSilenceDuration(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSilenceDuration:F

    return-void
.end method

.method public final setMinSpeechDuration(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSpeechDuration:F

    return-void
.end method

.method public final setModel(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->model:Ljava/lang/String;

    return-void
.end method

.method public final setThreshold(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->threshold:F

    return-void
.end method

.method public final setWindowSize(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->windowSize:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SileroVadModelConfig(model="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->model:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", threshold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->threshold:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", minSilenceDuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSilenceDuration:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", minSpeechDuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->minSpeechDuration:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", windowSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->windowSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxSpeechDuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;->maxSpeechDuration:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
