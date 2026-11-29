.class public final Lcom/k2fsa/sherpa/onnx/Vad;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final Companion:Lcom/k2fsa/sherpa/onnx/Vad$Companion;


# instance fields
.field private config:Lcom/k2fsa/sherpa/onnx/VadModelConfig;

.field private ptr:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/k2fsa/sherpa/onnx/Vad$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/k2fsa/sherpa/onnx/Vad$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/k2fsa/sherpa/onnx/Vad;->Companion:Lcom/k2fsa/sherpa/onnx/Vad$Companion;

    const-string v0, "sherpa-onnx-jni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/VadModelConfig;)V
    .registers 6

    const-string v0, "config"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/k2fsa/sherpa/onnx/Vad;->config:Lcom/k2fsa/sherpa/onnx/VadModelConfig;

    if-eqz p1, :cond_11

    invoke-direct {p0, p1, p2}, Lcom/k2fsa/sherpa/onnx/Vad;->newFromAsset(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/VadModelConfig;)J

    move-result-wide p1

    goto :goto_15

    :cond_11
    invoke-direct {p0, p2}, Lcom/k2fsa/sherpa/onnx/Vad;->newFromFile(Lcom/k2fsa/sherpa/onnx/VadModelConfig;)J

    move-result-wide p1

    :goto_15
    iput-wide p1, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    iget-wide p1, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_21

    const/4 p1, 0x1

    goto :goto_22

    :cond_21
    const/4 p1, 0x0

    :goto_22
    if-eqz p1, :cond_25

    return-void

    :cond_25
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid VadConfig: failed to create native Vad"

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic constructor <init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/VadModelConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 5

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_5

    const/4 p1, 0x0

    :cond_5
    invoke-direct {p0, p1, p2}, Lcom/k2fsa/sherpa/onnx/Vad;-><init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/VadModelConfig;)V

    return-void
.end method

.method private final native acceptWaveform(J[F)V
.end method

.method private final native clear(J)V
.end method

.method private final native compute(J[F)F
.end method

.method private final native delete(J)V
.end method

.method private final native empty(J)Z
.end method

.method private final native flush(J)V
.end method

.method private final native front(J)Lcom/k2fsa/sherpa/onnx/SpeechSegment;
.end method

.method private final native isSpeechDetected(J)Z
.end method

.method private final native newFromAsset(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/VadModelConfig;)J
.end method

.method private final native newFromFile(Lcom/k2fsa/sherpa/onnx/VadModelConfig;)J
.end method

.method private final native pop(J)V
.end method

.method private final native reset(J)V
.end method


# virtual methods
.method public final acceptWaveform([F)V
    .registers 4

    const-string v0, "samples"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    invoke-direct {p0, v0, v1, p1}, Lcom/k2fsa/sherpa/onnx/Vad;->acceptWaveform(J[F)V

    return-void
.end method

.method public final clear()V
    .registers 3

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/Vad;->clear(J)V

    return-void
.end method

.method public final compute([F)F
    .registers 4

    const-string v0, "samples"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    invoke-direct {p0, v0, v1, p1}, Lcom/k2fsa/sherpa/onnx/Vad;->compute(J[F)F

    move-result p1

    return p1
.end method

.method public final empty()Z
    .registers 3

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/Vad;->empty(J)Z

    move-result v0

    return v0
.end method

.method protected final finalize()V
    .registers 6

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/Vad;->delete(J)V

    iput-wide v2, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    :cond_d
    return-void
.end method

.method public final flush()V
    .registers 3

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/Vad;->flush(J)V

    return-void
.end method

.method public final front()Lcom/k2fsa/sherpa/onnx/SpeechSegment;
    .registers 3

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/Vad;->front(J)Lcom/k2fsa/sherpa/onnx/SpeechSegment;

    move-result-object v0

    return-object v0
.end method

.method public final getConfig()Lcom/k2fsa/sherpa/onnx/VadModelConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/Vad;->config:Lcom/k2fsa/sherpa/onnx/VadModelConfig;

    return-object v0
.end method

.method public final isSpeechDetected()Z
    .registers 3

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/Vad;->isSpeechDetected(J)Z

    move-result v0

    return v0
.end method

.method public final pop()V
    .registers 3

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/Vad;->pop(J)V

    return-void
.end method

.method public final release()V
    .registers 1

    invoke-virtual {p0}, Lcom/k2fsa/sherpa/onnx/Vad;->finalize()V

    return-void
.end method

.method public final reset()V
    .registers 3

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/Vad;->ptr:J

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/Vad;->reset(J)V

    return-void
.end method

.method public final setConfig(Lcom/k2fsa/sherpa/onnx/VadModelConfig;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/k2fsa/sherpa/onnx/Vad;->config:Lcom/k2fsa/sherpa/onnx/VadModelConfig;

    return-void
.end method
