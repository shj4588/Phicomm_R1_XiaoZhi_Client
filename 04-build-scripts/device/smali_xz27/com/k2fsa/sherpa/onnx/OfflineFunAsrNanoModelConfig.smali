.class public final Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private embedding:Ljava/lang/String;

.field private encoderAdaptor:Ljava/lang/String;

.field private hotwords:Ljava/lang/String;

.field private itn:Z

.field private language:Ljava/lang/String;

.field private llm:Ljava/lang/String;

.field private maxNewTokens:I

.field private seed:I

.field private systemPrompt:Ljava/lang/String;

.field private temperature:F

.field private tokenizer:Ljava/lang/String;

.field private topP:F

.field private userPrompt:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 17

    const/4 v1, 0x0

    const/4 v2, 0x0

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

    const/16 v14, 0x1fff

    const/4 v15, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v15}, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFFILjava/lang/String;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFFILjava/lang/String;ZLjava/lang/String;)V
    .registers 15

    const-string v0, "encoderAdaptor"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "llm"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "embedding"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tokenizer"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemPrompt"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userPrompt"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "language"

    invoke-static {p11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hotwords"

    invoke-static {p13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->encoderAdaptor:Ljava/lang/String;

    iput-object p2, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->llm:Ljava/lang/String;

    iput-object p3, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->embedding:Ljava/lang/String;

    iput-object p4, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->tokenizer:Ljava/lang/String;

    iput-object p5, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->systemPrompt:Ljava/lang/String;

    iput-object p6, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->userPrompt:Ljava/lang/String;

    iput p7, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->maxNewTokens:I

    iput p8, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->temperature:F

    iput p9, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->topP:F

    iput p10, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->seed:I

    iput-object p11, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->language:Ljava/lang/String;

    iput-boolean p12, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->itn:Z

    iput-object p13, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->hotwords:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFFILjava/lang/String;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 30

    move/from16 v0, p14

    and-int/lit8 v1, v0, 0x1

    const-string v2, ""

    if-eqz v1, :cond_a

    move-object v1, v2

    goto :goto_b

    :cond_a
    move-object v1, p1

    :goto_b
    and-int/lit8 v3, v0, 0x2

    if-eqz v3, :cond_11

    move-object v3, v2

    goto :goto_13

    :cond_11
    move-object/from16 v3, p2

    :goto_13
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_19

    move-object v4, v2

    goto :goto_1b

    :cond_19
    move-object/from16 v4, p3

    :goto_1b
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_21

    move-object v5, v2

    goto :goto_23

    :cond_21
    move-object/from16 v5, p4

    :goto_23
    and-int/lit8 v6, v0, 0x10

    if-eqz v6, :cond_2a

    const-string v6, "You are a helpful assistant."

    goto :goto_2c

    :cond_2a
    move-object/from16 v6, p5

    :goto_2c
    and-int/lit8 v7, v0, 0x20

    if-eqz v7, :cond_33

    const-string v7, "\u8bed\u97f3\u8f6c\u5199\uff1a"

    goto :goto_35

    :cond_33
    move-object/from16 v7, p6

    :goto_35
    and-int/lit8 v8, v0, 0x40

    if-eqz v8, :cond_3c

    const/16 v8, 0x200

    goto :goto_3e

    :cond_3c
    move/from16 v8, p7

    :goto_3e
    and-int/lit16 v9, v0, 0x80

    if-eqz v9, :cond_46

    const v9, 0x358637bd    # 1.0E-6f

    goto :goto_48

    :cond_46
    move/from16 v9, p8

    :goto_48
    and-int/lit16 v10, v0, 0x100

    if-eqz v10, :cond_50

    const v10, 0x3f4ccccd    # 0.8f

    goto :goto_52

    :cond_50
    move/from16 v10, p9

    :goto_52
    and-int/lit16 v11, v0, 0x200

    if-eqz v11, :cond_59

    const/16 v11, 0x2a

    goto :goto_5b

    :cond_59
    move/from16 v11, p10

    :goto_5b
    and-int/lit16 v12, v0, 0x400

    if-eqz v12, :cond_61

    move-object v12, v2

    goto :goto_63

    :cond_61
    move-object/from16 v12, p11

    :goto_63
    and-int/lit16 v13, v0, 0x800

    if-eqz v13, :cond_69

    const/4 v13, 0x1

    goto :goto_6b

    :cond_69
    move/from16 v13, p12

    :goto_6b
    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_70

    goto :goto_72

    :cond_70
    move-object/from16 v2, p13

    :goto_72
    move-object p1, p0

    move-object/from16 p2, v1

    move-object/from16 p3, v3

    move-object/from16 p4, v4

    move-object/from16 p5, v5

    move-object/from16 p6, v6

    move-object/from16 p7, v7

    move/from16 p8, v8

    move/from16 p9, v9

    move/from16 p10, v10

    move/from16 p11, v11

    move-object/from16 p12, v12

    move/from16 p13, v13

    move-object/from16 p14, v2

    invoke-direct/range {p1 .. p14}, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFFILjava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFFILjava/lang/String;ZLjava/lang/String;ILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;
    .registers 30

    move-object v0, p0

    move/from16 v1, p14

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->encoderAdaptor:Ljava/lang/String;

    goto :goto_b

    :cond_a
    move-object v2, p1

    :goto_b
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_12

    iget-object v3, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->llm:Ljava/lang/String;

    goto :goto_14

    :cond_12
    move-object/from16 v3, p2

    :goto_14
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1b

    iget-object v4, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->embedding:Ljava/lang/String;

    goto :goto_1d

    :cond_1b
    move-object/from16 v4, p3

    :goto_1d
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_24

    iget-object v5, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->tokenizer:Ljava/lang/String;

    goto :goto_26

    :cond_24
    move-object/from16 v5, p4

    :goto_26
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2d

    iget-object v6, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->systemPrompt:Ljava/lang/String;

    goto :goto_2f

    :cond_2d
    move-object/from16 v6, p5

    :goto_2f
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_36

    iget-object v7, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->userPrompt:Ljava/lang/String;

    goto :goto_38

    :cond_36
    move-object/from16 v7, p6

    :goto_38
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3f

    iget v8, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->maxNewTokens:I

    goto :goto_41

    :cond_3f
    move/from16 v8, p7

    :goto_41
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_48

    iget v9, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->temperature:F

    goto :goto_4a

    :cond_48
    move/from16 v9, p8

    :goto_4a
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_51

    iget v10, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->topP:F

    goto :goto_53

    :cond_51
    move/from16 v10, p9

    :goto_53
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_5a

    iget v11, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->seed:I

    goto :goto_5c

    :cond_5a
    move/from16 v11, p10

    :goto_5c
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_63

    iget-object v12, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->language:Ljava/lang/String;

    goto :goto_65

    :cond_63
    move-object/from16 v12, p11

    :goto_65
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_6c

    iget-boolean v13, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->itn:Z

    goto :goto_6e

    :cond_6c
    move/from16 v13, p12

    :goto_6e
    and-int/lit16 v1, v1, 0x1000

    if-eqz v1, :cond_75

    iget-object v1, v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->hotwords:Ljava/lang/String;

    goto :goto_77

    :cond_75
    move-object/from16 v1, p13

    :goto_77
    move-object p1, v2

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move-object/from16 p11, v12

    move/from16 p12, v13

    move-object/from16 p13, v1

    invoke-virtual/range {p0 .. p13}, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFFILjava/lang/String;ZLjava/lang/String;)Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->encoderAdaptor:Ljava/lang/String;

    return-object v0
.end method

.method public final component10()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->seed:I

    return v0
.end method

.method public final component11()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->language:Ljava/lang/String;

    return-object v0
.end method

.method public final component12()Z
    .registers 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->itn:Z

    return v0
.end method

.method public final component13()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->hotwords:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->llm:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->embedding:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->tokenizer:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->systemPrompt:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->userPrompt:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->maxNewTokens:I

    return v0
.end method

.method public final component8()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->temperature:F

    return v0
.end method

.method public final component9()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->topP:F

    return v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFFILjava/lang/String;ZLjava/lang/String;)Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;
    .registers 29

    const-string v0, "encoderAdaptor"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "llm"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "embedding"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tokenizer"

    move-object/from16 v5, p4

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemPrompt"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userPrompt"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "language"

    move-object/from16 v12, p11

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hotwords"

    move-object/from16 v14, p13

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    move-object v1, v0

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v13, p12

    invoke-direct/range {v1 .. v14}, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFFILjava/lang/String;ZLjava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->encoderAdaptor:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->encoderAdaptor:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->llm:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->llm:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->embedding:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->embedding:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->tokenizer:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->tokenizer:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->systemPrompt:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->systemPrompt:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->userPrompt:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->userPrompt:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    return v2

    :cond_4e
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->maxNewTokens:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->maxNewTokens:I

    if-eq v1, v3, :cond_55

    return v2

    :cond_55
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->temperature:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->temperature:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_60

    return v2

    :cond_60
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->topP:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->topP:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_6b

    return v2

    :cond_6b
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->seed:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->seed:I

    if-eq v1, v3, :cond_72

    return v2

    :cond_72
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->language:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->language:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7d

    return v2

    :cond_7d
    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->itn:Z

    iget-boolean v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->itn:Z

    if-eq v1, v3, :cond_84

    return v2

    :cond_84
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->hotwords:Ljava/lang/String;

    iget-object p1, p1, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->hotwords:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8f

    return v2

    :cond_8f
    return v0
