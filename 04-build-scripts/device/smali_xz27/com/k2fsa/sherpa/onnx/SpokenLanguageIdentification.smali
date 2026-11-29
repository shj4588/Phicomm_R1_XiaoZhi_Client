.class public final Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final Companion:Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification$Companion;


# instance fields
.field private ptr:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;->Companion:Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification$Companion;

    const-string v0, "sherpa-onnx-jni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;)V
    .registers 6

    const-string v0, "config"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_f

    invoke-direct {p0, p1, p2}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;->newFromAsset(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;)J

    move-result-wide p1

    goto :goto_13

    :cond_f
    invoke-direct {p0, p2}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;->newFromFile(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;)J

    move-result-wide p1

    :goto_13
    iput-wide p1, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;->ptr:J

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_1d

    const/4 p1, 0x1

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x0

    :goto_1e
    if-eqz p1, :cond_21

    return-void

    :cond_21
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid SpokenLanguageIdentificationConfig: failed to create native SpokenLanguageIdentification"

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic constructor <init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 5

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_5

    const/4 p1, 0x0

    :cond_5
    invoke-direct {p0, p1, p2}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;-><init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;)V

    return-void
.end method

.method private final native compute(JJ)Ljava/lang/String;
.end method

.method private final native createStream(J)J
.end method

.method private final native delete(J)V
.end method

.method private final native newFromAsset(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;)J
.end method

.method private final native newFromFile(Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentificationConfig;)J
.end method


# virtual methods
.method public final compute(Lcom/k2fsa/sherpa/onnx/OfflineStream;)Ljava/lang/String;
    .registers 6

    const-string v0, "stream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;->ptr:J

    invoke-virtual {p1}, Lcom/k2fsa/sherpa/onnx/OfflineStream;->getPtr()J

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;->compute(JJ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final createStream()Lcom/k2fsa/sherpa/onnx/OfflineStream;
    .registers 4

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;->ptr:J

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;->createStream(J)J

    move-result-wide v0

    new-instance v2, Lcom/k2fsa/sherpa/onnx/OfflineStream;

    invoke-direct {v2, v0, v1}, Lcom/k2fsa/sherpa/onnx/OfflineStream;-><init>(J)V

    return-object v2
.end method

.method protected final finalize()V
    .registers 6

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;->ptr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;->delete(J)V

    iput-wide v2, p0, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;->ptr:J

    :cond_d
    return-void
.end method

.method public final release()V
    .registers 1

    invoke-virtual {p0}, Lcom/k2fsa/sherpa/onnx/SpokenLanguageIdentification;->finalize()V

    return-void
.end method
