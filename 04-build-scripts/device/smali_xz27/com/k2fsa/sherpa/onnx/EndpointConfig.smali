.class public final Lcom/k2fsa/sherpa/onnx/EndpointConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private rule1:Lcom/k2fsa/sherpa/onnx/EndpointRule;

.field private rule2:Lcom/k2fsa/sherpa/onnx/EndpointRule;

.field private rule3:Lcom/k2fsa/sherpa/onnx/EndpointRule;


# direct methods
.method public constructor <init>()V
    .registers 7

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/k2fsa/sherpa/onnx/EndpointConfig;-><init>(Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;)V
    .registers 5

    const-string v0, "rule1"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rule2"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rule3"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule1:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    iput-object p2, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule2:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    iput-object p3, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule3:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 9

    and-int/lit8 p5, p4, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p5, :cond_e

    new-instance p1, Lcom/k2fsa/sherpa/onnx/EndpointRule;

    const p5, 0x4019999a    # 2.4f

    invoke-direct {p1, v0, p5, v1}, Lcom/k2fsa/sherpa/onnx/EndpointRule;-><init>(ZFF)V

    :cond_e
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1b

    new-instance p2, Lcom/k2fsa/sherpa/onnx/EndpointRule;

    const p5, 0x3fb33333    # 1.4f

    const/4 v2, 0x1

    invoke-direct {p2, v2, p5, v1}, Lcom/k2fsa/sherpa/onnx/EndpointRule;-><init>(ZFF)V

    :cond_1b
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_26

    new-instance p3, Lcom/k2fsa/sherpa/onnx/EndpointRule;

    const/high16 p4, 0x41a00000    # 20.0f

    invoke-direct {p3, v0, v1, p4}, Lcom/k2fsa/sherpa/onnx/EndpointRule;-><init>(ZFF)V

    :cond_26
    invoke-direct {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/EndpointConfig;-><init>(Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/EndpointConfig;Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;ILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/EndpointConfig;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule1:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule2:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule3:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->copy(Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;)Lcom/k2fsa/sherpa/onnx/EndpointConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/k2fsa/sherpa/onnx/EndpointRule;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule1:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    return-object v0
.end method

.method public final component2()Lcom/k2fsa/sherpa/onnx/EndpointRule;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule2:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    return-object v0
.end method

.method public final component3()Lcom/k2fsa/sherpa/onnx/EndpointRule;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule3:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    return-object v0
.end method

.method public final copy(Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;)Lcom/k2fsa/sherpa/onnx/EndpointConfig;
    .registers 5

    const-string v0, "rule1"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rule2"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rule3"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;

    invoke-direct {v0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/EndpointConfig;-><init>(Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;Lcom/k2fsa/sherpa/onnx/EndpointRule;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/EndpointConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/EndpointConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule1:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule1:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule2:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule2:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule3:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    iget-object p1, p1, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule3:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getRule1()Lcom/k2fsa/sherpa/onnx/EndpointRule;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule1:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    return-object v0
.end method

.method public final getRule2()Lcom/k2fsa/sherpa/onnx/EndpointRule;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule2:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    return-object v0
.end method

.method public final getRule3()Lcom/k2fsa/sherpa/onnx/EndpointRule;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule3:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule1:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/EndpointRule;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule2:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/EndpointRule;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule3:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/EndpointRule;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    return v0
.end method

.method public final setRule1(Lcom/k2fsa/sherpa/onnx/EndpointRule;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule1:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    return-void
.end method

.method public final setRule2(Lcom/k2fsa/sherpa/onnx/EndpointRule;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule2:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    return-void
.end method

.method public final setRule3(Lcom/k2fsa/sherpa/onnx/EndpointRule;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule3:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EndpointConfig(rule1="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule1:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", rule2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule2:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", rule3="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointConfig;->rule3:Lcom/k2fsa/sherpa/onnx/EndpointRule;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