.end method

.method public final getEmbedding()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->embedding:Ljava/lang/String;

    return-object v0
.end method

.method public final getEncoderAdaptor()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->encoderAdaptor:Ljava/lang/String;

    return-object v0
.end method

.method public final getHotwords()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->hotwords:Ljava/lang/String;

    return-object v0
.end method

.method public final getItn()Z
    .registers 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->itn:Z

    return v0
.end method

.method public final getLanguage()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->language:Ljava/lang/String;

    return-object v0
.end method

.method public final getLlm()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->llm:Ljava/lang/String;

    return-object v0
.end method

.method public final getMaxNewTokens()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->maxNewTokens:I

    return v0
.end method

.method public final getSeed()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->seed:I

    return v0
.end method

.method public final getSystemPrompt()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->systemPrompt:Ljava/lang/String;

    return-object v0
.end method

.method public final getTemperature()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->temperature:F

    return v0
.end method

.method public final getTokenizer()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->tokenizer:Ljava/lang/String;

    return-object v0
.end method

.method public final getTopP()F
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->topP:F

    return v0
.end method

.method public final getUserPrompt()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->userPrompt:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->encoderAdaptor:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->llm:Ljava/lang/String;

    const/16 v2, 0x1f

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->embedding:Ljava/lang/String;

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->tokenizer:Ljava/lang/String;

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->systemPrompt:Ljava/lang/String;

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->userPrompt:Ljava/lang/String;

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->maxNewTokens:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->temperature:F

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(FII)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->topP:F

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(FII)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->seed:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->language:Ljava/lang/String;

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->itn:Z

    if-eqz v1, :cond_49

    const/4 v1, 0x1

    :cond_49
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->hotwords:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final setEmbedding(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->embedding:Ljava/lang/String;

    return-void
.end method

.method public final setEncoderAdaptor(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->encoderAdaptor:Ljava/lang/String;

    return-void
.end method

.method public final setHotwords(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->hotwords:Ljava/lang/String;

    return-void
.end method

.method public final setItn(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->itn:Z

    return-void
.end method

.method public final setLanguage(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->language:Ljava/lang/String;

    return-void
.end method

.method public final setLlm(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->llm:Ljava/lang/String;

    return-void
.end method

.method public final setMaxNewTokens(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->maxNewTokens:I

    return-void
.end method

.method public final setSeed(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->seed:I

    return-void
.end method

.method public final setSystemPrompt(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->systemPrompt:Ljava/lang/String;

    return-void
.end method

.method public final setTemperature(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->temperature:F

    return-void
.end method

.method public final setTokenizer(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->tokenizer:Ljava/lang/String;

    return-void
.end method

.method public final setTopP(F)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->topP:F

    return-void
.end method

.method public final setUserPrompt(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->userPrompt:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OfflineFunAsrNanoModelConfig(encoderAdaptor="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->encoderAdaptor:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", llm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->llm:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", embedding="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->embedding:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tokenizer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->tokenizer:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", systemPrompt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->systemPrompt:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", userPrompt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->userPrompt:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", maxNewTokens="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->maxNewTokens:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", temperature="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->temperature:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", topP="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->topP:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", seed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->seed:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", language="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->language:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", itn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->itn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", hotwords="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->hotwords:Ljava/lang/String;

    const/16 v2, 0x29

    .line 0
    invoke-static {v0, v1, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
