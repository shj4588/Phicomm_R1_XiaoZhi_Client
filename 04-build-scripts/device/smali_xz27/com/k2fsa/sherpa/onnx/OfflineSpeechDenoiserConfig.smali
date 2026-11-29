.class public final Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private model:Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;)V
    .registers 3

    const-string v0, "model"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;->model:Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 12

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_12

    new-instance p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x1f

    const/4 v7, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v7}, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserGtcrnModelConfig;Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserDpdfNetModelConfig;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :cond_12
    invoke-direct {p0, p1}, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;ILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;->model:Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;->copy(Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;)Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;->model:Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;

    return-object v0
.end method

.method public final copy(Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;)Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;
    .registers 3

    const-string v0, "model"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;

    invoke-direct {v0, p1}, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;->model:Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;

    iget-object p1, p1, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;->model:Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getModel()Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;->model:Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;->model:Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;->hashCode()I

    move-result v0

    return v0
.end method

.method public final setModel(Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;->model:Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OfflineSpeechDenoiserConfig(model="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserConfig;->model:Lcom/k2fsa/sherpa/onnx/OfflineSpeechDenoiserModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
