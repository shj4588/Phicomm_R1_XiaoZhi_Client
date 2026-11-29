.class public final Lcn/workbuddy/r1client/KwsEngine;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final ASSET_DIR:Ljava/lang/String; = "kws"

.field private static final DECODER:Ljava/lang/String; = "kws/decoder-epoch-12-avg-2-chunk-16-left-64.int8.onnx"

.field private static final DUMP_MAX_BYTES:J = 0x1400000L

.field private static final ENCODER:Ljava/lang/String; = "kws/encoder-epoch-12-avg-2-chunk-16-left-64.int8.onnx"

.field private static final JOINER:Ljava/lang/String; = "kws/joiner-epoch-12-avg-2-chunk-16-left-64.int8.onnx"

.field private static final KEYWORDS:Ljava/lang/String; = "kws/keywords.txt"

.field private static final KNEE:F = 0.8f

.field private static final PRE_MAX:I = 0x14

.field private static final TAG:Ljava/lang/String; = "R1CLIENT"

.field private static final TOKENS:Ljava/lang/String; = "kws/tokens.txt"

.field public static volatile dumpEnabled:Z = false

.field public static volatile gain:F = 1.0f

.field public static volatile gateCloseDb:F = 1.0f

.field public static volatile gateEnabled:Z = true

.field public static volatile gateHoldFrames:I = 0x28

.field public static volatile gateMarginDb:F = 3.0f

.field public static volatile gateOpenDb:F = 3.0f

.field public static volatile gatePreFrames:I = 0xc

.field public static volatile gateSustainFrames:I = 0x32

.field public static volatile gateWarmupFrames:I = 0x1e

.field public static volatile maxActivePaths:I = 0x8

.field public static volatile numThreads:I = 0x1

.field public static volatile numTrailingBlanks:I = 0x2

.field public static volatile pauseInSession:Z = false

.field public static volatile pauseInTts:Z = false

.field public static volatile pauseMaxMs:J = 0x7530L

.field public static volatile score:F = 6.0f

.field public static volatile sessionActive:Z = false

.field public static volatile sessionSkipped:J = 0x0L

.field public static volatile threshold:F = 0.05f

.field public static volatile ttsPlaying:Z = false


# instance fields
.field private final cb:Lcn/workbuddy/r1client/KwsEngine$OnKeyword;

.field private final ctx:Landroid/content/Context;

.field private dumpBytes:J

.field private dumpOut:Ljava/io/FileOutputStream;

