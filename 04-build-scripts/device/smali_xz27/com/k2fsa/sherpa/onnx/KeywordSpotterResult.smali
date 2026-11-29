.class public final Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final keyword:Ljava/lang/String;

.field private final timestamps:[F

.field private final tokens:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;[F)V
    .registers 5

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tokens"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "timestamps"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->keyword:Ljava/lang/String;

    iput-object p2, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->tokens:[Ljava/lang/String;

    iput-object p3, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->timestamps:[F

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;Ljava/lang/String;[Ljava/lang/String;[FILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->keyword:Ljava/lang/String;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->tokens:[Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->timestamps:[F

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->copy(Ljava/lang/String;[Ljava/lang/String;[F)Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->keyword:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()[Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->tokens:[Ljava/lang/String;

    return-object v0
.end method

.method public final component3()[F
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->timestamps:[F

    return-object v0
.end method

.method public final copy(Ljava/lang/String;[Ljava/lang/String;[F)Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;
    .registers 5

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tokens"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "timestamps"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;

    invoke-direct {v0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;-><init>(Ljava/lang/String;[Ljava/lang/String;[F)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->keyword:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->keyword:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->tokens:[Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->tokens:[Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->timestamps:[F

    iget-object p1, p1, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->timestamps:[F

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getKeyword()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->keyword:Ljava/lang/String;

    return-object v0
.end method

.method public final getTimestamps()[F
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->timestamps:[F

    return-object v0
.end method

.method public final getTokens()[Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->tokens:[Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->keyword:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->tokens:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->timestamps:[F

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([F)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 13

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->tokens:[Ljava/lang/String;

    const-string v1, "<this>"

    .line 0
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    .line 0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    array-length v4, v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_15
    const/4 v8, 0x1

    const-string v9, ", "

    if-ge v6, v4, :cond_28

    aget-object v10, v0, v6

    add-int/2addr v7, v8

    if-le v7, v8, :cond_22

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 0
    :cond_22
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    add-int/lit8 v6, v6, 0x1

    goto :goto_15

    .line 0
    :cond_28
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "toString(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 0
    iget-object v4, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->timestamps:[F

    sget-object v6, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult$toString$timestampsStr$1;->INSTANCE:Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult$toString$timestampsStr$1;

    .line 0
    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    array-length v7, v4

    const/4 v10, 0x0

    :goto_45
    if-ge v5, v7, :cond_66

    aget v11, v4, v5

    add-int/2addr v10, v8

    if-le v10, v8, :cond_4f

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :cond_4f
    if-eqz v6, :cond_5c

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-interface {v6, v11}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    goto :goto_60

    :cond_5c
    invoke-static {v11}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v11

    :goto_60
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    add-int/lit8 v5, v5, 0x1

    goto :goto_45

    :cond_66
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Keyword: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->keyword:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\nTokens: ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]\nTimestamps: ["

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x5d

    .line 0
    invoke-static {v2, v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
