.class public final Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private bpeVocab:Ljava/lang/String;

.field private canary:Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;

.field private cohereTranscribe:Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;

.field private debug:Z

.field private dolphin:Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;

.field private fireRedAsr:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;

.field private fireRedAsrCtc:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;

.field private funasrNano:Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

.field private medasr:Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;

.field private modelType:Ljava/lang/String;

.field private modelingUnit:Ljava/lang/String;

.field private moonshine:Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;

.field private nemo:Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;

.field private numThreads:I

.field private omnilingual:Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;

.field private paraformer:Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;

.field private provider:Ljava/lang/String;

.field private qwen3Asr:Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;

.field private senseVoice:Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;

.field private teleSpeech:Ljava/lang/String;

.field private tokens:Ljava/lang/String;

.field private transducer:Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;

.field private wenetCtc:Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;

.field private whisper:Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;

.field private zipformerCtc:Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;


# direct methods
.method public constructor <init>()V
    .registers 29

    move-object/from16 v0, p0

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

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const v26, 0x1ffffff

    const/16 v27, 0x0

    invoke-direct/range {v0 .. v27}, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 42

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    move-object/from16 v15, p15

    move-object/from16 v0, p16

    const-string v0, "transducer"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "paraformer"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "whisper"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fireRedAsr"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "moonshine"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nemo"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "senseVoice"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dolphin"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "zipformerCtc"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "wenetCtc"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "omnilingual"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "medasr"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "funasrNano"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "qwen3Asr"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fireRedAsrCtc"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "canary"

    move-object/from16 v15, p16

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cohereTranscribe"

    move-object/from16 v15, p17

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "teleSpeech"

    move-object/from16 v15, p18

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "provider"

    move-object/from16 v15, p21

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modelType"

    move-object/from16 v15, p22

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tokens"

    move-object/from16 v15, p23

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modelingUnit"

    move-object/from16 v15, p24

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bpeVocab"

    move-object/from16 v15, p25

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v0, p0

    move-object/from16 v15, p16

    iput-object v1, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->transducer:Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;

    iput-object v2, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->paraformer:Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;

    iput-object v3, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->whisper:Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;

    iput-object v4, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsr:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;

    iput-object v5, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->moonshine:Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;

    iput-object v6, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->nemo:Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;

    iput-object v7, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->senseVoice:Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;

    iput-object v8, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->dolphin:Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;

    iput-object v9, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->zipformerCtc:Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;

    iput-object v10, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->wenetCtc:Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;

    iput-object v11, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->omnilingual:Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;

    iput-object v12, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->medasr:Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;

    iput-object v13, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->funasrNano:Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    iput-object v14, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->qwen3Asr:Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsrCtc:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;

    iput-object v15, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->canary:Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;

    move-object/from16 v1, p17

    move-object/from16 v2, p18

    iput-object v1, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->cohereTranscribe:Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;

    iput-object v2, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->teleSpeech:Ljava/lang/String;

    move/from16 v1, p19

    iput v1, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->numThreads:I

    move/from16 v1, p20

    iput-boolean v1, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->debug:Z

    move-object/from16 v1, p21

    move-object/from16 v2, p22

    iput-object v1, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->provider:Ljava/lang/String;

    iput-object v2, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelType:Ljava/lang/String;

    move-object/from16 v1, p23

    move-object/from16 v2, p24

    iput-object v1, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->tokens:Ljava/lang/String;

    iput-object v2, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelingUnit:Ljava/lang/String;

    move-object/from16 v1, p25

    iput-object v1, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->bpeVocab:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 60

    move/from16 v0, p26

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_14

    new-instance v1, Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0xf

    const/4 v8, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_16

    :cond_14
    move-object/from16 v1, p1

    :goto_16
    and-int/lit8 v2, v0, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x0

    if-eqz v2, :cond_22

    new-instance v2, Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;

    invoke-direct {v2, v4, v4, v3, v4}, Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;-><init>(Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_24

    :cond_22
    move-object/from16 v2, p2

    :goto_24
    and-int/lit8 v5, v0, 0x4

    if-eqz v5, :cond_39

    new-instance v5, Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0x7f

    const/4 v15, 0x0

    move-object v6, v5

    invoke-direct/range {v6 .. v15}, Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_3b

    :cond_39
    move-object/from16 v5, p3

    :goto_3b
    and-int/lit8 v6, v0, 0x8

    if-eqz v6, :cond_45

    new-instance v6, Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;

    invoke-direct {v6, v4, v4, v3, v4}, Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_47

    :cond_45
    move-object/from16 v6, p4

    :goto_47
    and-int/lit8 v7, v0, 0x10

    if-eqz v7, :cond_5a

    new-instance v7, Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0x1f

    const/4 v15, 0x0

    move-object v8, v7

    invoke-direct/range {v8 .. v15}, Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_5c

    :cond_5a
    move-object/from16 v7, p5

    :goto_5c
    and-int/lit8 v8, v0, 0x20

    const/4 v9, 0x1

    if-eqz v8, :cond_67

    new-instance v8, Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;

    invoke-direct {v8, v4, v9, v4}, Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_69

    :cond_67
    move-object/from16 v8, p6

    :goto_69
    and-int/lit8 v10, v0, 0x40

    if-eqz v10, :cond_89

    new-instance v10, Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xf

    const/16 v16, 0x0

    move-object/from16 p1, v10

    move-object/from16 p2, v11

    move-object/from16 p3, v12

    move/from16 p4, v13

    move-object/from16 p5, v14

    move/from16 p6, v15

    move-object/from16 p7, v16

    invoke-direct/range {p1 .. p7}, Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;ZLcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_8b

    :cond_89
    move-object/from16 v10, p7

    :goto_8b
    and-int/lit16 v11, v0, 0x80

    if-eqz v11, :cond_95

    new-instance v11, Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;

    invoke-direct {v11, v4, v9, v4}, Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_97

    :cond_95
    move-object/from16 v11, p8

    :goto_97
    and-int/lit16 v12, v0, 0x100

    if-eqz v12, :cond_a1

    new-instance v12, Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;

    invoke-direct {v12, v4, v4, v3, v4}, Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;-><init>(Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_a3

    :cond_a1
    move-object/from16 v12, p9

    :goto_a3
    and-int/lit16 v3, v0, 0x200

    if-eqz v3, :cond_ad

    new-instance v3, Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;

    invoke-direct {v3, v4, v9, v4}, Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_af

    :cond_ad
    move-object/from16 v3, p10

    :goto_af
    and-int/lit16 v13, v0, 0x400

    if-eqz v13, :cond_b9

    new-instance v13, Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;

    invoke-direct {v13, v4, v9, v4}, Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_bb

    :cond_b9
    move-object/from16 v13, p11

    :goto_bb
    and-int/lit16 v14, v0, 0x800

    if-eqz v14, :cond_c5

    new-instance v14, Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;

    invoke-direct {v14, v4, v9, v4}, Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_c7

    :cond_c5
    move-object/from16 v14, p12

    :goto_c7
    and-int/lit16 v15, v0, 0x1000

    if-eqz v15, :cond_f1

    new-instance v15, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x1fff

    const/16 v31, 0x0

    move-object/from16 v16, v15

    invoke-direct/range {v16 .. v31}, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFFILjava/lang/String;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_f3

    :cond_f1
    move-object/from16 v15, p13

    :goto_f3
    and-int/lit16 v4, v0, 0x2000

    if-eqz v4, :cond_12f

    new-instance v4, Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x3ff

    const/16 v27, 0x0

    move-object/from16 p2, v4

    move-object/from16 p3, v16

    move-object/from16 p4, v17

    move-object/from16 p5, v18

    move-object/from16 p6, v19

    move/from16 p7, v20

    move/from16 p8, v21

    move/from16 p9, v22

    move/from16 p10, v23

    move/from16 p11, v24

    move-object/from16 p12, v25

    move/from16 p13, v26

    move-object/from16 p14, v27

    invoke-direct/range {p2 .. p14}, Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFILjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_131

    :cond_12f
    move-object/from16 v4, p14

    :goto_131
    and-int/lit16 v9, v0, 0x4000

    if-eqz v9, :cond_141

    new-instance v9, Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;

    move-object/from16 p27, v4

    move-object/from16 v16, v15

    const/4 v4, 0x0

    const/4 v15, 0x1

    invoke-direct {v9, v4, v15, v4}, Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_148

    :cond_141
    move-object/from16 p27, v4

    move-object/from16 v16, v15

    const/4 v15, 0x1

    move-object/from16 v9, p15

    :goto_148
    const v4, 0x8000

    and-int/2addr v4, v0

    if-eqz v4, :cond_172

    new-instance v4, Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1f

    const/16 v23, 0x0

    move-object/from16 p1, v4

    move-object/from16 p2, v17

    move-object/from16 p3, v18

    move-object/from16 p4, v19

    move-object/from16 p5, v20

    move/from16 p6, v21

    move/from16 p7, v22

    move-object/from16 p8, v23

    invoke-direct/range {p1 .. p8}, Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_174

    :cond_172
    move-object/from16 v4, p16

    :goto_174
    const/high16 v17, 0x10000

    and-int v17, v0, v17

    if-eqz v17, :cond_19e

    new-instance v17, Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1f

    const/16 v24, 0x0

    move-object/from16 p1, v17

    move-object/from16 p2, v18

    move-object/from16 p3, v19

    move-object/from16 p4, v20

    move/from16 p5, v21

    move/from16 p6, v22

    move/from16 p7, v23

    move-object/from16 p8, v24

    invoke-direct/range {p1 .. p8}, Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_1a0

    :cond_19e
    move-object/from16 v17, p17

    :goto_1a0
    const/high16 v18, 0x20000

    and-int v18, v0, v18

    const-string v19, ""

    if-eqz v18, :cond_1ab

    move-object/from16 v18, v19

    goto :goto_1ad

    :cond_1ab
    move-object/from16 v18, p18

    :goto_1ad
    const/high16 v20, 0x40000

    and-int v20, v0, v20

    if-eqz v20, :cond_1b4

    goto :goto_1b6

    :cond_1b4
    move/from16 v15, p19

    :goto_1b6
    const/high16 v20, 0x80000

    and-int v20, v0, v20

    if-eqz v20, :cond_1bf

    const/16 v20, 0x0

    goto :goto_1c1

    :cond_1bf
    move/from16 v20, p20

    :goto_1c1
    const/high16 v21, 0x100000

    and-int v21, v0, v21

    if-eqz v21, :cond_1ca

    const-string v21, "cpu"

    goto :goto_1cc

    :cond_1ca
    move-object/from16 v21, p21

    :goto_1cc
    const/high16 v22, 0x200000

    and-int v22, v0, v22

    if-eqz v22, :cond_1d5

    move-object/from16 v22, v19

    goto :goto_1d7

    :cond_1d5
    move-object/from16 v22, p22

    :goto_1d7
    const/high16 v23, 0x400000

    and-int v23, v0, v23

    if-eqz v23, :cond_1e0

    move-object/from16 v23, v19

    goto :goto_1e2

    :cond_1e0
    move-object/from16 v23, p23

    :goto_1e2
    const/high16 v24, 0x800000

    and-int v24, v0, v24

    if-eqz v24, :cond_1eb

    move-object/from16 v24, v19

    goto :goto_1ed

    :cond_1eb
    move-object/from16 v24, p24

    :goto_1ed
    const/high16 v25, 0x1000000

    and-int v0, v0, v25

    if-eqz v0, :cond_1f4

    goto :goto_1f6

    :cond_1f4
    move-object/from16 v19, p25

    :goto_1f6
    move-object/from16 p1, p0

    move-object/from16 p2, v1

    move-object/from16 p3, v2

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v10

    move-object/from16 p9, v11

    move-object/from16 p10, v12

    move-object/from16 p11, v3

    move-object/from16 p12, v13

    move-object/from16 p13, v14

    move-object/from16 p14, v16

    move-object/from16 p15, p27

    move-object/from16 p16, v9

    move-object/from16 p17, v4

    move-object/from16 p18, v17

    move-object/from16 p19, v18

    move/from16 p20, v15

    move/from16 p21, v20

    move-object/from16 p22, v21

    move-object/from16 p23, v22

    move-object/from16 p24, v23

    move-object/from16 p25, v24

    move-object/from16 p26, v19

    invoke-direct/range {p1 .. p26}, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;
    .registers 45

    move-object/from16 v0, p0

    move/from16 v1, p26

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_b

    iget-object v2, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->transducer:Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;

    goto :goto_d

    :cond_b
    move-object/from16 v2, p1

    :goto_d
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_14

    iget-object v3, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->paraformer:Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;

    goto :goto_16

    :cond_14
    move-object/from16 v3, p2

    :goto_16
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1d

    iget-object v4, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->whisper:Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;

    goto :goto_1f

    :cond_1d
    move-object/from16 v4, p3

    :goto_1f
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_26

    iget-object v5, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsr:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;

    goto :goto_28

    :cond_26
    move-object/from16 v5, p4

    :goto_28
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2f

    iget-object v6, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->moonshine:Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;

    goto :goto_31

    :cond_2f
    move-object/from16 v6, p5

    :goto_31
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_38

    iget-object v7, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->nemo:Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;

    goto :goto_3a

    :cond_38
    move-object/from16 v7, p6

    :goto_3a
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_41

    iget-object v8, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->senseVoice:Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;

    goto :goto_43

    :cond_41
    move-object/from16 v8, p7

    :goto_43
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_4a

    iget-object v9, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->dolphin:Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;

    goto :goto_4c

    :cond_4a
    move-object/from16 v9, p8

    :goto_4c
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_53

    iget-object v10, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->zipformerCtc:Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;

    goto :goto_55

    :cond_53
    move-object/from16 v10, p9

    :goto_55
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_5c

    iget-object v11, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->wenetCtc:Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;

    goto :goto_5e

    :cond_5c
    move-object/from16 v11, p10

    :goto_5e
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_65

    iget-object v12, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->omnilingual:Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;

    goto :goto_67

    :cond_65
    move-object/from16 v12, p11

    :goto_67
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_6e

    iget-object v13, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->medasr:Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;

    goto :goto_70

    :cond_6e
    move-object/from16 v13, p12

    :goto_70
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_77

    iget-object v14, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->funasrNano:Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    goto :goto_79

    :cond_77
    move-object/from16 v14, p13

    :goto_79
    and-int/lit16 v15, v1, 0x2000

    if-eqz v15, :cond_80

    iget-object v15, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->qwen3Asr:Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;

    goto :goto_82

    :cond_80
    move-object/from16 v15, p14

    :goto_82
    move-object/from16 p14, v15

    and-int/lit16 v15, v1, 0x4000

    if-eqz v15, :cond_8b

    iget-object v15, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsrCtc:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;

    goto :goto_8d

    :cond_8b
    move-object/from16 v15, p15

    :goto_8d
    const v16, 0x8000

    and-int v16, v1, v16

    move-object/from16 p15, v15

    if-eqz v16, :cond_99

    iget-object v15, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->canary:Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;

    goto :goto_9b

    :cond_99
    move-object/from16 v15, p16

    :goto_9b
    const/high16 v16, 0x10000

    and-int v16, v1, v16

    move-object/from16 p16, v15

    if-eqz v16, :cond_a6

    iget-object v15, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->cohereTranscribe:Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;

    goto :goto_a8

    :cond_a6
    move-object/from16 v15, p17

    :goto_a8
    const/high16 v16, 0x20000

    and-int v16, v1, v16

    move-object/from16 p17, v15

    if-eqz v16, :cond_b3

    iget-object v15, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->teleSpeech:Ljava/lang/String;

    goto :goto_b5

    :cond_b3
    move-object/from16 v15, p18

    :goto_b5
    const/high16 v16, 0x40000

    and-int v16, v1, v16

    move-object/from16 p18, v15

    if-eqz v16, :cond_c0

    iget v15, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->numThreads:I

    goto :goto_c2

    :cond_c0
    move/from16 v15, p19

    :goto_c2
    const/high16 v16, 0x80000

    and-int v16, v1, v16

    move/from16 p19, v15

    if-eqz v16, :cond_cd

    iget-boolean v15, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->debug:Z

    goto :goto_cf

    :cond_cd
    move/from16 v15, p20

    :goto_cf
    const/high16 v16, 0x100000

    and-int v16, v1, v16

    move/from16 p20, v15

    if-eqz v16, :cond_da

    iget-object v15, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->provider:Ljava/lang/String;

    goto :goto_dc

    :cond_da
    move-object/from16 v15, p21

    :goto_dc
    const/high16 v16, 0x200000

    and-int v16, v1, v16

    move-object/from16 p21, v15

    if-eqz v16, :cond_e7

    iget-object v15, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelType:Ljava/lang/String;

    goto :goto_e9

    :cond_e7
    move-object/from16 v15, p22

    :goto_e9
    const/high16 v16, 0x400000

    and-int v16, v1, v16

    move-object/from16 p22, v15

    if-eqz v16, :cond_f4

    iget-object v15, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->tokens:Ljava/lang/String;

    goto :goto_f6

    :cond_f4
    move-object/from16 v15, p23

    :goto_f6
    const/high16 v16, 0x800000

    and-int v16, v1, v16

    move-object/from16 p23, v15

    if-eqz v16, :cond_101

    iget-object v15, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelingUnit:Ljava/lang/String;

    goto :goto_103

    :cond_101
    move-object/from16 v15, p24

    :goto_103
    const/high16 v16, 0x1000000

    and-int v1, v1, v16

    if-eqz v1, :cond_10c

    iget-object v1, v0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->bpeVocab:Ljava/lang/String;

    goto :goto_10e

    :cond_10c
    move-object/from16 v1, p25

    :goto_10e
    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v11

    move-object/from16 p11, v12

    move-object/from16 p12, v13

    move-object/from16 p13, v14

    move-object/from16 p24, v15

    move-object/from16 p25, v1

    invoke-virtual/range {p0 .. p25}, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->copy(Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->transducer:Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;

    return-object v0
.end method

.method public final component10()Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->wenetCtc:Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;

    return-object v0
.end method

.method public final component11()Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->omnilingual:Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;

    return-object v0
.end method

.method public final component12()Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->medasr:Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;

    return-object v0
.end method

.method public final component13()Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->funasrNano:Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    return-object v0
.end method

.method public final component14()Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->qwen3Asr:Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;

    return-object v0
.end method

.method public final component15()Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsrCtc:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;

    return-object v0
.end method

.method public final component16()Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->canary:Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;

    return-object v0
.end method

.method public final component17()Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->cohereTranscribe:Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;

    return-object v0
.end method

.method public final component18()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->teleSpeech:Ljava/lang/String;

    return-object v0
.end method

.method public final component19()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->numThreads:I

    return v0
.end method

.method public final component2()Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->paraformer:Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;

    return-object v0
.end method

.method public final component20()Z
    .registers 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->debug:Z

    return v0
.end method

.method public final component21()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->provider:Ljava/lang/String;

    return-object v0
.end method

.method public final component22()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelType:Ljava/lang/String;

    return-object v0
.end method

.method public final component23()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->tokens:Ljava/lang/String;

    return-object v0
.end method

.method public final component24()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelingUnit:Ljava/lang/String;

    return-object v0
.end method

.method public final component25()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->bpeVocab:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->whisper:Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;

    return-object v0
.end method

.method public final component4()Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsr:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;

    return-object v0
.end method

.method public final component5()Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->moonshine:Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;

    return-object v0
.end method

.method public final component6()Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->nemo:Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;

    return-object v0
.end method

.method public final component7()Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->senseVoice:Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;

    return-object v0
.end method

.method public final component8()Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->dolphin:Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;

    return-object v0
.end method

.method public final component9()Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->zipformerCtc:Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;

    return-object v0
.end method

.method public final copy(Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;
    .registers 54

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    move-object/from16 v15, p15

    move-object/from16 v16, p16

    move-object/from16 v17, p17

    move-object/from16 v18, p18

    move/from16 v19, p19

    move/from16 v20, p20

    move-object/from16 v21, p21

    move-object/from16 v22, p22

    move-object/from16 v23, p23

    move-object/from16 v24, p24

    move-object/from16 v25, p25

    const-string v0, "transducer"

    move-object/from16 v26, v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "paraformer"

    move-object/from16 v1, p2

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "whisper"

    move-object/from16 v1, p3

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fireRedAsr"

    move-object/from16 v1, p4

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "moonshine"

    move-object/from16 v1, p5

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nemo"

    move-object/from16 v1, p6

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "senseVoice"

    move-object/from16 v1, p7

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dolphin"

    move-object/from16 v1, p8

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "zipformerCtc"

    move-object/from16 v1, p9

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "wenetCtc"

    move-object/from16 v1, p10

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "omnilingual"

    move-object/from16 v1, p11

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "medasr"

    move-object/from16 v1, p12

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "funasrNano"

    move-object/from16 v1, p13

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "qwen3Asr"

    move-object/from16 v1, p14

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fireRedAsrCtc"

    move-object/from16 v1, p15

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "canary"

    move-object/from16 v1, p16

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cohereTranscribe"

    move-object/from16 v1, p17

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "teleSpeech"

    move-object/from16 v1, p18

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "provider"

    move-object/from16 v1, p21

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modelType"

    move-object/from16 v1, p22

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tokens"

    move-object/from16 v1, p23

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modelingUnit"

    move-object/from16 v1, p24

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bpeVocab"

    move-object/from16 v1, p25

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v27, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;

    move-object/from16 v0, v27

    move-object/from16 v1, v26

    invoke-direct/range {v0 .. v25}, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v27
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->transducer:Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->transducer:Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->paraformer:Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->paraformer:Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->whisper:Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->whisper:Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsr:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsr:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->moonshine:Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->moonshine:Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->nemo:Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->nemo:Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    return v2

    :cond_4e
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->senseVoice:Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->senseVoice:Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    return v2

    :cond_59
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->dolphin:Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->dolphin:Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    return v2

    :cond_64
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->zipformerCtc:Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->zipformerCtc:Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6f

    return v2

    :cond_6f
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->wenetCtc:Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->wenetCtc:Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7a

    return v2

    :cond_7a
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->omnilingual:Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->omnilingual:Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_85

    return v2

    :cond_85
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->medasr:Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->medasr:Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_90

    return v2

    :cond_90
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->funasrNano:Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->funasrNano:Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9b

    return v2

    :cond_9b
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->qwen3Asr:Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->qwen3Asr:Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a6

    return v2

    :cond_a6
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsrCtc:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsrCtc:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b1

    return v2

    :cond_b1
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->canary:Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->canary:Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_bc

    return v2

    :cond_bc
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->cohereTranscribe:Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->cohereTranscribe:Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c7

    return v2

    :cond_c7
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->teleSpeech:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->teleSpeech:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d2

    return v2

    :cond_d2
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->numThreads:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->numThreads:I

    if-eq v1, v3, :cond_d9

    return v2

    :cond_d9
    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->debug:Z

    iget-boolean v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->debug:Z

    if-eq v1, v3, :cond_e0

    return v2

    :cond_e0
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->provider:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->provider:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_eb

    return v2

    :cond_eb
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelType:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelType:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f6

    return v2

    :cond_f6
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->tokens:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->tokens:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_101

    return v2

    :cond_101
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelingUnit:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelingUnit:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10c

    return v2

    :cond_10c
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->bpeVocab:Ljava/lang/String;

    iget-object p1, p1, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->bpeVocab:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_117

    return v2

    :cond_117
    return v0
.end method

.method public final getBpeVocab()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->bpeVocab:Ljava/lang/String;

    return-object v0
.end method

.method public final getCanary()Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->canary:Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;

    return-object v0
.end method

.method public final getCohereTranscribe()Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->cohereTranscribe:Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;

    return-object v0
.end method

.method public final getDebug()Z
    .registers 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->debug:Z

    return v0
.end method

.method public final getDolphin()Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->dolphin:Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;

    return-object v0
.end method

.method public final getFireRedAsr()Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsr:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;

    return-object v0
.end method

.method public final getFireRedAsrCtc()Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsrCtc:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;

    return-object v0
.end method

.method public final getFunasrNano()Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->funasrNano:Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    return-object v0
.end method

.method public final getMedasr()Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->medasr:Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;

    return-object v0
.end method

.method public final getModelType()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelType:Ljava/lang/String;

    return-object v0
.end method

.method public final getModelingUnit()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelingUnit:Ljava/lang/String;

    return-object v0
.end method

.method public final getMoonshine()Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->moonshine:Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;

    return-object v0
.end method

.method public final getNemo()Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->nemo:Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;

    return-object v0
.end method

.method public final getNumThreads()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->numThreads:I

    return v0
.end method

.method public final getOmnilingual()Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->omnilingual:Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;

    return-object v0
.end method

.method public final getParaformer()Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->paraformer:Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;

    return-object v0
.end method

.method public final getProvider()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->provider:Ljava/lang/String;

    return-object v0
.end method

.method public final getQwen3Asr()Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->qwen3Asr:Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;

    return-object v0
.end method

.method public final getSenseVoice()Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->senseVoice:Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;

    return-object v0
.end method

.method public final getTeleSpeech()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->teleSpeech:Ljava/lang/String;

    return-object v0
.end method

.method public final getTokens()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->tokens:Ljava/lang/String;

    return-object v0
.end method

.method public final getTransducer()Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->transducer:Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;

    return-object v0
.end method

.method public final getWenetCtc()Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->wenetCtc:Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;

    return-object v0
.end method

.method public final getWhisper()Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->whisper:Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;

    return-object v0
.end method

.method public final getZipformerCtc()Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->zipformerCtc:Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->transducer:Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->paraformer:Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->whisper:Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsr:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->moonshine:Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->nemo:Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->senseVoice:Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->dolphin:Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->zipformerCtc:Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->wenetCtc:Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->omnilingual:Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->medasr:Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->funasrNano:Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->qwen3Asr:Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsrCtc:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->canary:Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->cohereTranscribe:Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->teleSpeech:Ljava/lang/String;

    const/16 v2, 0x1f

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->numThreads:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->debug:Z

    if-eqz v1, :cond_aa

    const/4 v1, 0x1

    :cond_aa
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->provider:Ljava/lang/String;

    const/16 v2, 0x1f

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelType:Ljava/lang/String;

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->tokens:Ljava/lang/String;

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelingUnit:Ljava/lang/String;

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->bpeVocab:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final setBpeVocab(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->bpeVocab:Ljava/lang/String;

    return-void
.end method

.method public final setCanary(Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->canary:Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;

    return-void
.end method

.method public final setCohereTranscribe(Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->cohereTranscribe:Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;

    return-void
.end method

.method public final setDebug(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->debug:Z

    return-void
.end method

.method public final setDolphin(Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->dolphin:Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;

    return-void
.end method

.method public final setFireRedAsr(Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsr:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;

    return-void
.end method

.method public final setFireRedAsrCtc(Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsrCtc:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;

    return-void
.end method

.method public final setFunasrNano(Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->funasrNano:Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    return-void
.end method

.method public final setMedasr(Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->medasr:Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;

    return-void
.end method

.method public final setModelType(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelType:Ljava/lang/String;

    return-void
.end method

.method public final setModelingUnit(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelingUnit:Ljava/lang/String;

    return-void
.end method

.method public final setMoonshine(Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->moonshine:Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;

    return-void
.end method

.method public final setNemo(Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->nemo:Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;

    return-void
.end method

.method public final setNumThreads(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->numThreads:I

    return-void
.end method

.method public final setOmnilingual(Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->omnilingual:Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;

    return-void
.end method

.method public final setParaformer(Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->paraformer:Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;

    return-void
.end method

.method public final setProvider(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->provider:Ljava/lang/String;

    return-void
.end method

.method public final setQwen3Asr(Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->qwen3Asr:Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;

    return-void
.end method

.method public final setSenseVoice(Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->senseVoice:Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;

    return-void
.end method

.method public final setTeleSpeech(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->teleSpeech:Ljava/lang/String;

    return-void
.end method

.method public final setTokens(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->tokens:Ljava/lang/String;

    return-void
.end method

.method public final setTransducer(Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->transducer:Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;

    return-void
.end method

.method public final setWenetCtc(Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->wenetCtc:Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;

    return-void
.end method

.method public final setWhisper(Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->whisper:Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;

    return-void
.end method

.method public final setZipformerCtc(Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->zipformerCtc:Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OfflineModelConfig(transducer="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->transducer:Lcom/k2fsa/sherpa/onnx/OfflineTransducerModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", paraformer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->paraformer:Lcom/k2fsa/sherpa/onnx/OfflineParaformerModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", whisper="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->whisper:Lcom/k2fsa/sherpa/onnx/OfflineWhisperModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", fireRedAsr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsr:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", moonshine="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->moonshine:Lcom/k2fsa/sherpa/onnx/OfflineMoonshineModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", nemo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->nemo:Lcom/k2fsa/sherpa/onnx/OfflineNemoEncDecCtcModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", senseVoice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->senseVoice:Lcom/k2fsa/sherpa/onnx/OfflineSenseVoiceModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", dolphin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->dolphin:Lcom/k2fsa/sherpa/onnx/OfflineDolphinModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", zipformerCtc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->zipformerCtc:Lcom/k2fsa/sherpa/onnx/OfflineZipformerCtcModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", wenetCtc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->wenetCtc:Lcom/k2fsa/sherpa/onnx/OfflineWenetCtcModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", omnilingual="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->omnilingual:Lcom/k2fsa/sherpa/onnx/OfflineOmnilingualAsrCtcModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", medasr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->medasr:Lcom/k2fsa/sherpa/onnx/OfflineMedAsrCtcModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", funasrNano="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->funasrNano:Lcom/k2fsa/sherpa/onnx/OfflineFunAsrNanoModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", qwen3Asr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->qwen3Asr:Lcom/k2fsa/sherpa/onnx/OfflineQwen3AsrModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", fireRedAsrCtc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->fireRedAsrCtc:Lcom/k2fsa/sherpa/onnx/OfflineFireRedAsrCtcModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", canary="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->canary:Lcom/k2fsa/sherpa/onnx/OfflineCanaryModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", cohereTranscribe="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->cohereTranscribe:Lcom/k2fsa/sherpa/onnx/OfflineCohereTranscribeModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", teleSpeech="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->teleSpeech:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", numThreads="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->numThreads:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", debug="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->debug:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", provider="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->provider:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", modelType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tokens="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->tokens:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", modelingUnit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->modelingUnit:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", bpeVocab="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineModelConfig;->bpeVocab:Ljava/lang/String;

    const/16 v2, 0x29

    .line 0
    invoke-static {v0, v1, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
