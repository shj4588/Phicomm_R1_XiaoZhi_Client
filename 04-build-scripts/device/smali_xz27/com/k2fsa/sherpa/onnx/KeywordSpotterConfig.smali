.class public final Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private featConfig:Lcom/k2fsa/sherpa/onnx/FeatureConfig;

.field private keywordsFile:Ljava/lang/String;

.field private keywordsScore:F

.field private keywordsThreshold:F

.field private maxActivePaths:I

.field private modelConfig:Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

.field private numTrailingBlanks:I


# direct methods
.method public constructor <init>()V
    .registers 11

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x7f

    const/4 v9, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v9}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;-><init>(Lcom/k2fsa/sherpa/onnx/FeatureConfig;Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;ILjava/lang/String;FFIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/k2fsa/sherpa/onnx/FeatureConfig;Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;ILjava/lang/String;FFI)V
    .registers 9

    const-string v0, "featConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modelConfig"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keywordsFile"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->featConfig:Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    iput-object p2, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->modelConfig:Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    iput p3, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->maxActivePaths:I

    iput-object p4, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsFile:Ljava/lang/String;

    iput p5, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsScore:F

    iput p6, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsThreshold:F

    iput p7, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->numTrailingBlanks:I

    return-void
.end method

.method public synthetic constructor <init>(Lcom/k2fsa/sherpa/onnx/FeatureConfig;Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;ILjava/lang/String;FFIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 27

    and-int/lit8 v0, p8, 0x1

    if-eqz v0, :cond_10

    new-instance v0, Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x7

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/k2fsa/sherpa/onnx/FeatureConfig;-><init>(IIFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_12

    :cond_10
    move-object/from16 v0, p1

    :goto_12
    and-int/lit8 v1, p8, 0x2

    if-eqz v1, :cond_2d

    new-instance v1, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xfff

    const/16 v16, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v16}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_2f

    :cond_2d
    move-object/from16 v1, p2

    :goto_2f
    and-int/lit8 v2, p8, 0x4

    if-eqz v2, :cond_35

    const/4 v2, 0x4

    goto :goto_37

    :cond_35
    move/from16 v2, p3

    :goto_37
    and-int/lit8 v3, p8, 0x8

    if-eqz v3, :cond_3e

    const-string v3, "keywords.txt"

    goto :goto_40

    :cond_3e
    move-object/from16 v3, p4

    :goto_40
    and-int/lit8 v4, p8, 0x10

    if-eqz v4, :cond_47

    const/high16 v4, 0x3fc00000    # 1.5f

    goto :goto_49

    :cond_47
    move/from16 v4, p5

    :goto_49
    and-int/lit8 v5, p8, 0x20

    if-eqz v5, :cond_50

    const/high16 v5, 0x3e800000    # 0.25f

    goto :goto_52

    :cond_50
    move/from16 v5, p6

    :goto_52
    and-int/lit8 v6, p8, 0x40

    if-eqz v6, :cond_58

    const/4 v6, 0x2

    goto :goto_5a

    :cond_58
    move/from16 v6, p7

    :goto_5a
    move-object/from16 p1, p0

    move-object/from16 p2, v0

    move-object/from16 p3, v1

    move/from16 p4, v2

    move-object/from16 p5, v3

    move/from16 p6, v4

    move/from16 p7, v5

    move/from16 p8, v6

    invoke-direct/range {p1 .. p8}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;-><init>(Lcom/k2fsa/sherpa/onnx/FeatureConfig;Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;ILjava/lang/String;FFI)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;Lcom/k2fsa/sherpa/onnx/FeatureConfig;Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;ILjava/lang/String;FFIILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;
    .registers 15

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->featConfig:Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    :cond_6
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_c

    iget-object p2, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->modelConfig:Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    :cond_c
    move-object p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_13

    iget p3, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->maxActivePaths:I

    :cond_13
    move v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_1a

    iget-object p4, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsFile:Ljava/lang/String;

    :cond_1a
    move-object v1, p4

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_21

    iget p5, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsScore:F

    :cond_21
    move v2, p5

    and-int/lit8 p2, p8, 0x20

    if-eqz p2, :cond_28

    iget p6, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsThreshold:F

    :cond_28
    move v3, p6

    and-int/lit8 p2, p8, 0x40

    if-eqz p2, :cond_2f

    iget p7, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->numTrailingBlanks:I

    :cond_2f
    move v4, p7

    move-object p2, p0

    move-object p3, p1

    move-object p4, p9

    move p5, v0

    move-object p6, v1

    move p7, v2

    move p8, v3

    move p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->copy(Lcom/k2fsa/sherpa/onnx/FeatureConfig;Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;ILjava/lang/String;FFI)Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/k2fsa/sherpa/onnx/FeatureConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->featConfig:Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    return-object v0
.end method

.method public final component2()Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->modelConfig:Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    return-object v0
.end method

.method public final component3()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->maxActivePaths:I

    return v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsFile:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsScore:F

    return v0
.end method

.method public final component6()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsThreshold:F

    return v0
.end method

.method public final component7()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->numTrailingBlanks:I

    return v0
.end method

.method public final copy(Lcom/k2fsa/sherpa/onnx/FeatureConfig;Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;ILjava/lang/String;FFI)Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;
    .registers 17

    const-string v0, "featConfig"

    move-object v2, p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modelConfig"

    move-object v3, p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keywordsFile"

    move-object v5, p4

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;

    move-object v1, v0

    move v4, p3

    move v6, p5

    move v7, p6

    move/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;-><init>(Lcom/k2fsa/sherpa/onnx/FeatureConfig;Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;ILjava/lang/String;FFI)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->featConfig:Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->featConfig:Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->modelConfig:Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->modelConfig:Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->maxActivePaths:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->maxActivePaths:I

    if-eq v1, v3, :cond_29

    return v2

    :cond_29
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsFile:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsFile:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_34

    return v2

    :cond_34
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsScore:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsScore:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3f

    return v2

    :cond_3f
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsThreshold:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsThreshold:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_4a

    return v2

    :cond_4a
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->numTrailingBlanks:I

    iget p1, p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->numTrailingBlanks:I

    if-eq v1, p1, :cond_51

    return v2

    :cond_51
    return v0
.end method

.method public final getFeatConfig()Lcom/k2fsa/sherpa/onnx/FeatureConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->featConfig:Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    return-object v0
.end method

.method public final getKeywordsFile()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsFile:Ljava/lang/String;

    return-object v0
.end method

.method public final getKeywordsScore()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsScore:F

    return v0
.end method

.method public final getKeywordsThreshold()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsThreshold:F

    return v0
.end method

.method public final getMaxActivePaths()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->maxActivePaths:I

    return v0
.end method

.method public final getModelConfig()Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->modelConfig:Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    return-object v0
.end method

.method public final getNumTrailingBlanks()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->numTrailingBlanks:I

    return v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->featConfig:Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->modelConfig:Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->maxActivePaths:I

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsFile:Ljava/lang/String;

    const/16 v2, 0x1f

    .line 0
    invoke-static {v0, v1, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsScore:F

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(FII)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsThreshold:F

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(FII)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->numTrailingBlanks:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final setFeatConfig(Lcom/k2fsa/sherpa/onnx/FeatureConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->featConfig:Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    return-void
.end method

.method public final setKeywordsFile(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsFile:Ljava/lang/String;

    return-void
.end method

.method public final setKeywordsScore(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsScore:F

    return-void
.end method

.method public final setKeywordsThreshold(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsThreshold:F

    return-void
.end method

.method public final setMaxActivePaths(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->maxActivePaths:I

    return-void
.end method

.method public final setModelConfig(Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->modelConfig:Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    return-void
.end method

.method public final setNumTrailingBlanks(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->numTrailingBlanks:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "KeywordSpotterConfig(featConfig="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->featConfig:Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", modelConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->modelConfig:Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", maxActivePaths="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->maxActivePaths:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", keywordsFile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsFile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", keywordsScore="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsScore:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", keywordsThreshold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->keywordsThreshold:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", numTrailingBlanks="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->numTrailingBlanks:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
