.class public final Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final Companion:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer$Companion;


# instance fields
.field private final config:Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;

.field private ptr:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->Companion:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer$Companion;

    const-string v0, "sherpa-onnx-jni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;)V
    .registers 6

    const-string v0, "config"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->config:Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;

    if-eqz p1, :cond_11

    invoke-direct {p0, p1, p2}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->newFromAsset(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;)J

    move-result-wide p1

    goto :goto_15

    :cond_11
    invoke-direct {p0, p2}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->newFromFile(Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;)J

    move-result-wide p1

    :goto_15
    iput-wide p1, p0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->ptr:J

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_1f

    const/4 p1, 0x1

    goto :goto_20

    :cond_1f
    const/4 p1, 0x0

    :goto_20
    if-eqz p1, :cond_23

    return-void

    :cond_23
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid OnlineRecognizerConfig: failed to create native OnlineRecognizer"

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic constructor <init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 5

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_5

    const/4 p1, 0x0

    :cond_5
    invoke-direct {p0, p1, p2}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;-><init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;)V

    return-void
.end method

.method private final native createStream(JLjava/lang/String;)J
.end method

.method public static synthetic createStream$default(Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;Ljava/lang/String;ILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/OnlineStream;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    const-string p1, ""

    :cond_6
    invoke-virtual {p0, p1}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->createStream(Ljava/lang/String;)Lcom/k2fsa/sherpa/onnx/OnlineStream;

    move-result-object p0

    return-object p0
.end method

.method private final native decode(JJ)V
.end method

.method private final native delete(J)V
.end method

.method private final native getResult(JJ)Lcom/k2fsa/sherpa/onnx/OnlineRecognizerResult;
.end method

.method private final native isEndpoint(JJ)Z
.end method

.method private final native isReady(JJ)Z
.end method

.method private final native newFromAsset(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;)J
.end method

.method private final native newFromFile(Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;)J
.end method

.method public static final native prependAdspLibraryPath(Ljava/lang/String;)V
.end method

.method private final native reset(JJ)V
.end method


# virtual methods
.method public final createStream(Ljava/lang/String;)Lcom/k2fsa/sherpa/onnx/OnlineStream;
    .registers 4

    const-string v0, "hotwords"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->ptr:J

    invoke-direct {p0, v0, v1, p1}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->createStream(JLjava/lang/String;)J

    move-result-wide v0

    new-instance p1, Lcom/k2fsa/sherpa/onnx/OnlineStream;

    invoke-direct {p1, v0, v1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;-><init>(J)V

    return-object p1
.end method

.method public final decode(Lcom/k2fsa/sherpa/onnx/OnlineStream;)V
    .registers 6

    const-string v0, "stream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->ptr:J

    invoke-virtual {p1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->getPtr()J

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->decode(JJ)V

    return-void
.end method

.method protected final finalize()V
    .registers 6

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->ptr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->delete(J)V

    iput-wide v2, p0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->ptr:J

    :cond_d
    return-void
.end method

.method public final getConfig()Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;
    .registers 2

    iget-object v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->config:Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;

    return-object v0
.end method

.method public final getResult(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Lcom/k2fsa/sherpa/onnx/OnlineRecognizerResult;
    .registers 6

    const-string v0, "stream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->ptr:J

    invoke-virtual {p1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->getPtr()J

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->getResult(JJ)Lcom/k2fsa/sherpa/onnx/OnlineRecognizerResult;

    move-result-object p1

    return-object p1
.end method

.method public final isEndpoint(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Z
    .registers 6

    const-string v0, "stream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->ptr:J

    invoke-virtual {p1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->getPtr()J

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->isEndpoint(JJ)Z

    move-result p1

    return p1
.end method

.method public final isReady(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Z
    .registers 6

    const-string v0, "stream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->ptr:J

    invoke-virtual {p1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->getPtr()J

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->isReady(JJ)Z

    move-result p1

    return p1
.end method

.method public final release()V
    .registers 1

    invoke-virtual {p0}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->finalize()V

    return-void
.end method

.method public final reset(Lcom/k2fsa/sherpa/onnx/OnlineStream;)V
    .registers 6

    const-string v0, "stream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->ptr:J

    invoke-virtual {p1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->getPtr()J

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->reset(JJ)V

    return-void
.end method
