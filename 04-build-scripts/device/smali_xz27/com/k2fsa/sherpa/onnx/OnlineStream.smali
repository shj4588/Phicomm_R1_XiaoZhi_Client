.class public final Lcom/k2fsa/sherpa/onnx/OnlineStream;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final Companion:Lcom/k2fsa/sherpa/onnx/OnlineStream$Companion;


# instance fields
.field private ptr:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineStream$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/k2fsa/sherpa/onnx/OnlineStream$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/k2fsa/sherpa/onnx/OnlineStream;->Companion:Lcom/k2fsa/sherpa/onnx/OnlineStream$Companion;

    const-string v0, "sherpa-onnx-jni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;-><init>(JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(J)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/k2fsa/sherpa/onnx/OnlineStream;->ptr:J

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_d

    const/4 p1, 0x1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    if-eqz p1, :cond_11

    return-void

    :cond_11
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Failed to create native OnlineStream"

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic constructor <init>(JILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 5

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_6

    const-wide/16 p1, 0x0

    :cond_6
    invoke-direct {p0, p1, p2}, Lcom/k2fsa/sherpa/onnx/OnlineStream;-><init>(J)V

    return-void
.end method

.method private final native acceptWaveform(J[FI)V
.end method

.method private final native delete(J)V
.end method

.method private final native getOption(JLjava/lang/String;)Ljava/lang/String;
.end method

.method private final native inputFinished(J)V
.end method

.method private final native setOption(JLjava/lang/String;Ljava/lang/String;)V
.end method


# virtual methods
.method public final acceptWaveform([FI)V
    .registers 5

    const-string v0, "samples"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineStream;->ptr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->acceptWaveform(J[FI)V

    return-void
.end method

.method protected final finalize()V
    .registers 6

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineStream;->ptr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->delete(J)V

    iput-wide v2, p0, Lcom/k2fsa/sherpa/onnx/OnlineStream;->ptr:J

    :cond_d
    return-void
.end method

.method public final getOption(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineStream;->ptr:J

    invoke-direct {p0, v0, v1, p1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->getOption(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getPtr()J
    .registers 3

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineStream;->ptr:J

    return-wide v0
.end method

.method public final inputFinished()V
    .registers 3

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineStream;->ptr:J

    invoke-direct {p0, v0, v1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->inputFinished(J)V

    return-void
.end method

.method public final release()V
    .registers 1

    invoke-virtual {p0}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->finalize()V

    return-void
.end method

.method public final setOption(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/k2fsa/sherpa/onnx/OnlineStream;->ptr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->setOption(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setPtr(J)V
    .registers 3

    iput-wide p1, p0, Lcom/k2fsa/sherpa/onnx/OnlineStream;->ptr:J

    return-void
.end method

.method public final use(Lkotlin/jvm/functions/Function1;)V
    .registers 3

    const-string v0, "block"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_5
    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_c

    invoke-virtual {p0}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->release()V

    return-void

    :catchall_c
    move-exception p1

    invoke-virtual {p0}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->release()V

    throw p1
.end method
