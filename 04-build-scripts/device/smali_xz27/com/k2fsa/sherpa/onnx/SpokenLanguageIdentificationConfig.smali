.class public final Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private debug:Z

.field private numThreads:I

.field private provider:Ljava/lang/String;

.field private whisper:Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;


# direct methods
.method public constructor <init>()V
    .registers 8

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xf

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;-><init>(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;IZLjava/lang/String;)V
    .registers 6

    const-string v0, "whisper"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "provider"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->whisper:Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    iput p2, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->numThreads:I

    iput-boolean p3, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->debug:Z

    iput-object p4, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->provider:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;IZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 13

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_f

    new-instance p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;-><init>(Ljava/lang/String;Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :cond_f
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_14

    const/4 p2, 0x1

    :cond_14
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_19

    const/4 p3, 0x0

    :cond_19
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1f

    const-string p4, "cpu"

    :cond_1f
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;-><init>(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;IZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;IZLjava/lang/String;ILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->whisper:Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget p2, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->numThreads:I

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-boolean p3, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->debug:Z

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->provider:Ljava/lang/String;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->copy(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;IZLjava/lang/String;)Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->whisper:Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    return-object v0
.end method

.method public final component2()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->numThreads:I

    return v0
.end method

.method public final component3()Z
    .registers 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->debug:Z

    return v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->provider:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;IZLjava/lang/String;)Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;
    .registers 6

    const-string v0, "whisper"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "provider"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;-><init>(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;IZLjava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->whisper:Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    iget-object v3, p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->whisper:Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->numThreads:I

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->numThreads:I

    if-eq v1, v3, :cond_1e

    return v2

    :cond_1e
    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->debug:Z

    iget-boolean v3, p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->debug:Z

    if-eq v1, v3, :cond_25

    return v2

    :cond_25
    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->provider:Ljava/lang/String;

    iget-object p1, p1, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->provider:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_30

    return v2

    :cond_30
    return v0
.end method

.method public final getDebug()Z
    .registers 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->debug:Z

    return v0
.end method

.method public final getNumThreads()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->numThreads:I

    return v0
.end method

.method public final getProvider()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->provider:Ljava/lang/String;

    return-object v0
.end method

.method public final getWhisper()Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->whisper:Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->whisper:Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->numThreads:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->debug:Z

    if-eqz v1, :cond_12

    const/4 v1, 0x1

    :cond_12
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->provider:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final setDebug(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->debug:Z

    return-void
.end method

.method public final setNumThreads(I)V
    .registers 2

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->numThreads:I

    return-void
.end method

.method public final setProvider(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->provider:Ljava/lang/String;

    return-void
.end method

.method public final setWhisper(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->whisper:Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SpokenLanguageIdentificationConfig(whisper="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->whisper:Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationWhisperConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", numThreads="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->numThreads:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", debug="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->debug:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", provider="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;->provider:Ljava/lang/String;

    const/16 v2, 0x29

    .line 0
    invoke-static {v0, v1, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
