.class public final Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final getSpokenLanguageIdentificationConfig(II)Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;
    .registers 16

    if-eqz p0, :cond_22

    const/4 p1, 0x1

    if-eq p0, p1, :cond_7

    const/4 p0, 0x0

    return-object p0

    :cond_7
    new-instance p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;

    new-instance p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    const-string v1, "sherpa-onnx-whisper-base/base-encoder.int8.onnx"

    const-string v2, "sherpa-onnx-whisper-base/base-decoder.int8.onnx"

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;-><init>(Ljava/lang/String;Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;-><init>(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object p0

    :cond_22
    new-instance p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;

    new-instance v8, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    const-string v1, "sherpa-onnx-whisper-tiny/tiny-encoder.int8.onnx"

    const-string v2, "sherpa-onnx-whisper-tiny/tiny-decoder.int8.onnx"

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v5}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;-><init>(Ljava/lang/String;Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/16 v12, 0x8

    const/4 v13, 0x0

    move-object v7, p0

    move v9, p1

    invoke-direct/range {v7 .. v13}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;-><init>(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object p0
.end method

.method public static synthetic getSpokenLanguageIdentificationConfig$default(IIILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;
    .registers 4

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_5

    const/4 p1, 0x1

    :cond_5
    invoke-static {p0, p1}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationKt;->getSpokenLanguageIdentificationConfig(II)Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;

    move-result-object p0

    return-object p0
.end method
