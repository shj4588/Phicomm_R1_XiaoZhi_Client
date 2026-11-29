.class public final Lcom/k2fsa/sherpa/onnx/AudioTaggingKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final getAudioTaggingConfig(II)Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;
    .registers 12

    const/4 v0, 0x3

    if-eqz p0, :cond_8b

    const/4 v1, 0x1

    if-eq p0, v1, :cond_6f

    const/4 v1, 0x2

    if-eq p0, v1, :cond_58

    if-eq p0, v0, :cond_41

    const/4 v1, 0x4

    if-eq p0, v1, :cond_2a

    const/4 v1, 0x5

    if-eq p0, v1, :cond_13

    const/4 p0, 0x0

    return-object p0

    :cond_13
    new-instance p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;

    new-instance v9, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    const/4 v2, 0x0

    const-string v3, "sherpa-onnx-ced-base-audio-tagging-2024-04-19/model.int8.onnx"

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x11

    const/4 v8, 0x0

    move-object v1, v9

    move v4, p1

    invoke-direct/range {v1 .. v8}, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineZipformerAudioTaggingModelConfig;Ljava/lang/String;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string p1, "sherpa-onnx-ced-base-audio-tagging-2024-04-19/class_labels_indices.csv"

    invoke-direct {p0, v9, p1, v0}, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;-><init>(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;I)V

    return-object p0

    :cond_2a
    new-instance p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;

    new-instance v9, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    const/4 v2, 0x0

    const-string v3, "sherpa-onnx-ced-small-audio-tagging-2024-04-19/model.int8.onnx"

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x11

    const/4 v8, 0x0

    move-object v1, v9

    move v4, p1

    invoke-direct/range {v1 .. v8}, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineZipformerAudioTaggingModelConfig;Ljava/lang/String;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string p1, "sherpa-onnx-ced-small-audio-tagging-2024-04-19/class_labels_indices.csv"

    invoke-direct {p0, v9, p1, v0}, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;-><init>(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;I)V

    return-object p0

    :cond_41
    new-instance p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;

    new-instance v9, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    const/4 v2, 0x0

    const-string v3, "sherpa-onnx-ced-mini-audio-tagging-2024-04-19/model.int8.onnx"

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x11

    const/4 v8, 0x0

    move-object v1, v9

    move v4, p1

    invoke-direct/range {v1 .. v8}, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineZipformerAudioTaggingModelConfig;Ljava/lang/String;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string p1, "sherpa-onnx-ced-mini-audio-tagging-2024-04-19/class_labels_indices.csv"

    invoke-direct {p0, v9, p1, v0}, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;-><init>(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;I)V

    return-object p0

    :cond_58
    new-instance p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;

    new-instance v9, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    const/4 v2, 0x0

    const-string v3, "sherpa-onnx-ced-tiny-audio-tagging-2024-04-19/model.int8.onnx"

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x11

    const/4 v8, 0x0

    move-object v1, v9

    move v4, p1

    invoke-direct/range {v1 .. v8}, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineZipformerAudioTaggingModelConfig;Ljava/lang/String;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string p1, "sherpa-onnx-ced-tiny-audio-tagging-2024-04-19/class_labels_indices.csv"

    invoke-direct {p0, v9, p1, v0}, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;-><init>(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;I)V

    return-object p0

    :cond_6f
    new-instance p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;

    new-instance v9, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    new-instance v2, Lcom/k2fsa/sherpa/onnx/OfflineZipformerAudioTaggingModelConfig;

    const-string v1, "sherpa-onnx-zipformer-audio-tagging-2024-04-09/model.int8.onnx"

    invoke-direct {v2, v1}, Lcom/k2fsa/sherpa/onnx/OfflineZipformerAudioTaggingModelConfig;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x12

    const/4 v8, 0x0

    move-object v1, v9

    move v4, p1

    invoke-direct/range {v1 .. v8}, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineZipformerAudioTaggingModelConfig;Ljava/lang/String;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string p1, "sherpa-onnx-zipformer-audio-tagging-2024-04-09/class_labels_indices.csv"

    invoke-direct {p0, v9, p1, v0}, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;-><init>(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;I)V

    return-object p0

    :cond_8b
    new-instance p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;

    new-instance v9, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    new-instance v2, Lcom/k2fsa/sherpa/onnx/OfflineZipformerAudioTaggingModelConfig;

    const-string v1, "sherpa-onnx-zipformer-small-audio-tagging-2024-04-15/model.int8.onnx"

    invoke-direct {v2, v1}, Lcom/k2fsa/sherpa/onnx/OfflineZipformerAudioTaggingModelConfig;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x12

    const/4 v8, 0x0

    move-object v1, v9

    move v4, p1

    invoke-direct/range {v1 .. v8}, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineZipformerAudioTaggingModelConfig;Ljava/lang/String;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string p1, "sherpa-onnx-zipformer-small-audio-tagging-2024-04-15/class_labels_indices.csv"

    invoke-direct {p0, v9, p1, v0}, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;-><init>(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;I)V

    return-object p0
.end method

.method public static synthetic getAudioTaggingConfig$default(IIILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;
    .registers 4

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_5

    const/4 p1, 0x1

    :cond_5
    invoke-static {p0, p1}, Lcom/k2fsa/sherpa/onnx/AudioTaggingKt;->getAudioTaggingConfig(II)Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;

    move-result-object p0

    return-object p0
.end method
