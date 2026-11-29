.class public final Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private labels:Ljava/lang/String;

.field private model:Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

.field private topK:I


# direct methods
.method public constructor <init>()V
    .registers 7

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;-><init>(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;I)V
    .registers 5

    const-string v0, "model"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "labels"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->model:Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    iput-object p2, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->labels:Ljava/lang/String;

    iput p3, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->topK:I

    return-void
.end method

.method public synthetic constructor <init>(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 14

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_12

    new-instance p1, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x1f

    const/4 v7, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v7}, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OfflineZipformerAudioTaggingModelConfig;Ljava/lang/String;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :cond_12
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_18

    const-string p2, ""

    :cond_18
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1d

    const/4 p3, 0x5

    :cond_1d
    invoke-direct {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;-><init>(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;IILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->model:Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->labels:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget p3, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->topK:I

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->copy(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;I)Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->model:Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->labels:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->topK:I

    return v0
.end method

.method public final copy(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;I)Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;
    .registers 5

    const-string v0, "model"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "labels"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;

    invoke-direct {v0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;-><init>(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;Ljava/lang/String;I)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->model:Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->model:Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->labels:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->labels:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->topK:I

    iget p1, p1, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->topK:I

    if-eq v1, p1, :cond_29

    return v2

    :cond_29
    return v0
.end method

.method public final getLabels()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->labels:Ljava/lang/String;

    return-object v0
.end method

.method public final getModel()Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->model:Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    return-object v0
.end method

.method public final getTopK()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->topK:I

    return v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->model:Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->labels:Ljava/lang/String;

    const/16 v2, 0x1f

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->topK:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final setLabels(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->labels:Ljava/lang/String;

    return-void
.end method

.method public final setModel(Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->model:Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    return-void
.end method

.method public final setTopK(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->topK:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioTaggingConfig(model="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->model:Lcom/k2fsa/sherpa/onnx/AudioTaggingModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", labels="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->labels:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", topK="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/AudioTaggingConfig;->topK:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
