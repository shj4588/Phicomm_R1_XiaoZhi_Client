.class public final Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private model:Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;


# direct methods
.method public constructor <init>(Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;)V
    .registers 3

    const-string v0, "model"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;->model:Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;ILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;->model:Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;->copy(Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;)Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;->model:Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    return-object v0
.end method

.method public final copy(Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;)Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;
    .registers 3

    const-string v0, "model"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;

    invoke-direct {v0, p1}, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;->model:Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    iget-object p1, p1, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;->model:Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getModel()Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;->model:Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;->model:Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->hashCode()I

    move-result v0

    return v0
.end method

.method public final setModel(Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;->model:Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OnlinePunctuationConfig(model="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationConfig;->model:Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
