.class public final Lcom/k2fsa/sherpa/onnx/GenerationConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private extra:Ljava/util/Map;

.field private numSteps:I

.field private referenceAudio:[F

.field private referenceSampleRate:I

.field private referenceText:Ljava/lang/String;

.field private sid:I

.field private silenceScale:F

.field private speed:F


# direct methods
.method public constructor <init>()V
    .registers 12

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0xff

    const/4 v10, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v10}, Lcom/k2fsa/sherpa/onnx/GenerationConfig;-><init>(FFI[FILjava/lang/String;ILjava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(FFI[FILjava/lang/String;ILjava/util/Map;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->silenceScale:F

    iput p2, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->speed:F

    iput p3, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->sid:I

    iput-object p4, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceAudio:[F

    iput p5, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceSampleRate:I

    iput-object p6, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceText:Ljava/lang/String;

    iput p7, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->numSteps:I

    iput-object p8, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->extra:Ljava/util/Map;

    return-void
.end method

.method public synthetic constructor <init>(FFI[FILjava/lang/String;ILjava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 20

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_a

    const v1, 0x3e4ccccd    # 0.2f

    goto :goto_b

    :cond_a
    move v1, p1

    :goto_b
    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_12

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_13

    :cond_12
    move v2, p2

    :goto_13
    and-int/lit8 v3, v0, 0x4

    const/4 v4, 0x0

    if-eqz v3, :cond_1a

    const/4 v3, 0x0

    goto :goto_1b

    :cond_1a
    move v3, p3

    :goto_1b
    and-int/lit8 v5, v0, 0x8

    const/4 v6, 0x0

    if-eqz v5, :cond_22

    move-object v5, v6

    goto :goto_23

    :cond_22
    move-object v5, p4

    :goto_23
    and-int/lit8 v7, v0, 0x10

    if-eqz v7, :cond_28

    goto :goto_29

    :cond_28
    move v4, p5

    :goto_29
    and-int/lit8 v7, v0, 0x20

    if-eqz v7, :cond_2f

    move-object v7, v6

    goto :goto_30

    :cond_2f
    move-object v7, p6

    :goto_30
    and-int/lit8 v8, v0, 0x40

    if-eqz v8, :cond_36

    const/4 v8, 0x5

    goto :goto_38

    :cond_36
    move/from16 v8, p7

    :goto_38
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_3d

    goto :goto_3f

    :cond_3d
    move-object/from16 v6, p8

    :goto_3f
    move-object p1, p0

    move p2, v1

    move p3, v2

    move p4, v3

    move-object p5, v5

    move p6, v4

    move-object/from16 p7, v7

    move/from16 p8, v8

    move-object/from16 p9, v6

    invoke-direct/range {p1 .. p9}, Lcom/k2fsa/sherpa/onnx/GenerationConfig;-><init>(FFI[FILjava/lang/String;ILjava/util/Map;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/GenerationConfig;FFI[FILjava/lang/String;ILjava/util/Map;ILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/GenerationConfig;
    .registers 20

    move-object v0, p0

    move/from16 v1, p9

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a

    iget v2, v0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->silenceScale:F

    goto :goto_b

    :cond_a
    move v2, p1

    :goto_b
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_12

    iget v3, v0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->speed:F

    goto :goto_13

    :cond_12
    move v3, p2

    :goto_13
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1a

    iget v4, v0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->sid:I

    goto :goto_1b

    :cond_1a
    move v4, p3

    :goto_1b
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_22

    iget-object v5, v0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceAudio:[F

    goto :goto_23

    :cond_22
    move-object v5, p4

    :goto_23
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2a

    iget v6, v0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceSampleRate:I

    goto :goto_2b

    :cond_2a
    move v6, p5

    :goto_2b
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_32

    iget-object v7, v0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceText:Ljava/lang/String;

    goto :goto_33

    :cond_32
    move-object v7, p6

    :goto_33
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3a

    iget v8, v0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->numSteps:I

    goto :goto_3c

    :cond_3a
    move/from16 v8, p7

    :goto_3c
    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_43

    iget-object v1, v0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->extra:Ljava/util/Map;

    goto :goto_45

    :cond_43
    move-object/from16 v1, p8

    :goto_45
    move p1, v2

    move p2, v3

    move p3, v4

    move-object p4, v5

    move p5, v6

    move-object p6, v7

    move/from16 p7, v8

    move-object/from16 p8, v1

    invoke-virtual/range {p0 .. p8}, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->copy(FFI[FILjava/lang/String;ILjava/util/Map;)Lcom/k2fsa/sherpa/onnx/GenerationConfig;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->silenceScale:F

    return v0
.end method

.method public final component2()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->speed:F

    return v0
.end method

.method public final component3()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->sid:I

    return v0
.end method

.method public final component4()[F
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceAudio:[F

    return-object v0
.end method

.method public final component5()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceSampleRate:I

    return v0
.end method

.method public final component6()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceText:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->numSteps:I

    return v0
.end method

.method public final component8()Ljava/util/Map;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->extra:Ljava/util/Map;

    return-object v0
.end method

.method public final copy(FFI[FILjava/lang/String;ILjava/util/Map;)Lcom/k2fsa/sherpa/onnx/GenerationConfig;
    .registers 19

    new-instance v9, Lcom/k2fsa/sherpa/onnx/GenerationConfig;

    move-object v0, v9

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lcom/k2fsa/sherpa/onnx/GenerationConfig;-><init>(FFI[FILjava/lang/String;ILjava/util/Map;)V

    return-object v9
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/GenerationConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/GenerationConfig;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->silenceScale:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->silenceScale:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_17

    return v2

    :cond_17
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->speed:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->speed:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_22

    return v2

    :cond_22
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->sid:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->sid:I

    if-eq v1, v3, :cond_29

    return v2

    :cond_29
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceAudio:[F

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceAudio:[F

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_34

    return v2

    :cond_34
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceSampleRate:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceSampleRate:I

    if-eq v1, v3, :cond_3b

    return v2

    :cond_3b
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceText:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceText:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_46

    return v2

    :cond_46
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->numSteps:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->numSteps:I

    if-eq v1, v3, :cond_4d

    return v2

    :cond_4d
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->extra:Ljava/util/Map;

    iget-object p1, p1, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->extra:Ljava/util/Map;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_58

    return v2

    :cond_58
    return v0
.end method

.method public final getExtra()Ljava/util/Map;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->extra:Ljava/util/Map;

    return-object v0
.end method

.method public final getNumSteps()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->numSteps:I

    return v0
.end method

.method public final getReferenceAudio()[F
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceAudio:[F

    return-object v0
.end method

.method public final getReferenceSampleRate()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceSampleRate:I

    return v0
.end method

.method public final getReferenceText()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceText:Ljava/lang/String;

    return-object v0
.end method

.method public final getSid()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->sid:I

    return v0
.end method

.method public final getSilenceScale()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->silenceScale:F

    return v0
.end method

.method public final getSpeed()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->speed:F

    return v0
.end method

.method public hashCode()I
    .registers 4

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->silenceScale:F

    invoke-static {v0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->speed:F

    const/16 v2, 0x1f

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(FII)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->sid:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceAudio:[F

    const/4 v2, 0x0

    if-nez v1, :cond_1c

    const/4 v1, 0x0

    goto :goto_20

    :cond_1c
    invoke-static {v1}, Ljava/util/Arrays;->hashCode([F)I

    move-result v1

    :goto_20
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceSampleRate:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceText:Ljava/lang/String;

    if-nez v1, :cond_2e

    const/4 v1, 0x0

    goto :goto_32

    :cond_2e
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_32
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->numSteps:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->extra:Ljava/util/Map;

    if-nez v1, :cond_3f

    goto :goto_43

    :cond_3f
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_43
    add-int/2addr v0, v2

    return v0
.end method

.method public final setExtra(Ljava/util/Map;)V
    .registers 2

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->extra:Ljava/util/Map;

    return-void
.end method

.method public final setNumSteps(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->numSteps:I

    return-void
.end method

.method public final setReferenceAudio([F)V
    .registers 2

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceAudio:[F

    return-void
.end method

.method public final setReferenceSampleRate(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceSampleRate:I

    return-void
.end method

.method public final setReferenceText(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceText:Ljava/lang/String;

    return-void
.end method

.method public final setSid(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->sid:I

    return-void
.end method

.method public final setSilenceScale(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->silenceScale:F

    return-void
.end method

.method public final setSpeed(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->speed:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GenerationConfig(silenceScale="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->silenceScale:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", speed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->speed:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", sid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->sid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", referenceAudio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceAudio:[F

    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", referenceSampleRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceSampleRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", referenceText="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->referenceText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", numSteps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->numSteps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", extra="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/GenerationConfig;->extra:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
