.class public final Lcom/k2fsa/sherpa/onnx/OnlineRecognizerKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final getEndpointConfig()Lcom/k2fsa/sherpa/onnx/EndpointConfig;
    .registers 7

    new-instance v0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;

    new-instance v1, Lcom/k2fsa/sherpa/onnx/EndpointRule;

    const/4 v2, 0x0

    const v3, 0x4019999a    # 2.4f

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lcom/k2fsa/sherpa/onnx/EndpointRule;-><init>(ZFF)V

    new-instance v3, Lcom/k2fsa/sherpa/onnx/EndpointRule;

    const/4 v5, 0x1

    const v6, 0x3fb33333    # 1.4f

    invoke-direct {v3, v5, v6, v4}, Lcom/k2fsa/sherpa/onnx/EndpointRule;-><init>(ZFF)V

    new-instance v5, Lcom/k2fsa/sherpa/onnx/EndpointRule;

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-direct {v5, v2, v4, v6}, Lcom/k2fsa/sherpa/onnx/EndpointRule;-><init>(ZFF)V

    invoke-direct {v0, v1, v3, v5}, Lcom/k2fsa/sherpa/onnx/EndpointConfig;-><init>(Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;)V

    return-object v0
.end method

.method public static final getModelConfig(I)Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;
    .registers 35

    move/from16 v0, p0

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_774

    const/16 v1, 0x3e9

    if-eq v0, v1, :cond_74b

    packed-switch v0, :pswitch_data_7aa

    const-string v1, "libQnnSystem.so"

    const-string v2, "libQnnHtp.so"

    packed-switch v0, :pswitch_data_7f2

    const/4 v0, 0x0

    return-object v0

    :pswitch_16
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v10, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lcom/k2fsa/sherpa/onnx/QnnConfig;

    const-string v3, "sherpa-onnx-qnn-SM8850-binary-x-asr-streaming-zipformer-transducer-zh-en-punct-2026-06-05-chunk-size-480ms/encoder.bin,sherpa-onnx-qnn-SM8850-binary-x-asr-streaming-zipformer-transducer-zh-en-punct-2026-06-05-chunk-size-480ms/decoder.bin,sherpa-onnx-qnn-SM8850-binary-x-asr-streaming-zipformer-transducer-zh-en-punct-2026-06-05-chunk-size-480ms/joiner.bin"

    invoke-direct {v7, v2, v3, v1}, Lcom/k2fsa/sherpa/onnx/QnnConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x7

    const/4 v9, 0x0

    move-object v3, v10

    invoke-direct/range {v3 .. v9}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x0

    const-string v7, "sherpa-onnx-qnn-SM8850-binary-x-asr-streaming-zipformer-transducer-zh-en-punct-2026-06-05-chunk-size-480ms/tokens.txt"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v11, "qnn"

    const-string v12, "zipformer"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xcde

    const/16 v16, 0x0

    move-object v1, v0

    move-object v2, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move v14, v15

    move-object/from16 v15, v16

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_46
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v18, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lcom/k2fsa/sherpa/onnx/QnnConfig;

    const-string v3, "sherpa-onnx-qnn-SM8850-binary-x-asr-streaming-zipformer-transducer-zh-en-2026-06-05-chunk-size-480ms/encoder.bin,sherpa-onnx-qnn-SM8850-binary-x-asr-streaming-zipformer-transducer-zh-en-2026-06-05-chunk-size-480ms/decoder.bin,sherpa-onnx-qnn-SM8850-binary-x-asr-streaming-zipformer-transducer-zh-en-2026-06-05-chunk-size-480ms/joiner.bin"

    invoke-direct {v7, v2, v3, v1}, Lcom/k2fsa/sherpa/onnx/QnnConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x7

    const/4 v9, 0x0

    move-object/from16 v3, v18

    invoke-direct/range {v3 .. v9}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-qnn-SM8850-binary-x-asr-streaming-zipformer-transducer-zh-en-2026-06-05-chunk-size-480ms/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-string v26, "qnn"

    const-string v27, "zipformer"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xcde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_7b
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v3, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    new-instance v4, Lcom/k2fsa/sherpa/onnx/QnnConfig;

    const-string v5, "sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-punct-2026-06-05-chunk-size-480ms-android-aarch64/encoder.bin,sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-punct-2026-06-05-chunk-size-480ms-android-aarch64/decoder.bin,sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-punct-2026-06-05-chunk-size-480ms-android-aarch64/joiner.bin"

    invoke-direct {v4, v2, v5, v1}, Lcom/k2fsa/sherpa/onnx/QnnConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-punct-2026-06-05-chunk-size-480ms-android-aarch64/libencoder.so"

    const-string v2, "sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-punct-2026-06-05-chunk-size-480ms-android-aarch64/libdecoder.so"

    const-string v5, "sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-punct-2026-06-05-chunk-size-480ms-android-aarch64/libjoiner.so"

    invoke-direct {v3, v1, v2, v5, v4}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v8, "sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-punct-2026-06-05-chunk-size-480ms-android-aarch64/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v11, "qnn"

    const-string v12, "zipformer"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xcde

    const/16 v16, 0x0

    move-object v1, v0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move v8, v9

    move v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move v14, v15

    move-object/from16 v15, v16

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_b5
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v3, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    new-instance v4, Lcom/k2fsa/sherpa/onnx/QnnConfig;

    const-string v5, "sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-2026-06-05-chunk-size-480ms-android-aarch64/encoder.bin,sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-2026-06-05-chunk-size-480ms-android-aarch64/decoder.bin,sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-2026-06-05-chunk-size-480ms-android-aarch64/joiner.bin"

    invoke-direct {v4, v2, v5, v1}, Lcom/k2fsa/sherpa/onnx/QnnConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-2026-06-05-chunk-size-480ms-android-aarch64/libencoder.so"

    const-string v2, "sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-2026-06-05-chunk-size-480ms-android-aarch64/libdecoder.so"

    const-string v5, "sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-2026-06-05-chunk-size-480ms-android-aarch64/libjoiner.so"

    invoke-direct {v3, v1, v2, v5, v4}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-qnn-x-asr-streaming-zipformer-transducer-zh-en-2026-06-05-chunk-size-480ms-android-aarch64/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-string v26, "qnn"

    const-string v27, "zipformer"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xcde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    move-object/from16 v18, v3

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_eb
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v10, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lcom/k2fsa/sherpa/onnx/QnnConfig;

    const-string v3, "sherpa-onnx-qnn-SM8850-binary-streaming-zipformer-transducer-zh-en-2023-03-20-chunk-size-32/encoder.bin,sherpa-onnx-qnn-SM8850-binary-streaming-zipformer-transducer-zh-en-2023-03-20-chunk-size-32/decoder.bin,sherpa-onnx-qnn-SM8850-binary-streaming-zipformer-transducer-zh-en-2023-03-20-chunk-size-32/joiner.bin"

    invoke-direct {v7, v2, v3, v1}, Lcom/k2fsa/sherpa/onnx/QnnConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x7

    const/4 v9, 0x0

    move-object v3, v10

    invoke-direct/range {v3 .. v9}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v1, "sherpa-onnx-qnn-SM8850-binary-streaming-zipformer-transducer-zh-en-2023-03-20-chunk-size-32/tokens.txt"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-string v13, "qnn"

    const-string v14, "zipformer"

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0xcde

    const/16 v18, 0x0

    move-object v4, v0

    move-object v5, v10

    move-object v10, v1

    invoke-direct/range {v4 .. v18}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_117
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v3, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    new-instance v4, Lcom/k2fsa/sherpa/onnx/QnnConfig;

    const-string v5, "sherpa-onnx-qnn-streaming-zipformer-transducer-zh-en-2023-03-20-chunk-size-32-android-aarch64/encoder.bin,sherpa-onnx-qnn-streaming-zipformer-transducer-zh-en-2023-03-20-chunk-size-32-android-aarch64/decoder.bin,sherpa-onnx-qnn-streaming-zipformer-transducer-zh-en-2023-03-20-chunk-size-32-android-aarch64/joiner.bin"

    invoke-direct {v4, v2, v5, v1}, Lcom/k2fsa/sherpa/onnx/QnnConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "sherpa-onnx-qnn-streaming-zipformer-transducer-zh-en-2023-03-20-chunk-size-32-android-aarch64/libencoder.so"

    const-string v2, "sherpa-onnx-qnn-streaming-zipformer-transducer-zh-en-2023-03-20-chunk-size-32-android-aarch64/libdecoder.so"

    const-string v5, "sherpa-onnx-qnn-streaming-zipformer-transducer-zh-en-2023-03-20-chunk-size-32-android-aarch64/libjoiner.so"

    invoke-direct {v3, v1, v2, v5, v4}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;)V

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-string v25, "sherpa-onnx-qnn-streaming-zipformer-transducer-zh-en-2023-03-20-chunk-size-32-android-aarch64/tokens.txt"

    const/16 v26, 0x0

    const/16 v27, 0x0

    const-string v28, "qnn"

    const-string v29, "zipformer"

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0xcde

    const/16 v33, 0x0

    move-object/from16 v19, v0

    move-object/from16 v20, v3

    invoke-direct/range {v19 .. v33}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_14d
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v8, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-1120ms-int8-2026-04-25/encoder.int8.onnx"

    const-string v3, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-1120ms-int8-2026-04-25/decoder.int8.onnx"

    const-string v4, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-1120ms-int8-2026-04-25/joiner.int8.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v9, 0x0

    const-string v10, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-1120ms-int8-2026-04-25/tokens.txt"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0xfde

    const/16 v18, 0x0

    move-object v4, v0

    move-object v5, v8

    move-object v8, v1

    invoke-direct/range {v4 .. v18}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_176
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v20, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-560ms-int8-2026-04-25/encoder.int8.onnx"

    const-string v3, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-560ms-int8-2026-04-25/decoder.int8.onnx"

    const-string v4, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-560ms-int8-2026-04-25/joiner.int8.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v20

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-string v25, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-560ms-int8-2026-04-25/tokens.txt"

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0xfde

    const/16 v33, 0x0

    move-object/from16 v19, v0

    invoke-direct/range {v19 .. v33}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_1a9
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v8, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-160ms-int8-2026-04-25/encoder.int8.onnx"

    const-string v3, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-160ms-int8-2026-04-25/decoder.int8.onnx"

    const-string v4, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-160ms-int8-2026-04-25/joiner.int8.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const-string v7, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-160ms-int8-2026-04-25/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xfde

    const/16 v16, 0x0

    move-object v1, v0

    move-object v2, v8

    move v8, v9

    move v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move v14, v15

    move-object/from16 v15, v16

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_1d9
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v18, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-80ms-int8-2026-04-25/encoder.int8.onnx"

    const-string v3, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-80ms-int8-2026-04-25/decoder.int8.onnx"

    const-string v4, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-80ms-int8-2026-04-25/joiner.int8.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v18

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-80ms-int8-2026-04-25/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xfde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_20c
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v8, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-bn-vosk-2026-02-09/encoder.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-bn-vosk-2026-02-09/decoder.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-bn-vosk-2026-02-09/joiner.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const-string v7, "sherpa-onnx-streaming-zipformer-bn-vosk-2026-02-09/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v12, "zipformer2"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xdde

    const/16 v16, 0x0

    move-object v1, v0

    move-object v2, v8

    move v8, v9

    move v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move v14, v15

    move-object/from16 v15, v16

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_23d
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v18, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-int8-2026-01-14/encoder.int8.onnx"

    const-string v3, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-int8-2026-01-14/decoder.int8.onnx"

    const-string v4, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-int8-2026-01-14/joiner.int8.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v18

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-nemotron-speech-streaming-en-0.6b-int8-2026-01-14/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xfde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_270
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;

    const-string v1, "sherpa-onnx-streaming-t-one-russian-2025-09-08/model.onnx"

    invoke-direct {v6, v1}, Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;-><init>(Ljava/lang/String;)V

    const-string v7, "sherpa-onnx-streaming-t-one-russian-2025-09-08/tokens.txt"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xfcf

    const/4 v15, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_28d
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v17, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-small-ru-vosk-2025-08-16/encoder.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-small-ru-vosk-2025-08-16/decoder.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-small-ru-vosk-2025-08-16/joiner.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v17

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-string v22, "sherpa-onnx-streaming-zipformer-small-ru-vosk-2025-08-16/tokens.txt"

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-string v26, "zipformer2"

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0xdde

    const/16 v30, 0x0

    move-object/from16 v16, v0

    invoke-direct/range {v16 .. v30}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_2c0
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v8, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-small-ru-vosk-int8-2025-08-16/encoder.int8.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-small-ru-vosk-int8-2025-08-16/decoder.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-small-ru-vosk-int8-2025-08-16/joiner.int8.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const-string v7, "sherpa-onnx-streaming-zipformer-small-ru-vosk-int8-2025-08-16/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v12, "zipformer2"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xdde

    const/16 v16, 0x0

    move-object v1, v0

    move-object v2, v8

    move v8, v9

    move v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move v14, v15

    move-object/from16 v15, v16

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_2f1
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v18, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-de-kroko-2025-08-06/encoder.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-de-kroko-2025-08-06/decoder.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-de-kroko-2025-08-06/joiner.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v18

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-streaming-zipformer-de-kroko-2025-08-06/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-string v27, "zipformer2"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xdde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_324
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v8, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-fr-kroko-2025-08-06/encoder.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-fr-kroko-2025-08-06/decoder.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-fr-kroko-2025-08-06/joiner.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const-string v7, "sherpa-onnx-streaming-zipformer-fr-kroko-2025-08-06/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v12, "zipformer2"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xdde

    const/16 v16, 0x0

    move-object v1, v0

    move-object v2, v8

    move v8, v9

    move v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move v14, v15

    move-object/from16 v15, v16

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_355
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v18, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-es-kroko-2025-08-06/encoder.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-es-kroko-2025-08-06/decoder.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-es-kroko-2025-08-06/joiner.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v18

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-streaming-zipformer-es-kroko-2025-08-06/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-string v27, "zipformer2"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xdde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_388
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v8, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-en-kroko-2025-08-06/encoder.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-en-kroko-2025-08-06/decoder.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-en-kroko-2025-08-06/joiner.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const-string v7, "sherpa-onnx-streaming-zipformer-en-kroko-2025-08-06/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v12, "zipformer2"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xdde

    const/16 v16, 0x0

    move-object v1, v0

    move-object v2, v8

    move v8, v9

    move v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move v14, v15

    move-object/from16 v15, v16

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_3b9
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v18, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-zh-int8-2025-06-30/encoder.int8.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-zh-int8-2025-06-30/decoder.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-zh-int8-2025-06-30/joiner.int8.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v18

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-streaming-zipformer-zh-int8-2025-06-30/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-string v27, "zipformer2"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xdde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_3ec
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;

    const-string v1, "sherpa-onnx-streaming-zipformer-ctc-zh-fp16-2025-06-30/model.fp16.onnx"

    invoke-direct {v4, v1}, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "sherpa-onnx-streaming-zipformer-ctc-zh-fp16-2025-06-30/tokens.txt"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v11, "zipformer2"

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xddb

    const/4 v15, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_40a
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/16 v17, 0x0

    const/16 v18, 0x0

    new-instance v1, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-ctc-zh-2025-06-30/model.onnx"

    invoke-direct {v1, v2}, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;-><init>(Ljava/lang/String;)V

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-string v22, "sherpa-onnx-streaming-zipformer-ctc-zh-2025-06-30/tokens.txt"

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-string v26, "zipformer2"

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0xddb

    const/16 v30, 0x0

    move-object/from16 v16, v0

    move-object/from16 v19, v1

    invoke-direct/range {v16 .. v30}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_435
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;

    const-string v1, "sherpa-onnx-streaming-zipformer-ctc-zh-int8-2025-06-30/model.int8.onnx"

    invoke-direct {v5, v1}, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v8, "sherpa-onnx-streaming-zipformer-ctc-zh-int8-2025-06-30/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xfdb

    const/16 v16, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v16}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_453
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/16 v18, 0x0

    const/16 v19, 0x0

    new-instance v1, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-small-ctc-zh-2025-04-01/model.onnx"

    invoke-direct {v1, v2}, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;-><init>(Ljava/lang/String;)V

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-streaming-zipformer-small-ctc-zh-2025-04-01/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xfdb

    const/16 v31, 0x0

    move-object/from16 v17, v0

    move-object/from16 v20, v1

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_47e
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;

    const-string v1, "sherpa-onnx-streaming-zipformer-small-ctc-zh-int8-2025-04-01/model.int8.onnx"

    invoke-direct {v5, v1}, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v8, "sherpa-onnx-streaming-zipformer-small-ctc-zh-int8-2025-04-01/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xfdb

    const/16 v16, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v16}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_49c
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v18, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-korean-2024-06-16/encoder-epoch-99-avg-1.int8.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-korean-2024-06-16/decoder-epoch-99-avg-1.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-korean-2024-06-16/joiner-epoch-99-avg-1.int8.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v18

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-streaming-zipformer-korean-2024-06-16/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-string v27, "zipformer"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xdde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_4cf
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;

    const-string v1, "sherpa-onnx-nemo-streaming-fast-conformer-ctc-en-1040ms/model.onnx"

    invoke-direct {v5, v1}, Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0

    const-string v7, "sherpa-onnx-nemo-streaming-fast-conformer-ctc-en-1040ms/tokens.txt"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xfd7

    const/4 v15, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_4ec
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    new-instance v1, Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;

    const-string v2, "sherpa-onnx-nemo-streaming-fast-conformer-ctc-en-480ms/model.onnx"

    invoke-direct {v1, v2}, Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;-><init>(Ljava/lang/String;)V

    const/16 v21, 0x0

    const-string v22, "sherpa-onnx-nemo-streaming-fast-conformer-ctc-en-480ms/tokens.txt"

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0xfd7

    const/16 v30, 0x0

    move-object/from16 v16, v0

    move-object/from16 v20, v1

    invoke-direct/range {v16 .. v30}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_517
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;

    const-string v1, "sherpa-onnx-nemo-streaming-fast-conformer-ctc-en-80ms/model.onnx"

    invoke-direct {v6, v1}, Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x0

    const-string v8, "sherpa-onnx-nemo-streaming-fast-conformer-ctc-en-80ms/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xfd7

    const/16 v16, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v16}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_535
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v18, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-en-20M-2023-02-17/encoder-epoch-99-avg-1.int8.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-en-20M-2023-02-17/decoder-epoch-99-avg-1.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-en-20M-2023-02-17/joiner-epoch-99-avg-1.int8.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v18

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-streaming-zipformer-en-20M-2023-02-17/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-string v27, "zipformer"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xdde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_568
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v8, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-zh-14M-2023-02-23/encoder-epoch-99-avg-1.int8.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-zh-14M-2023-02-23/decoder-epoch-99-avg-1.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-zh-14M-2023-02-23/joiner-epoch-99-avg-1.int8.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const-string v7, "sherpa-onnx-streaming-zipformer-zh-14M-2023-02-23/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v12, "zipformer"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xdde

    const/16 v16, 0x0

    move-object v1, v0

    move-object v2, v8

    move v8, v9

    move v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move v14, v15

    move-object/from16 v15, v16

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_599
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v18, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-bilingual-zh-en-2023-02-20/encoder-epoch-99-avg-1.int8.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-bilingual-zh-en-2023-02-20/decoder-epoch-99-avg-1.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-bilingual-zh-en-2023-02-20/joiner-epoch-99-avg-1.int8.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v18

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-streaming-zipformer-bilingual-zh-en-2023-02-20/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-string v27, "zipformer"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xdde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_5cc
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v8, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-fr-2023-04-14/encoder-epoch-29-avg-9-with-averaged-model.int8.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-fr-2023-04-14/decoder-epoch-29-avg-9-with-averaged-model.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-fr-2023-04-14/joiner-epoch-29-avg-9-with-averaged-model.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const-string v7, "sherpa-onnx-streaming-zipformer-fr-2023-04-14/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v12, "zipformer"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xdde

    const/16 v16, 0x0

    move-object v1, v0

    move-object v2, v8

    move v8, v9

    move v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move v14, v15

    move-object/from16 v15, v16

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_5fd
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v18, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-en-2023-06-26/encoder-epoch-99-avg-1-chunk-16-left-128.int8.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-en-2023-06-26/decoder-epoch-99-avg-1-chunk-16-left-128.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-en-2023-06-26/joiner-epoch-99-avg-1-chunk-16-left-128.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v18

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-streaming-zipformer-en-2023-06-26/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-string v27, "zipformer2"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xdde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_630
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/4 v2, 0x0

    new-instance v3, Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;

    const-string v1, "sherpa-onnx-streaming-paraformer-bilingual-zh-en/encoder.int8.onnx"

    const-string v4, "sherpa-onnx-streaming-paraformer-bilingual-zh-en/decoder.int8.onnx"

    invoke-direct {v3, v1, v4}, Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "sherpa-onnx-streaming-paraformer-bilingual-zh-en/tokens.txt"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v11, "paraformer"

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xddd

    const/4 v15, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_650
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v17, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "icefall-asr-zipformer-streaming-wenetspeech-20230615/exp/encoder-epoch-12-avg-4-chunk-16-left-128.onnx"

    const-string v3, "icefall-asr-zipformer-streaming-wenetspeech-20230615/exp/decoder-epoch-12-avg-4-chunk-16-left-128.onnx"

    const-string v4, "icefall-asr-zipformer-streaming-wenetspeech-20230615/exp/joiner-epoch-12-avg-4-chunk-16-left-128.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v17

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-string v22, "icefall-asr-zipformer-streaming-wenetspeech-20230615/data/lang_char/tokens.txt"

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-string v26, "zipformer2"

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0xdde

    const/16 v30, 0x0

    move-object/from16 v16, v0

    invoke-direct/range {v16 .. v30}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_683
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v8, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "icefall-asr-zipformer-streaming-wenetspeech-20230615/exp/encoder-epoch-12-avg-4-chunk-16-left-128.int8.onnx"

    const-string v3, "icefall-asr-zipformer-streaming-wenetspeech-20230615/exp/decoder-epoch-12-avg-4-chunk-16-left-128.onnx"

    const-string v4, "icefall-asr-zipformer-streaming-wenetspeech-20230615/exp/joiner-epoch-12-avg-4-chunk-16-left-128.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const-string v7, "icefall-asr-zipformer-streaming-wenetspeech-20230615/data/lang_char/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v12, "zipformer2"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xdde

    const/16 v16, 0x0

    move-object v1, v0

    move-object v2, v8

    move v8, v9

    move v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move v14, v15

    move-object/from16 v15, v16

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_6b4
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v18, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-lstm-en-2023-02-17/encoder-epoch-99-avg-1.onnx"

    const-string v3, "sherpa-onnx-lstm-en-2023-02-17/decoder-epoch-99-avg-1.onnx"

    const-string v4, "sherpa-onnx-lstm-en-2023-02-17/joiner-epoch-99-avg-1.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v18

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-lstm-en-2023-02-17/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-string v27, "lstm"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xdde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_6e7
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v8, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-lstm-zh-2023-02-20/encoder-epoch-11-avg-1.onnx"

    const-string v3, "sherpa-onnx-lstm-zh-2023-02-20/decoder-epoch-11-avg-1.onnx"

    const-string v4, "sherpa-onnx-lstm-zh-2023-02-20/joiner-epoch-11-avg-1.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const-string v7, "sherpa-onnx-lstm-zh-2023-02-20/tokens.txt"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v12, "lstm"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xdde

    const/16 v16, 0x0

    move-object v1, v0

    move-object v2, v8

    move v8, v9

    move v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move v14, v15

    move-object/from16 v15, v16

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :pswitch_718
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v18, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-streaming-zipformer-bilingual-zh-en-2023-02-20/encoder-epoch-99-avg-1.onnx"

    const-string v3, "sherpa-onnx-streaming-zipformer-bilingual-zh-en-2023-02-20/decoder-epoch-99-avg-1.onnx"

    const-string v4, "sherpa-onnx-streaming-zipformer-bilingual-zh-en-2023-02-20/joiner-epoch-99-avg-1.onnx"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, v18

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "sherpa-onnx-streaming-zipformer-bilingual-zh-en-2023-02-20/tokens.txt"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-string v27, "zipformer"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xdde

    const/16 v31, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :cond_74b
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v2, "sherpa-onnx-rk3588-streaming-zipformer-small-bilingual-zh-en-2023-02-16/encoder.rknn"

    const-string v3, "sherpa-onnx-rk3588-streaming-zipformer-small-bilingual-zh-en-2023-02-16/decoder.rknn"

    const-string v4, "sherpa-onnx-rk3588-streaming-zipformer-small-bilingual-zh-en-2023-02-16/joiner.rknn"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v7, "sherpa-onnx-rk3588-streaming-zipformer-small-bilingual-zh-en-2023-02-16/tokens.txt"

    new-instance v16, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v10, "rknn"

    const-string v11, "zipformer"

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xcde

    const/4 v15, 0x0

    move-object/from16 v1, v16

    move-object v2, v0

    invoke-direct/range {v1 .. v15}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v16

    :cond_774
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    const-string v18, "sherpa-onnx-rk3588-streaming-zipformer-bilingual-zh-en-2023-02-20/encoder.rknn"

    const-string v19, "sherpa-onnx-rk3588-streaming-zipformer-bilingual-zh-en-2023-02-20/decoder.rknn"

    const-string v20, "sherpa-onnx-rk3588-streaming-zipformer-bilingual-zh-en-2023-02-20/joiner.rknn"

    const/16 v21, 0x0

    const/16 v22, 0x8

    const/16 v23, 0x0

    move-object/from16 v17, v0

    invoke-direct/range {v17 .. v23}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/k2fsa/sherpa/onnx/QnnConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v23, "sherpa-onnx-rk3588-streaming-zipformer-bilingual-zh-en-2023-02-20/tokens.txt"

    new-instance v1, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-string v26, "rknn"

    const-string v27, "zipformer"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xcde

    const/16 v31, 0x0

    move-object/from16 v17, v1

    move-object/from16 v18, v0

    invoke-direct/range {v17 .. v31}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1

    nop

    :pswitch_data_7aa
    .packed-switch 0x0
        :pswitch_718
        :pswitch_6e7
        :pswitch_6b4
        :pswitch_683
        :pswitch_650
        :pswitch_630
        :pswitch_5fd
        :pswitch_5cc
        :pswitch_599
        :pswitch_568
        :pswitch_535
        :pswitch_517
        :pswitch_4ec
        :pswitch_4cf
        :pswitch_49c
        :pswitch_47e
        :pswitch_453
        :pswitch_435
        :pswitch_40a
        :pswitch_3ec
        :pswitch_3b9
        :pswitch_388
        :pswitch_355
        :pswitch_324
        :pswitch_2f1
        :pswitch_2c0
        :pswitch_28d
        :pswitch_270
        :pswitch_23d
        :pswitch_20c
        :pswitch_1d9
        :pswitch_1a9
        :pswitch_176
        :pswitch_14d
    .end packed-switch

    :pswitch_data_7f2
    .packed-switch 0x2341
        :pswitch_117
        :pswitch_eb
        :pswitch_b5
        :pswitch_7b
        :pswitch_46
        :pswitch_16
    .end packed-switch
.end method

.method public static final getOnlineLMConfig(I)Lcom/k2fsa/sherpa/onnx/OnlineLMConfig;
    .registers 4

    if-nez p0, :cond_c

    new-instance p0, Lcom/k2fsa/sherpa/onnx/OnlineLMConfig;

    const-string v0, "sherpa-onnx-streaming-zipformer-bilingual-zh-en-2023-02-20/with-state-epoch-99-avg-1.int8.onnx"

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/OnlineLMConfig;-><init>(Ljava/lang/String;F)V

    return-object p0

    :cond_c
    new-instance p0, Lcom/k2fsa/sherpa/onnx/OnlineLMConfig;

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1, v2}, Lcom/k2fsa/sherpa/onnx/OnlineLMConfig;-><init>(Ljava/lang/String;FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object p0
.end method