.field private final fbuf:[F

.field private gateOpen:Z

.field private gateOpenRun:I

.field public volatile gateOpens:J

.field public volatile gateSkipped:J

.field private gateWinFed:J

.field private gateWinFrames:J

.field private gateWinMs:J

.field private gateWinOpens:J

.field private gateWinSkip:J

.field private lastPaused:Z

.field private noiseFloor:F

.field private pauseSinceMs:J

.field private final pbuf:[F

.field private final preRoll:[[B

.field private preRollHead:I

.field private preRollLen:I

.field private quietRun:I

.field private spotter:Lcom/k2fsa/sherpa/onnx/KeywordSpotter;

.field private stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

.field private warmupLeft:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcn/workbuddy/r1client/KwsEngine$OnKeyword;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3c0

    new-array v1, v0, [F

    iput-object v1, p0, Lcn/workbuddy/r1client/KwsEngine;->fbuf:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lcn/workbuddy/r1client/KwsEngine;->pbuf:[F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/workbuddy/r1client/KwsEngine;->lastPaused:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcn/workbuddy/r1client/KwsEngine;->pauseSinceMs:J

    const/16 v0, 0x14

    new-array v0, v0, [[B

    iput-object v0, p0, Lcn/workbuddy/r1client/KwsEngine;->preRoll:[[B

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    const/4 v0, -0x1

    iput v0, p0, Lcn/workbuddy/r1client/KwsEngine;->warmupLeft:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/workbuddy/r1client/KwsEngine;->gateOpen:Z

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcn/workbuddy/r1client/KwsEngine;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcn/workbuddy/r1client/KwsEngine;->cb:Lcn/workbuddy/r1client/KwsEngine$OnKeyword;

    return-void
.end method

.method private acceptAndDecode([FI)V
    .registers 5

    const-string v0, "R1CLIENT"

    if-gtz p2, :cond_5

    return-void

    :cond_5
    :try_start_5
    iget-object p2, p0, Lcn/workbuddy/r1client/KwsEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    const/16 v1, 0x3e80

    invoke-virtual {p2, p1, v1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->acceptWaveform([FI)V

    :cond_c
    :goto_c
    iget-object p1, p0, Lcn/workbuddy/r1client/KwsEngine;->spotter:Lcom/k2fsa/sherpa/onnx/KeywordSpotter;

    iget-object p2, p0, Lcn/workbuddy/r1client/KwsEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    invoke-virtual {p1, p2}, Lcom/k2fsa/sherpa/onnx/KeywordSpotter;->isReady(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Z

    move-result p1

    if-eqz p1, :cond_5a

    iget-object p1, p0, Lcn/workbuddy/r1client/KwsEngine;->spotter:Lcom/k2fsa/sherpa/onnx/KeywordSpotter;

    iget-object p2, p0, Lcn/workbuddy/r1client/KwsEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    invoke-virtual {p1, p2}, Lcom/k2fsa/sherpa/onnx/KeywordSpotter;->decode(Lcom/k2fsa/sherpa/onnx/OnlineStream;)V

    iget-object p1, p0, Lcn/workbuddy/r1client/KwsEngine;->spotter:Lcom/k2fsa/sherpa/onnx/KeywordSpotter;

    iget-object p2, p0, Lcn/workbuddy/r1client/KwsEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    invoke-virtual {p1, p2}, Lcom/k2fsa/sherpa/onnx/KeywordSpotter;->getResult(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;

    move-result-object p1

    invoke-virtual {p1}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult;->getKeyword()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_c

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "*** KWS HIT: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p2, p0, Lcn/workbuddy/r1client/KwsEngine;->cb:Lcn/workbuddy/r1client/KwsEngine$OnKeyword;

    if-eqz p2, :cond_4c

    invoke-interface {p2, p1}, Lcn/workbuddy/r1client/KwsEngine$OnKeyword;->onKeyword(Ljava/lang/String;)V

    :cond_4c
    iget-object p1, p0, Lcn/workbuddy/r1client/KwsEngine;->spotter:Lcom/k2fsa/sherpa/onnx/KeywordSpotter;

    iget-object p2, p0, Lcn/workbuddy/r1client/KwsEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    invoke-virtual {p1, p2}, Lcom/k2fsa/sherpa/onnx/KeywordSpotter;->reset(Lcom/k2fsa/sherpa/onnx/OnlineStream;)V
    :try_end_53
    .catchall {:try_start_5 .. :try_end_53} :catchall_54

    goto :goto_c

    :catchall_54
    move-exception p1

    const-string p2, "kws feed/decode threw"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_5a
    return-void
.end method

.method private closeDump()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpOut:Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    iput-object v1, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpOut:Ljava/io/FileOutputStream;

    if-eqz v0, :cond_d

    :try_start_7
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_a

    :catchall_a
    :try_start_a
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_d

    :catchall_d
    :cond_d
    return-void
.end method

.method private dumpFrame([BI)V
    .registers 11

    const-string v0, "kwsdump closed at limit bytes="

    iget-object v1, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpOut:Ljava/io/FileOutputStream;

    if-nez v1, :cond_7

    return-void

    :cond_7
    const/4 v2, 0x0

    :try_start_8
    iget-wide v3, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpBytes:J

    const-wide/32 v5, 0x1400000

    cmp-long v7, v3, v5

    if-gez v7, :cond_1c

    const/4 v0, 0x0

    invoke-virtual {v1, p1, v0, p2}, Ljava/io/FileOutputStream;->write([BII)V

    iget-wide v0, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpBytes:J

    int-to-long p1, p2

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpBytes:J

    goto :goto_4b

    :cond_1c
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    iput-object v2, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpOut:Ljava/io/FileOutputStream;

    const-string p1, "R1CLIENT"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpBytes:J

    invoke-virtual {p2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpBytes:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_48
    .catchall {:try_start_8 .. :try_end_48} :catchall_49

    goto :goto_4b

    :catchall_49
    iput-object v2, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpOut:Ljava/io/FileOutputStream;

    :goto_4b
    return-void
.end method

.method private gateWinTick()V
    .registers 11

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinMs:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_f

    iput-wide v0, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinMs:J

    return-void

    :cond_f
    sub-long v2, v0, v2

    const-wide/16 v6, 0x1388

    cmp-long v8, v2, v6

    if-gez v8, :cond_18

    return-void

    :cond_18
    iput-wide v0, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinMs:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "kwsGate(5s): frames="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinFrames:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " fed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinFed:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " skipped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinSkip:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " opens="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinOpens:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinFrames:J

    cmp-long v3, v1, v4

    if-lez v3, :cond_5d

    iget-wide v6, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinFed:J

    long-to-double v6, v6

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    mul-double v6, v6, v8

    long-to-double v1, v1

    div-double/2addr v6, v1

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    goto :goto_5e

    :cond_5d
    move-wide v1, v4

    :goto_5e
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "% fed) open="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcn/workbuddy/r1client/KwsEngine;->gateOpen:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " floor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "R1CLIENT"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-wide v4, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinFrames:J

    iput-wide v4, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinFed:J

    iput-wide v4, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinSkip:J

    iput-wide v4, p0, Lcn/workbuddy/r1client/KwsEngine;->gateWinOpens:J

    return-void
.end method

.method private openDump()V
    .registers 6

    const-string v0, "R1CLIENT"

    const-string v1, "kwsdump open -> "

    iget-object v2, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpOut:Ljava/io/FileOutputStream;

    if-eqz v2, :cond_9

    return-void

    :cond_9
    :try_start_9
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcn/workbuddy/r1client/KwsEngine;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "kwsdump.pcm"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/FileOutputStream;

    const/4 v4, 0x0

    invoke-direct {v3, v2, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    iput-object v3, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpOut:Ljava/io/FileOutputStream;

    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpBytes:J

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "kwsdump open (16k mono s16le raw)"

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_3a
    .catchall {:try_start_9 .. :try_end_3a} :catchall_3b

    goto :goto_44

    :catchall_3b
    move-exception v1

    const-string v2, "kwsdump open failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    iput-object v0, p0, Lcn/workbuddy/r1client/KwsEngine;->dumpOut:Ljava/io/FileOutputStream;

    :goto_44
    return-void
.end method

.method private pushPreRoll([BI)V
    .registers 7

    const/16 v0, 0x780

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    iget-object v0, p0, Lcn/workbuddy/r1client/KwsEngine;->preRoll:[[B

    iget v1, p0, Lcn/workbuddy/r1client/KwsEngine;->preRollHead:I

    aget-object v2, v0, v1

    if-eqz v2, :cond_11

    array-length v3, v2

    if-eq v3, p2, :cond_15

    :cond_11
    new-array v2, p2, [B

    aput-object v2, v0, v1

    :cond_15
    const/4 v0, 0x0

    invoke-static {p1, v0, v2, v0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lcn/workbuddy/r1client/KwsEngine;->preRollHead:I

    add-int/lit8 p1, p1, 0x1

    const/16 p2, 0x14

    rem-int/2addr p1, p2

    iput p1, p0, Lcn/workbuddy/r1client/KwsEngine;->preRollHead:I

    iget p1, p0, Lcn/workbuddy/r1client/KwsEngine;->preRollLen:I

    if-ge p1, p2, :cond_2a

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcn/workbuddy/r1client/KwsEngine;->preRollLen:I

    :cond_2a
    return-void
.end method

.method public static setGain(F)V
    .registers 2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_e

    const/high16 v0, 0x42800000    # 64.0f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_e

    sput p0, Lcn/workbuddy/r1client/KwsEngine;->gain:F

    :cond_e
    return-void
.end method

.method public static setMaxActivePaths(I)V
    .registers 2

    const/4 v0, 0x1

    if-lt p0, v0, :cond_9

    const/16 v0, 0x20

    if-gt p0, v0, :cond_9

    sput p0, Lcn/workbuddy/r1client/KwsEngine;->maxActivePaths:I

    :cond_9
    return-void
.end method

.method public static setNumTrailingBlanks(I)V
    .registers 2

    if-ltz p0, :cond_8

    const/16 v0, 0xa

    if-gt p0, v0, :cond_8

    sput p0, Lcn/workbuddy/r1client/KwsEngine;->numTrailingBlanks:I

    :cond_8
    return-void
.end method

.method public static setScore(F)V
    .registers 2

    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_d

    const/high16 v0, 0x41200000    # 10.0f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_d

    sput p0, Lcn/workbuddy/r1client/KwsEngine;->score:F

    :cond_d
    return-void
.end method

.method public static setThreshold(F)V
    .registers 2

    const v0, 0x3c23d70a    # 0.01f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_f

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_f

    sput p0, Lcn/workbuddy/r1client/KwsEngine;->threshold:F

    :cond_f
    return-void
.end method

.method private static toFloat([BI[F)V
    .registers 13

    sget v0, Lcn/workbuddy/r1client/KwsEngine;->gain:F

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x1

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_c

    const/4 v1, 0x1

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    if-ge v2, p1, :cond_53

    mul-int/lit8 v4, v2, 0x2

    aget-byte v5, p0, v4

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v4, v3

    aget-byte v4, p0, v4

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v4, v5

    int-to-short v4, v4

    int-to-float v4, v4

    const/high16 v5, 0x47000000    # 32768.0f

    div-float/2addr v4, v5

    if-eqz v1, :cond_4e

    mul-float v4, v4, v0

    const v5, 0x3e4ccccc    # 0.19999999f

    const v6, 0x3f4ccccd    # 0.8f

    cmpl-float v7, v4, v6

    if-lez v7, :cond_3a

    sub-float/2addr v4, v6

    div-float/2addr v4, v5

    float-to-double v7, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->tanh(D)D

    move-result-wide v7

    double-to-float v4, v7

    mul-float v4, v4, v5

    add-float/2addr v4, v6

    goto :goto_4e

    :cond_3a
    const v7, -0x40b33333    # -0.8f

    cmpg-float v8, v4, v7

    if-gez v8, :cond_4e

    neg-float v4, v4

    sub-float/2addr v4, v6

    div-float/2addr v4, v5

    float-to-double v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->tanh(D)D

    move-result-wide v8

    double-to-float v4, v8

    mul-float v4, v4, v5

    sub-float v4, v7, v4

    :cond_4e
    :goto_4e
    aput v4, p2, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_53
    return-void
.end method


# virtual methods
.method public declared-synchronized feed([BI)V
    .registers 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "kws PAUSE TIMEOUT "

    monitor-enter p0

    :try_start_7
    iget-object v3, v1, Lcn/workbuddy/r1client/KwsEngine;->spotter:Lcom/k2fsa/sherpa/onnx/KeywordSpotter;

    if-eqz v3, :cond_244

    iget-object v3, v1, Lcn/workbuddy/r1client/KwsEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    if-eqz v3, :cond_244

    if-nez v0, :cond_13

    goto/16 :goto_244

    :cond_13
    div-int/lit8 v3, p2, 0x2
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_246

    if-gtz v3, :cond_19

    monitor-exit p0

    return-void

    :cond_19
    :try_start_19
    iget-object v4, v1, Lcn/workbuddy/r1client/KwsEngine;->fbuf:[F

    array-length v5, v4

    if-le v3, v5, :cond_1f

    array-length v3, v4

    :cond_1f
    sget-boolean v4, Lcn/workbuddy/r1client/KwsEngine;->pauseInTts:Z

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_29

    sget-boolean v4, Lcn/workbuddy/r1client/KwsEngine;->ttsPlaying:Z

    if-nez v4, :cond_31

    :cond_29
    sget-boolean v4, Lcn/workbuddy/r1client/KwsEngine;->pauseInSession:Z

    if-eqz v4, :cond_33

    sget-boolean v4, Lcn/workbuddy/r1client/KwsEngine;->sessionActive:Z

    if-eqz v4, :cond_33

    :cond_31
    const/4 v4, 0x1

    goto :goto_34

    :cond_33
    const/4 v4, 0x0

    :goto_34
    const-wide/16 v7, 0x0

    if-eqz v4, :cond_72

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    iget-wide v11, v1, Lcn/workbuddy/r1client/KwsEngine;->pauseSinceMs:J

    cmp-long v13, v11, v7

    if-nez v13, :cond_45

    iput-wide v9, v1, Lcn/workbuddy/r1client/KwsEngine;->pauseSinceMs:J

    goto :goto_74

    :cond_45
    sget-wide v11, Lcn/workbuddy/r1client/KwsEngine;->pauseMaxMs:J

    cmp-long v13, v11, v7

    if-lez v13, :cond_74

    iget-wide v11, v1, Lcn/workbuddy/r1client/KwsEngine;->pauseSinceMs:J

    sub-long v11, v9, v11

    sget-wide v13, Lcn/workbuddy/r1client/KwsEngine;->pauseMaxMs:J

    cmp-long v15, v11, v13

    if-ltz v15, :cond_74

    const-string v4, "R1CLIENT"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v12, v1, Lcn/workbuddy/r1client/KwsEngine;->pauseSinceMs:J

    sub-long/2addr v9, v12

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms (state stuck?) -> force resume"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-wide v7, v1, Lcn/workbuddy/r1client/KwsEngine;->pauseSinceMs:J

    const/4 v4, 0x0

    goto :goto_74

    :cond_72
    iput-wide v7, v1, Lcn/workbuddy/r1client/KwsEngine;->pauseSinceMs:J

    :cond_74
    :goto_74
    iget-boolean v2, v1, Lcn/workbuddy/r1client/KwsEngine;->lastPaused:Z

    if-eq v4, v2, :cond_89

    iput-boolean v4, v1, Lcn/workbuddy/r1client/KwsEngine;->lastPaused:Z

    if-nez v4, :cond_89

    iput v6, v1, Lcn/workbuddy/r1client/KwsEngine;->preRollLen:I

    iput v6, v1, Lcn/workbuddy/r1client/KwsEngine;->preRollHead:I

    const/4 v2, -0x1

    iput v2, v1, Lcn/workbuddy/r1client/KwsEngine;->warmupLeft:I

    iput-boolean v5, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpen:Z

    iput v6, v1, Lcn/workbuddy/r1client/KwsEngine;->quietRun:I

    iput v6, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpenRun:I

    :cond_89
    const-wide/16 v9, 0x1

    if-eqz v4, :cond_94

    sget-wide v2, Lcn/workbuddy/r1client/KwsEngine;->sessionSkipped:J

    add-long/2addr v2, v9

    sput-wide v2, Lcn/workbuddy/r1client/KwsEngine;->sessionSkipped:J
    :try_end_92
    .catchall {:try_start_19 .. :try_end_92} :catchall_246

    monitor-exit p0

    return-void

    :cond_94
    const/4 v2, 0x0

    :goto_95
    if-ge v2, v3, :cond_ac

    mul-int/lit8 v4, v2, 0x2

    :try_start_99
    aget-byte v11, v0, v4

    and-int/lit16 v11, v11, 0xff

    add-int/lit8 v4, v4, 0x1

    aget-byte v4, v0, v4

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v4, v11

    int-to-short v4, v4

    int-to-long v11, v4

    mul-long v11, v11, v11

    add-long/2addr v7, v11

    add-int/lit8 v2, v2, 0x1

    goto :goto_95

    :cond_ac
    long-to-double v7, v7

    int-to-double v11, v3

    div-double/2addr v7, v11

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    const-wide/high16 v11, 0x40e0000000000000L    # 32768.0

    div-double/2addr v7, v11

    double-to-float v2, v7

    invoke-direct/range {p0 .. p2}, Lcn/workbuddy/r1client/KwsEngine;->dumpFrame([BI)V

    sget-boolean v4, Lcn/workbuddy/r1client/KwsEngine;->gateEnabled:Z

    if-eqz v4, :cond_227

    iget v4, v1, Lcn/workbuddy/r1client/KwsEngine;->warmupLeft:I

    if-gez v4, :cond_c9

    sget v4, Lcn/workbuddy/r1client/KwsEngine;->gateWarmupFrames:I

    iput v4, v1, Lcn/workbuddy/r1client/KwsEngine;->warmupLeft:I

    iput v2, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    goto :goto_11e

    :cond_c9
    if-lez v4, :cond_de

    sub-int/2addr v4, v5

    iput v4, v1, Lcn/workbuddy/r1client/KwsEngine;->warmupLeft:I

    iget v4, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    const v7, 0x3f4ccccd    # 0.8f

    mul-float v4, v4, v7

    const v7, 0x3e4ccccd    # 0.2f

    mul-float v7, v7, v2

    add-float/2addr v7, v4

    iput v7, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    goto :goto_11e

    :cond_de
    iget-boolean v4, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpen:Z

    if-nez v4, :cond_f2

    iget v4, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    const v7, 0x3f666666    # 0.9f

    mul-float v4, v4, v7

    const v7, 0x3dcccccd    # 0.1f

    mul-float v7, v7, v2

    add-float/2addr v7, v4

    iput v7, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    goto :goto_11e

    :cond_f2
    iget v4, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpenRun:I

    add-int/2addr v4, v5

    iput v4, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpenRun:I

    sget v7, Lcn/workbuddy/r1client/KwsEngine;->gateSustainFrames:I

    if-le v4, v7, :cond_10f

    sget v4, Lcn/workbuddy/r1client/KwsEngine;->gateSustainFrames:I

    if-lez v4, :cond_10f

    iget v4, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    const v7, 0x3f7d70a4    # 0.99f

    mul-float v4, v4, v7

    const v7, 0x3c23d70a    # 0.01f

    mul-float v7, v7, v2

    add-float/2addr v7, v4

    iput v7, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    goto :goto_11e

    :cond_10f
    iget v4, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    const v7, 0x3f7fbe77    # 0.999f

    mul-float v4, v4, v7

    const v7, 0x3a83126f    # 0.001f

    mul-float v7, v7, v2

    add-float/2addr v7, v4

    iput v7, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    :goto_11e
    sget v4, Lcn/workbuddy/r1client/KwsEngine;->gateOpenDb:F

    float-to-double v7, v4

    const-wide/high16 v11, 0x4034000000000000L    # 20.0

    div-double/2addr v7, v11

    const-wide/high16 v13, 0x4024000000000000L    # 10.0

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    double-to-float v4, v7

    sget v7, Lcn/workbuddy/r1client/KwsEngine;->gateCloseDb:F

    float-to-double v7, v7

    div-double/2addr v7, v11

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    double-to-float v7, v7

    iget v8, v1, Lcn/workbuddy/r1client/KwsEngine;->warmupLeft:I

    if-lez v8, :cond_13e

    iput-boolean v5, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpen:Z

    :cond_13a
    iput v6, v1, Lcn/workbuddy/r1client/KwsEngine;->quietRun:I

    goto/16 :goto_1d3

    :cond_13e
    iget-boolean v8, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpen:Z

    if-eqz v8, :cond_187

    iget v4, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    mul-float v4, v4, v7

    cmpg-float v4, v2, v4

    if-gez v4, :cond_13a

    iget v4, v1, Lcn/workbuddy/r1client/KwsEngine;->quietRun:I

    add-int/2addr v4, v5

    iput v4, v1, Lcn/workbuddy/r1client/KwsEngine;->quietRun:I

    sget v5, Lcn/workbuddy/r1client/KwsEngine;->gateHoldFrames:I

    if-lt v4, v5, :cond_1d3

    iput-boolean v6, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpen:Z

    iput v6, v1, Lcn/workbuddy/r1client/KwsEngine;->quietRun:I

    iput v6, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpenRun:I

    const-string v4, "R1CLIENT"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "kwsGate CLOSE (rms="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " floor="

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " px"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1d3

    :cond_187
    iget v7, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    mul-float v7, v7, v4

    cmpl-float v7, v2, v7

    if-lez v7, :cond_1d3

    iput-boolean v5, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpen:Z

    iget-wide v7, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpens:J

    add-long/2addr v7, v9

    iput-wide v7, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpens:J

    iget-wide v7, v1, Lcn/workbuddy/r1client/KwsEngine;->gateWinOpens:J

    add-long/2addr v7, v9

    iput-wide v7, v1, Lcn/workbuddy/r1client/KwsEngine;->gateWinOpens:J

    const-string v5, "R1CLIENT"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "kwsGate OPEN (rms="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " floor="

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcn/workbuddy/r1client/KwsEngine;->noiseFloor:F

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " px"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ") replay="

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcn/workbuddy/r1client/KwsEngine;->preRollLen:I

    sget v4, Lcn/workbuddy/r1client/KwsEngine;->gatePreFrames:I

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1d3
    :goto_1d3
    iget-boolean v2, v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpen:Z

    if-nez v2, :cond_1ee

    invoke-direct/range {p0 .. p2}, Lcn/workbuddy/r1client/KwsEngine;->pushPreRoll([BI)V

    iget-wide v2, v1, Lcn/workbuddy/r1client/KwsEngine;->gateSkipped:J

    add-long/2addr v2, v9

    iput-wide v2, v1, Lcn/workbuddy/r1client/KwsEngine;->gateSkipped:J

    iget-wide v2, v1, Lcn/workbuddy/r1client/KwsEngine;->gateWinFrames:J

    add-long/2addr v2, v9

    iput-wide v2, v1, Lcn/workbuddy/r1client/KwsEngine;->gateWinFrames:J

    iget-wide v2, v1, Lcn/workbuddy/r1client/KwsEngine;->gateWinSkip:J

    add-long/2addr v2, v9

    iput-wide v2, v1, Lcn/workbuddy/r1client/KwsEngine;->gateWinSkip:J

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/KwsEngine;->gateWinTick()V
    :try_end_1ec
    .catchall {:try_start_99 .. :try_end_1ec} :catchall_246

    monitor-exit p0

    return-void

    :cond_1ee
    :try_start_1ee
    iget v2, v1, Lcn/workbuddy/r1client/KwsEngine;->preRollLen:I

    if-lez v2, :cond_223

    sget v4, Lcn/workbuddy/r1client/KwsEngine;->gatePreFrames:I

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget v4, v1, Lcn/workbuddy/r1client/KwsEngine;->preRollHead:I

    sub-int/2addr v4, v2

    add-int/lit8 v4, v4, 0x14

    rem-int/lit8 v4, v4, 0x14

    const/4 v5, 0x0

    :goto_200
    if-ge v5, v2, :cond_223

    iget-object v7, v1, Lcn/workbuddy/r1client/KwsEngine;->preRoll:[[B

    add-int v8, v4, v5

    rem-int/lit8 v8, v8, 0x14

    aget-object v7, v7, v8

    if-eqz v7, :cond_220

    array-length v8, v7

    div-int/lit8 v8, v8, 0x2

    iget-object v11, v1, Lcn/workbuddy/r1client/KwsEngine;->pbuf:[F

    array-length v11, v11

    invoke-static {v8, v11}, Ljava/lang/Math;->min(II)I

    move-result v8

    iget-object v11, v1, Lcn/workbuddy/r1client/KwsEngine;->pbuf:[F

    invoke-static {v7, v8, v11}, Lcn/workbuddy/r1client/KwsEngine;->toFloat([BI[F)V

    iget-object v7, v1, Lcn/workbuddy/r1client/KwsEngine;->pbuf:[F

    invoke-direct {v1, v7, v8}, Lcn/workbuddy/r1client/KwsEngine;->acceptAndDecode([FI)V

    :cond_220
    add-int/lit8 v5, v5, 0x1

    goto :goto_200

    :cond_223
    iput v6, v1, Lcn/workbuddy/r1client/KwsEngine;->preRollLen:I

    iput v6, v1, Lcn/workbuddy/r1client/KwsEngine;->preRollHead:I

    :cond_227
    iget-object v2, v1, Lcn/workbuddy/r1client/KwsEngine;->fbuf:[F

    invoke-static {v0, v3, v2}, Lcn/workbuddy/r1client/KwsEngine;->toFloat([BI[F)V

    iget-object v0, v1, Lcn/workbuddy/r1client/KwsEngine;->fbuf:[F

    invoke-direct {v1, v0, v3}, Lcn/workbuddy/r1client/KwsEngine;->acceptAndDecode([FI)V

    sget-boolean v0, Lcn/workbuddy/r1client/KwsEngine;->gateEnabled:Z

    if-eqz v0, :cond_242

    iget-wide v2, v1, Lcn/workbuddy/r1client/KwsEngine;->gateWinFrames:J

    add-long/2addr v2, v9

    iput-wide v2, v1, Lcn/workbuddy/r1client/KwsEngine;->gateWinFrames:J

    iget-wide v2, v1, Lcn/workbuddy/r1client/KwsEngine;->gateWinFed:J

    add-long/2addr v2, v9

    iput-wide v2, v1, Lcn/workbuddy/r1client/KwsEngine;->gateWinFed:J

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/KwsEngine;->gateWinTick()V
    :try_end_242
    .catchall {:try_start_1ee .. :try_end_242} :catchall_246

    :cond_242
    monitor-exit p0

    return-void

    :cond_244
    :goto_244
    monitor-exit p0

    return-void

    :catchall_246
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public gateInfo()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gate="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcn/workbuddy/r1client/KwsEngine;->gateEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " openDb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcn/workbuddy/r1client/KwsEngine;->gateOpenDb:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " closeDb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcn/workbuddy/r1client/KwsEngine;->gateCloseDb:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " hold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcn/workbuddy/r1client/KwsEngine;->gateHoldFrames:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "f pre="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcn/workbuddy/r1client/KwsEngine;->gatePreFrames:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "f warmup="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcn/workbuddy/r1client/KwsEngine;->gateWarmupFrames:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "f"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public init()Z
    .registers 9

    const-string v0, "R1CLIENT"

    iget-object v1, p0, Lcn/workbuddy/r1client/KwsEngine;->spotter:Lcom/k2fsa/sherpa/onnx/KeywordSpotter;

    const/4 v2, 0x1

    if-eqz v1, :cond_8

    return v2

    :cond_8
    const/4 v1, 0x0

    :try_start_9
    iget-object v3, p0, Lcn/workbuddy/r1client/KwsEngine;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "kws"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    array-length v5, v3

    const/4 v6, 0x0

    :goto_1c
    if-ge v6, v5, :cond_2b

    aget-object v7, v3, v6

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0x20

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_1c

    :cond_2b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "assets/kws = ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    array-length v3, v3

    if-nez v3, :cond_5b

    const-string v3, "assets/kws is EMPTY!"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_54
    .catchall {:try_start_9 .. :try_end_54} :catchall_55

    return v1

    :catchall_55
    move-exception v3

    const-string v4, "list assets/kws failed"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_5b
    :try_start_5b
    new-instance v3, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;

    invoke-direct {v3}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;-><init>()V

    const-string v4, "kws/encoder-epoch-12-avg-2-chunk-16-left-64.int8.onnx"

    invoke-virtual {v3, v4}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;->setEncoder(Ljava/lang/String;)V

    const-string v4, "kws/decoder-epoch-12-avg-2-chunk-16-left-64.int8.onnx"

    invoke-virtual {v3, v4}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;->setDecoder(Ljava/lang/String;)V

    const-string v4, "kws/joiner-epoch-12-avg-2-chunk-16-left-64.int8.onnx"

    invoke-virtual {v3, v4}, Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;->setJoiner(Ljava/lang/String;)V

    new-instance v4, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    invoke-direct {v4}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>()V

    invoke-virtual {v4, v3}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;->setTransducer(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;)V

    const-string v3, "kws/tokens.txt"

    invoke-virtual {v4, v3}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;->setTokens(Ljava/lang/String;)V

    sget v3, Lcn/workbuddy/r1client/KwsEngine;->numThreads:I

    invoke-virtual {v4, v3}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;->setNumThreads(I)V

    const-string v3, "cpu"

    invoke-virtual {v4, v3}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;->setProvider(Ljava/lang/String;)V

    const-string v3, "zipformer2"

    invoke-virtual {v4, v3}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;->setModelType(Ljava/lang/String;)V

    new-instance v3, Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    invoke-direct {v3}, Lcom/k2fsa/sherpa/onnx/FeatureConfig;-><init>()V

    const/16 v5, 0x3e80

    invoke-virtual {v3, v5}, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->setSampleRate(I)V

    const/16 v5, 0x50

    invoke-virtual {v3, v5}, Lcom/k2fsa/sherpa/onnx/FeatureConfig;->setFeatureDim(I)V

    new-instance v5, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;

    invoke-direct {v5}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;-><init>()V

    invoke-virtual {v5, v3}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->setFeatConfig(Lcom/k2fsa/sherpa/onnx/FeatureConfig;)V

    invoke-virtual {v5, v4}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->setModelConfig(Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;)V

    const-string v3, "kws/keywords.txt"

    invoke-virtual {v5, v3}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->setKeywordsFile(Ljava/lang/String;)V

    sget v3, Lcn/workbuddy/r1client/KwsEngine;->score:F

    invoke-virtual {v5, v3}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->setKeywordsScore(F)V

    sget v3, Lcn/workbuddy/r1client/KwsEngine;->threshold:F

    invoke-virtual {v5, v3}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->setKeywordsThreshold(F)V

    sget v3, Lcn/workbuddy/r1client/KwsEngine;->maxActivePaths:I

    invoke-virtual {v5, v3}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->setMaxActivePaths(I)V

    sget v3, Lcn/workbuddy/r1client/KwsEngine;->numTrailingBlanks:I

    invoke-virtual {v5, v3}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;->setNumTrailingBlanks(I)V

    new-instance v3, Lcom/k2fsa/sherpa/onnx/KeywordSpotter;

    iget-object v4, p0, Lcn/workbuddy/r1client/KwsEngine;->ctx:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-direct {v3, v4, v5}, Lcom/k2fsa/sherpa/onnx/KeywordSpotter;-><init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/KeywordSpotterConfig;)V

    iput-object v3, p0, Lcn/workbuddy/r1client/KwsEngine;->spotter:Lcom/k2fsa/sherpa/onnx/KeywordSpotter;

    const-string v4, ""

    invoke-virtual {v3, v4}, Lcom/k2fsa/sherpa/onnx/KeywordSpotter;->createStream(Ljava/lang/String;)Lcom/k2fsa/sherpa/onnx/OnlineStream;

    move-result-object v3

    iput-object v3, p0, Lcn/workbuddy/r1client/KwsEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "KwsEngine ready (assets mode) gain="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcn/workbuddy/r1client/KwsEngine;->gain:F

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " thr="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcn/workbuddy/r1client/KwsEngine;->threshold:F

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " score="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcn/workbuddy/r1client/KwsEngine;->score:F

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " paths="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcn/workbuddy/r1client/KwsEngine;->maxActivePaths:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " blank="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcn/workbuddy/r1client/KwsEngine;->numTrailingBlanks:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " threads="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcn/workbuddy/r1client/KwsEngine;->numThreads:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " dump="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v4, Lcn/workbuddy/r1client/KwsEngine;->dumpEnabled:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v3}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    sget-boolean v3, Lcn/workbuddy/r1client/KwsEngine;->dumpEnabled:Z

    if-eqz v3, :cond_12f

    invoke-direct {p0}, Lcn/workbuddy/r1client/KwsEngine;->openDump()V
    :try_end_12f
    .catchall {:try_start_5b .. :try_end_12f} :catchall_130

    :cond_12f
    return v2

    :catchall_130
    move-exception v2

    const-string v3, "KwsEngine init failed"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    iput-object v0, p0, Lcn/workbuddy/r1client/KwsEngine;->spotter:Lcom/k2fsa/sherpa/onnx/KeywordSpotter;

    iput-object v0, p0, Lcn/workbuddy/r1client/KwsEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    return v1
.end method

.method public declared-synchronized release()V
    .registers 3

    monitor-enter p0

    :try_start_1
    invoke-direct {p0}, Lcn/workbuddy/r1client/KwsEngine;->closeDump()V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_19

    const/4 v0, 0x0

    :try_start_5
    iget-object v1, p0, Lcn/workbuddy/r1client/KwsEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->release()V

    iput-object v0, p0, Lcn/workbuddy/r1client/KwsEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;
    :try_end_e
    .catchall {:try_start_5 .. :try_end_e} :catchall_e

    :catchall_e
    :cond_e
    :try_start_e
    iget-object v1, p0, Lcn/workbuddy/r1client/KwsEngine;->spotter:Lcom/k2fsa/sherpa/onnx/KeywordSpotter;

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/KeywordSpotter;->release()V

    iput-object v0, p0, Lcn/workbuddy/r1client/KwsEngine;->spotter:Lcom/k2fsa/sherpa/onnx/KeywordSpotter;
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_17

    :catchall_17
    :cond_17
    monitor-exit p0

    return-void

    :catchall_19
    move-exception v0

    monitor-exit p0

    throw v0
.end method
