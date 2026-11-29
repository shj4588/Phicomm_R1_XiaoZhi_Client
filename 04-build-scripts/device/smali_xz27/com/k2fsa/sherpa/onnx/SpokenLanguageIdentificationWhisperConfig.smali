.class public final Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private decoder:Ljava/lang/String;

.field private encoder:Ljava/lang/String;

.field private tailPaddings:I


# direct methods
.method public constructor <init>()V
    .registers 7

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;-><init>(Ljava/lang/String;Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    const-string v0, "encoder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "decoder"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->encoder:Ljava/lang/String;

    iput-object p2, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->decoder:Ljava/lang/String;

    iput p3, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->tailPaddings:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 7

    and-int/lit8 p5, p4, 0x1

    const-string v0, ""

    if-eqz p5, :cond_7

    move-object p1, v0

    :cond_7
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    move-object p2, v0

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_11

    const/4 p3, -0x1

    :cond_11
    invoke-direct {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->encoder:Ljava/lang/String;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->decoder:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget p3, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->tailPaddings:I

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->copy(Ljava/lang/String;Ljava/lang/String;I)Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->encoder:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->decoder:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->tailPaddings:I

    return v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;I)Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;
    .registers 5

    const-string v0, "encoder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "decoder"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    invoke-direct {v0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->encoder:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->encoder:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->decoder:Ljava/lang/String;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->decoder:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->tailPaddings:I

    iget p1, p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->tailPaddings:I

    if-eq v1, p1, :cond_29

    return v2

    :cond_29
    return v0
.end method

.method public final getDecoder()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->decoder:Ljava/lang/String;

    return-object v0
.end method

.method public final getEncoder()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->encoder:Ljava/lang/String;

    return-object v0
.end method

.method public final getTailPaddings()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->tailPaddings:I

    return v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->encoder:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->decoder:Ljava/lang/String;

    const/16 v2, 0x1f

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;II)I

    move-result v0

    .line 0
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->tailPaddings:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final setDecoder(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->decoder:Ljava/lang/String;

    return-void
.end method

.method public final setEncoder(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->encoder:Ljava/lang/String;

    return-void
.end method

.method public final setTailPaddings(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->tailPaddings:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SpokenLanguageIdentificationWhisperConfig(encoder="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->encoder:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", decoder="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->decoder:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tailPaddings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->tailPaddings:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
