.class public final Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private bpeVocab:Ljava/lang/String;

.field private cnnBilstm:Ljava/lang/String;

.field private debug:Z

.field private numThreads:I

.field private provider:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x1f

    const/4 v7, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)V
    .registers 7

    const-string v0, "cnnBilstm"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bpeVocab"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "provider"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->cnnBilstm:Ljava/lang/String;

    iput-object p2, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->bpeVocab:Ljava/lang/String;

    iput p3, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->numThreads:I

    iput-boolean p4, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->debug:Z

    iput-object p5, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->provider:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 11

    and-int/lit8 p7, p6, 0x1

    const-string v0, ""

    if-eqz p7, :cond_8

    move-object p7, v0

    goto :goto_9

    :cond_8
    move-object p7, p1

    :goto_9
    and-int/lit8 p1, p6, 0x2

    if-eqz p1, :cond_e

    goto :goto_f

    :cond_e
    move-object v0, p2

    :goto_f
    and-int/lit8 p1, p6, 0x4

    if-eqz p1, :cond_16

    const/4 p3, 0x1

    const/4 v1, 0x1

    goto :goto_17

    :cond_16
    move v1, p3

    :goto_17
    and-int/lit8 p1, p6, 0x8

    if-eqz p1, :cond_1e

    const/4 p4, 0x0

    const/4 v2, 0x0

    goto :goto_1f

    :cond_1e
    move v2, p4

    :goto_1f
    and-int/lit8 p1, p6, 0x10

    if-eqz p1, :cond_25

    const-string p5, "cpu"

    :cond_25
    move-object p6, p5

    move-object p1, p0

    move-object p2, p7

    move-object p3, v0

    move p4, v1

    move p5, v2

    invoke-direct/range {p1 .. p6}, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;ILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;
    .registers 11

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->cnnBilstm:Ljava/lang/String;

    :cond_6
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_c

    iget-object p2, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->bpeVocab:Ljava/lang/String;

    :cond_c
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_13

    iget p3, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->numThreads:I

    :cond_13
    move v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_1a

    iget-boolean p4, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->debug:Z

    :cond_1a
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_21

    iget-object p5, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->provider:Ljava/lang/String;

    :cond_21
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move p5, v0

    move p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->copy(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->cnnBilstm:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->bpeVocab:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->numThreads:I

    return v0
.end method

.method public final component4()Z
    .registers 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->debug:Z

    return v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->provider:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;
    .registers 13

    const-string v0, "cnnBilstm"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bpeVocab"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "provider"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;-><init>(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->cnnBilstm:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->cnnBilstm:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->bpeVocab:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->bpeVocab:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->numThreads:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->numThreads:I

    if-eq v1, v3, :cond_29

    return v2

    :cond_29
    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->debug:Z

    iget-boolean v3, p1, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->debug:Z

    if-eq v1, v3, :cond_30

    return v2

    :cond_30
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->provider:Ljava/lang/String;

    iget-object p1, p1, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->provider:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3b

    return v2

    :cond_3b
    return v0
.end method

.method public final getBpeVocab()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->bpeVocab:Ljava/lang/String;

    return-object v0
.end method

.method public final getCnnBilstm()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->cnnBilstm:Ljava/lang/String;

    return-object v0
.end method

.method public final getDebug()Z
    .registers 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->debug:Z

    return v0
.end method

.method public final getNumThreads()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->numThreads:I

    return v0
.end method

.method public final getProvider()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->provider:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->cnnBilstm:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->bpeVocab:Ljava/lang/String;

    const/16 v2, 0x1f

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->numThreads:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->debug:Z

    if-eqz v1, :cond_1a

    const/4 v1, 0x1

    :cond_1a
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->provider:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final setBpeVocab(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->bpeVocab:Ljava/lang/String;

    return-void
.end method

.method public final setCnnBilstm(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->cnnBilstm:Ljava/lang/String;

    return-void
.end method

.method public final setDebug(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->debug:Z

    return-void
.end method

.method public final setNumThreads(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->numThreads:I

    return-void
.end method

.method public final setProvider(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->provider:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OnlinePunctuationModelConfig(cnnBilstm="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->cnnBilstm:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", bpeVocab="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->bpeVocab:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", numThreads="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->numThreads:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", debug="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->debug:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", provider="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OnlinePunctuationModelConfig;->provider:Ljava/lang/String;

    const/16 v2, 0x29

    .line 0
    invoke-static {v0, v1, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
