.class public final Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private graph:Ljava/lang/String;

.field private maxActive:I


# direct methods
.method public constructor <init>()V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1, v2}, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;-><init>(Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const-string v0, "graph"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->graph:Ljava/lang/String;

    iput p2, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->maxActive:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    const-string p1, ""

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    const/16 p2, 0xbb8

    :cond_c
    invoke-direct {p0, p1, p2}, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;Ljava/lang/String;IILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->graph:Ljava/lang/String;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget p2, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->maxActive:I

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->copy(Ljava/lang/String;I)Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->graph:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->maxActive:I

    return v0
.end method

.method public final copy(Ljava/lang/String;I)Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;
    .registers 4

    const-string v0, "graph"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;

    invoke-direct {v0, p1, p2}, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->graph:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->graph:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->maxActive:I

    iget p1, p1, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->maxActive:I

    if-eq v1, p1, :cond_1e

    return v2

    :cond_1e
    return v0
.end method

.method public final getGraph()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->graph:Ljava/lang/String;

    return-object v0
.end method

.method public final getMaxActive()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->maxActive:I

    return v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->graph:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->maxActive:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final setGraph(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->graph:Ljava/lang/String;

    return-void
.end method

.method public final setMaxActive(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->maxActive:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OnlineCtcFstDecoderConfig(graph="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->graph:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", maxActive="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;->maxActive:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
