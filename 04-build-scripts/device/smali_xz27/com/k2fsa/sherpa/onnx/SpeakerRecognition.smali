.class public final Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;

.field private static _extractor:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;

.field private static _manager:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;

    invoke-direct {v0}, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;-><init>()V

    sput-object v0, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;->INSTANCE:Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic initExtractor$default(Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;Landroid/content/res/AssetManager;ILjava/lang/Object;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    :cond_5
    invoke-virtual {p0, p1}, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;->initExtractor(Landroid/content/res/AssetManager;)V

    return-void
.end method


# virtual methods
.method public final getExtractor()Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;
    .registers 2

    sget-object v0, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;->_extractor:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method public final getManager()Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;
    .registers 2

    sget-object v0, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;->_manager:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method public final get_extractor()Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;
    .registers 2

    sget-object v0, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;->_extractor:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;

    return-object v0
.end method

.method public final get_manager()Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;
    .registers 2

    sget-object v0, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;->_manager:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;

    return-object v0
.end method

.method public final initExtractor(Landroid/content/res/AssetManager;)V
    .registers 8

    monitor-enter p0

    :try_start_1
    sget-object v0, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;->_extractor:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_34

    if-eqz v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    :try_start_7
    const-string v0, "sherpa-onnx"

    const-string v1, "Initializing speaker embedding extractor"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;

    new-instance v1, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;

    # getter for: Lcom/k2fsa/sherpa/onnx/SpeakerKt;->modelName:Ljava/lang/String;
    invoke-static {}, Lcom/k2fsa/sherpa/onnx/SpeakerKt;->access$getModelName$p()Ljava/lang/String;

    move-result-object v2

    const-string v3, "cpu"

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-direct {v1, v2, v4, v5, v3}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;-><init>(Ljava/lang/String;IZLjava/lang/String;)V

    invoke-direct {v0, p1, v1}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;-><init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractorConfig;)V

    sput-object v0, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;->_extractor:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;

    new-instance p1, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;

    sget-object v0, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;->_extractor:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;->dim()I

    move-result v0

    invoke-direct {p1, v0}, Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;-><init>(I)V

    sput-object p1, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;->_manager:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;
    :try_end_32
    .catchall {:try_start_7 .. :try_end_32} :catchall_34

    monitor-exit p0

    return-void

    :catchall_34
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final set_extractor(Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;)V
    .registers 2

    sput-object p1, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;->_extractor:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingExtractor;

    return-void
.end method

.method public final set_manager(Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;)V
    .registers 2

    sput-object p1, Lcom/k2fsa/sherpa/onnx/SpeakerRecognition;->_manager:Lcom/k2fsa/sherpa/onnx/SpeakerEmbeddingManager;

    return-void
.end method
