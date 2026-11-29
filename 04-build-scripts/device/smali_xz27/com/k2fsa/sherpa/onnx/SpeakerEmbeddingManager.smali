.class public final Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final Companion:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager$Companion;


# instance fields
.field private final dim:I

.field private ptr:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->Companion:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager$Companion;

    const-string v0, "sherpa-onnx-jni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->dim:I

    invoke-direct {p0, p1}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->create(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->ptr:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_13

    const/4 p1, 0x1

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    if-eqz p1, :cond_17

    return-void

    :cond_17
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed to create native SpeakerEmbeddingManager"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final native add(JLjava/lang/String;[F)Z
.end method

.method private final native addList(JLjava/lang/String;[[F)Z
.end method

.method private final native allSpeakerNames(J)[Ljava/lang/String;
.end method

.method private final native contains(JLjava/lang/String;)Z
.end method

.method private final native create(I)J
.end method

.method private final native delete(J)V
.end method

.method private final native numSpeakers(J)I
.end method

.method private final native remove(JLjava/lang/String;)Z
.end method

.method private final native search(J[FF)Ljava/lang/String;
.end method

.method private final native verify(JLjava/lang/String;[FF)Z
.end method


# virtual methods
.method public final add(Ljava/lang/String;[F)Z
    .registers 5

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "embedding"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->ptr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->add(JLjava/lang/String;[F)Z

    move-result p1

    return p1
.end method

.method public final add(Ljava/lang/String;[[F)Z
    .registers 5

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "embedding"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->ptr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->addList(JLjava/lang/String;[[F)Z

    move-result p1

    return p1
.end method

.method public final allSpeakerNames()[Ljava/lang/String;
    .registers 3

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->ptr:J

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->allSpeakerNames(J)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final contains(Ljava/lang/String;)Z
    .registers 4

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->ptr:J

    invoke-direct {p0, v0, v1, p1}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->contains(JLjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method protected final finalize()V
    .registers 6

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->ptr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->delete(J)V

    iput-wide v2, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->ptr:J

    :cond_d
    return-void
.end method

.method public final getDim()I
    .registers 2

    iget v0, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->dim:I

    return v0
.end method

.method public final numSpeakers()I
    .registers 3

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->ptr:J

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->numSpeakers(J)I

    move-result v0

    return v0
.end method

.method public final release()V
    .registers 1

    invoke-virtual {p0}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->finalize()V

    return-void
.end method

.method public final remove(Ljava/lang/String;)Z
    .registers 4

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->ptr:J

    invoke-direct {p0, v0, v1, p1}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->remove(JLjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public final search([FF)Ljava/lang/String;
    .registers 5

    const-string v0, "embedding"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->ptr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->search(J[FF)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final verify(Ljava/lang/String;[FF)Z
    .registers 11

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "embedding"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->ptr:J

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;->verify(JLjava/lang/String;[FF)Z

    move-result p1

    return p1
.end method
