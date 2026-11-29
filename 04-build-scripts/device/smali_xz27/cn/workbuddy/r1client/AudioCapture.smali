.class public final Lcn/workbuddy/r1client/AudioCapture;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final ALC_ATTACK:D = 0.3

.field private static final ALC_CEIL:D = 30000.0

.field private static final ALC_KNEE:D = 22000.0

.field private static final ALC_MAX_GAIN:D = 10.0

.field private static final ALC_MIN_GAIN:D = 0.2

.field private static final ALC_MIN_RMS:D = 45.0

.field private static final ALC_RELEASE:D = 0.02

.field private static final ALC_TARGET_RMS:D = 1400.0

.field private static final BRIDGE_AHEAD_DROP_MS:I = 0x5dc

.field private static final BRIDGE_LAG_MAX_MS:I = 0xc8

.field private static final BRIDGE_PORT:I = 0x1395

.field private static final BRIDGE_RCVBUF:I = 0x10000

.field public static final BYTES_PER_SAMPLE:I = 0x2

.field public static final CHANNELS:I = 0x1

.field private static final CHANNEL_CFG:I = 0x10

.field public static final FRAME_BYTES:I = 0x780

.field public static final FRAME_SAMPLES:I = 0x3c0

.field private static final PACE_MARGIN_BYTES:I = 0x4b0

.field private static final PREROLL_FRAMES:I = 0xa

.field private static final PREROLL_MS:I = 0x1f4

.field private static final RAW_CHANNELS:I = 0x2

.field private static final RAW_FRAME_BYTES:I = 0xf00

.field public static final SAMPLE_RATE:I = 0x3e80

.field public static final STEREO_FRAME_BYTES:I = 0x780

.field private static final TAG:Ljava/lang/String; = "R1CLIENT"

.field private static final TAP_STALL_MS:J = 0xbb8L

.field private static final TAP_STALL_RETRY_MS:J = 0xbb8L

.field private static final TELEM_LOG_MS:J = 0x1388L

.field private static final TELEM_WIN:I = 0x1e

.field private static final UNI_BOARD_TYPE:I = 0x1

.field private static final UNI_CHUNK:I = 0x960

.field private static final UNI_OPEN_MODE:I = 0x2

.field public static volatile aecEnabled:Z = false

.field public static volatile alcEnabled:Z = false

.field public static volatile halTakeCh0:Z = false

.field public static volatile lastLoopFrameMs:J = 0x0L

.field public static volatile noSessBind:Z = false

.field public static volatile sessionBind:Z = false

.field public static volatile uniIdleBackoffMs:I = 0x4

.field public static volatile uniPaceRate:I = 0xfa00

.field public static volatile uplinkGain:I = 0x10

.field public static volatile useBridge:Z = false

.field public static volatile useUni4mic:Z = false

.field public static volatile useUscTap:Z = false

.field public static volatile useVoiceRec:Z = false


# instance fields
.field private aec:Landroid/media/audiofx/AcousticEchoCanceler;

.field private alcGain:D

.field private volatile alcLast:D

.field private bridgeFails:I

.field private bridgeIn:Ljava/io/InputStream;

.field private final bridgeSkipBuf:[B

.field private bridgeSock:Ljava/net/Socket;

.field private volatile generation:I

.field private keepAlive:Landroid/media/AudioTrack;

.field private keepAliveThread:Ljava/lang/Thread;

.field private lastAsrReenterMs:J

.field private lastBridgeDropLogMs:J

.field private volatile lastRawRms:I

.field private lastSigLogMs:J

.field private lastTelemLogMs:J

.field private lastUniStatMs:J

.field private listener:Lcn/workbuddy/r1client/AudioCapture$FrameListener;

.field private final lock:Ljava/lang/Object;

.field private minBufSize:I

.field private final preroll:[[B

.field private prerollCount:I

.field private prerollIdx:I

.field private reader:Ljava/lang/Thread;

.field private record:Landroid/media/AudioRecord;

.field private volatile running:Z

.field private volatile tapEnabled:Z

.field private telemCount:I

.field private telemFrames:I

.field private telemIdx:I

.field private final telemPeak:[I

.field private final telemRms:[D

.field private telemSamples:I

.field private telemSecPeak:I

.field private telemStartMs:J

.field private telemSumsq:J

.field private volatile uniBoardVer:Ljava/lang/String;

.field private uniBytes:J

.field private uniHal:Lcom/unisound/jni/Uni4micHalJNI;

.field private uniHandle:J

.field private uniIdleReads:J

.field private uniPaceBytes:J

.field private uniPaceStartMs:J

.field private uniReads:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcn/workbuddy/r1client/AudioCapture;->lastLoopFrameMs:J

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/AudioCapture;->alcEnabled:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcn/workbuddy/r1client/AudioCapture;->lastAsrReenterMs:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    const/16 v0, 0x2000

    new-array v0, v0, [B

    iput-object v0, p0, Lcn/workbuddy/r1client/AudioCapture;->bridgeSkipBuf:[B

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/workbuddy/r1client/AudioCapture;->tapEnabled:Z

    iput v0, p0, Lcn/workbuddy/r1client/AudioCapture;->generation:I

    const/16 v1, 0xa

    new-array v2, v1, [[B

    iput-object v2, p0, Lcn/workbuddy/r1client/AudioCapture;->preroll:[[B

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcn/workbuddy/r1client/AudioCapture;->lock:Ljava/lang/Object;

    const/16 v2, 0x1e

    new-array v3, v2, [D

    iput-object v3, p0, Lcn/workbuddy/r1client/AudioCapture;->telemRms:[D

    new-array v2, v2, [I

    iput-object v2, p0, Lcn/workbuddy/r1client/AudioCapture;->telemPeak:[I

    const-string v2, "?"

    iput-object v2, p0, Lcn/workbuddy/r1client/AudioCapture;->uniBoardVer:Ljava/lang/String;

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    iput-wide v2, p0, Lcn/workbuddy/r1client/AudioCapture;->alcGain:D

    iput-wide v2, p0, Lcn/workbuddy/r1client/AudioCapture;->alcLast:D

    iput v0, p0, Lcn/workbuddy/r1client/AudioCapture;->lastRawRms:I

    :goto_39
    if-ge v0, v1, :cond_46

    iget-object v2, p0, Lcn/workbuddy/r1client/AudioCapture;->preroll:[[B

    const/16 v3, 0x780

    new-array v3, v3, [B

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    :cond_46
    return-void
.end method

.method static synthetic access$000(Lcn/workbuddy/r1client/AudioCapture;)V
    .registers 1

    invoke-direct {p0}, Lcn/workbuddy/r1client/AudioCapture;->loop()V

    return-void
.end method

.method static synthetic access$100(Lcn/workbuddy/r1client/AudioCapture;)Z
    .registers 1

    iget-boolean p0, p0, Lcn/workbuddy/r1client/AudioCapture;->running:Z

    return p0
.end method

.method static synthetic access$200(Lcn/workbuddy/r1client/AudioCapture;)Landroid/media/AudioTrack;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/AudioCapture;->keepAlive:Landroid/media/AudioTrack;

    return-object p0
.end method

.method private applyAlc([B)V
    .registers 15

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_4
    const/16 v4, 0x3c0

    if-ge v3, v4, :cond_1d

    mul-int/lit8 v4, v3, 0x2

    aget-byte v5, p1, v4

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v4, v4, 0x1

    aget-byte v4, p1, v4

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v4, v5

    int-to-short v4, v4

    int-to-long v4, v4

    mul-long v4, v4, v4

    add-long/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_1d
    long-to-double v0, v0

    const-wide/high16 v5, 0x408e000000000000L    # 960.0

    div-double/2addr v0, v5

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v5, 0x4046800000000000L    # 45.0

    cmpl-double v3, v0, v5

    if-lez v3, :cond_5d

    const-wide v5, 0x4095e00000000000L    # 1400.0

    div-double/2addr v5, v0

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    cmpl-double v3, v5, v0

    if-lez v3, :cond_3c

    :goto_3a
    move-wide v5, v0

    goto :goto_46

    :cond_3c
    const-wide v0, 0x3fc999999999999aL    # 0.2

    cmpg-double v3, v5, v0

    if-gez v3, :cond_46

    goto :goto_3a

    :cond_46
    :goto_46
    iget-wide v0, p0, Lcn/workbuddy/r1client/AudioCapture;->alcGain:D

    cmpl-double v3, v5, v0

    if-lez v3, :cond_52

    const-wide v7, 0x3fd3333333333333L    # 0.3

    goto :goto_57

    :cond_52
    const-wide v7, 0x3f947ae147ae147bL    # 0.02

    :goto_57
    sub-double/2addr v5, v0

    mul-double v5, v5, v7

    add-double/2addr v5, v0

    iput-wide v5, p0, Lcn/workbuddy/r1client/AudioCapture;->alcGain:D

    :cond_5d
    iget-wide v0, p0, Lcn/workbuddy/r1client/AudioCapture;->alcGain:D

    iput-wide v0, p0, Lcn/workbuddy/r1client/AudioCapture;->alcLast:D

    :goto_61
    if-ge v2, v4, :cond_af

    mul-int/lit8 v3, v2, 0x2

    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v6, v3, 0x1

    aget-byte v7, p1, v6

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v5, v7

    int-to-short v5, v5

    int-to-double v7, v5

    mul-double v7, v7, v0

    const-wide/16 v9, 0x0

    cmpg-double v5, v7, v9

    if-gez v5, :cond_7b

    neg-double v7, v7

    :cond_7b
    const-wide v9, 0x40d57c0000000000L    # 22000.0

    cmpl-double v11, v7, v9

    if-lez v11, :cond_92

    sub-double/2addr v7, v9

    const-wide v11, 0x40bf400000000000L    # 8000.0

    div-double/2addr v7, v11

    invoke-static {v7, v8}, Ljava/lang/Math;->tanh(D)D

    move-result-wide v7

    mul-double v7, v7, v11

    add-double/2addr v7, v9

    :cond_92
    const-wide v9, 0x40df400000000000L    # 32000.0

    cmpl-double v11, v7, v9

    if-lez v11, :cond_9c

    move-wide v7, v9

    :cond_9c
    if-gez v5, :cond_9f

    neg-double v7, v7

    :cond_9f
    double-to-int v5, v7

    and-int/lit16 v7, v5, 0xff

    int-to-byte v7, v7

    aput-byte v7, p1, v3

    shr-int/lit8 v3, v5, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, p1, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_61

    :cond_af
    return-void
.end method

.method private static applyGain([BI)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x3c0

    if-ge v0, v1, :cond_31

    mul-int/lit8 v1, v0, 0x2

    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v1, 0x1

    aget-byte v4, p0, v3

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v2, v4

    int-to-short v2, v2

    mul-int v2, v2, p1

    const/16 v4, 0x7fff

    if-le v2, v4, :cond_1c

    const/16 v2, 0x7fff

    goto :goto_22

    :cond_1c
    const/16 v4, -0x8000

    if-ge v2, v4, :cond_22

    const/16 v2, -0x8000

    :cond_22
    :goto_22
    and-int/lit16 v4, v2, 0xff

    int-to-byte v4, v4

    aput-byte v4, p0, v1

    shr-int/lit8 v1, v2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_31
    return-void
.end method

.method private bridgeRead([B)I
    .registers 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "ms -> drop "

    const-string v3, "bridge lag "

    const-string v4, "R1CLIENT"

    iget-object v5, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeIn:Ljava/io/InputStream;

    const/4 v6, 0x0

    if-nez v5, :cond_21

    iget-boolean v0, v1, Lcn/workbuddy/r1client/AudioCapture;->running:Z

    if-nez v0, :cond_14

    return v6

    :cond_14
    const-wide/16 v2, 0x3e8

    invoke-static {v2, v3}, Lcn/workbuddy/r1client/AudioCapture;->sleepQuiet(J)V

    iget-boolean v0, v1, Lcn/workbuddy/r1client/AudioCapture;->running:Z

    if-eqz v0, :cond_20

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->connectBridge()V

    :cond_20
    return v6

    :cond_21
    :try_start_21
    invoke-virtual {v5}, Ljava/io/InputStream;->available()I

    move-result v7

    const/16 v8, 0x1900

    if-le v7, v8, :cond_a1

    add-int/lit16 v8, v7, -0x1900

    int-to-long v8, v8

    const-wide/16 v10, 0x0

    :goto_2e
    cmp-long v12, v10, v8

    if-gez v12, :cond_49

    iget-object v12, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeSkipBuf:[B

    array-length v12, v12

    int-to-long v12, v12

    sub-long v14, v8, v10

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    long-to-int v13, v12

    iget-object v12, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeSkipBuf:[B

    invoke-virtual {v5, v12, v6, v13}, Ljava/io/InputStream;->read([BII)I

    move-result v12

    if-gtz v12, :cond_46

    goto :goto_49

    :cond_46
    int-to-long v12, v12

    add-long/2addr v10, v12

    goto :goto_2e

    :cond_49
    :goto_49
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    iget-wide v12, v1, Lcn/workbuddy/r1client/AudioCapture;->lastBridgeDropLogMs:J

    sub-long v12, v8, v12

    const-wide/16 v14, 0xbb8

    cmp-long v16, v12, v14

    if-lez v16, :cond_a1

    iput-wide v8, v1, Lcn/workbuddy/r1client/AudioCapture;->lastBridgeDropLogMs:J

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-int/lit8 v9, v7, 0x20

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, "B (keep "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v9, 0xc8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "ms)"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-int/lit8 v7, v7, 0x20

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "B"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_a1
    array-length v2, v0

    invoke-virtual {v5, v0, v6, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-lez v0, :cond_a9

    return v0

    :cond_a9
    new-instance v0, Ljava/io/IOException;

    const-string v2, "bridge EOF (server closed)"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b1
    .catchall {:try_start_21 .. :try_end_b1} :catchall_b1

    :catchall_b1
    move-exception v0

    iget v2, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeFails:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeFails:I

    if-eq v2, v3, :cond_be

    rem-int/lit8 v2, v2, 0x1e

    if-nez v2, :cond_ef

    :cond_be
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MicBridge read failed (fails="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeFails:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ") -> reconnect: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeFails:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") -> reconnect"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_ef
    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->closeBridge()V

    return v6
.end method

.method private closeBridge()V
    .registers 3

    iget-object v0, p0, Lcn/workbuddy/r1client/AudioCapture;->bridgeSock:Ljava/net/Socket;

    const/4 v1, 0x0

    iput-object v1, p0, Lcn/workbuddy/r1client/AudioCapture;->bridgeSock:Ljava/net/Socket;

    iput-object v1, p0, Lcn/workbuddy/r1client/AudioCapture;->bridgeIn:Ljava/io/InputStream;

    if-eqz v0, :cond_c

    :try_start_9
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_c

    :catchall_c
    :cond_c
    return-void
.end method

.method private connectBridge()V
    .registers 8

    const-string v0, "MicBridge connected @tcp://127.0.0.1:5013"

    const-string v1, "R1CLIENT"

    :try_start_4
    new-instance v2, Ljava/net/Socket;

    invoke-direct {v2}, Ljava/net/Socket;-><init>()V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_36

    const/high16 v3, 0x10000

    :try_start_b
    invoke-virtual {v2, v3}, Ljava/net/Socket;->setReceiveBufferSize(I)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_e

    :catchall_e
    :try_start_e
    new-instance v4, Ljava/net/InetSocketAddress;

    const-string v5, "127.0.0.1"

    const/16 v6, 0x1395

    invoke-direct {v4, v5, v6}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v5, 0x7d0

    invoke-virtual {v2, v4, v5}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_36

    :try_start_1c
    invoke-virtual {v2, v3}, Ljava/net/Socket;->setReceiveBufferSize(I)V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_1f

    :catchall_1f
    const/16 v3, 0x1388

    :try_start_21
    invoke-virtual {v2, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    iput-object v2, p0, Lcn/workbuddy/r1client/AudioCapture;->bridgeSock:Ljava/net/Socket;

    invoke-virtual {v2}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    iput-object v2, p0, Lcn/workbuddy/r1client/AudioCapture;->bridgeIn:Ljava/io/InputStream;

    const/4 v2, 0x0

    iput v2, p0, Lcn/workbuddy/r1client/AudioCapture;->bridgeFails:I

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_35
    .catchall {:try_start_21 .. :try_end_35} :catchall_36

    goto :goto_60

    :catchall_36
    move-exception v0

    iget v2, p0, Lcn/workbuddy/r1client/AudioCapture;->bridgeFails:I

    if-nez v2, :cond_5d

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MicBridge connect failed (player srv flag off?): "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MicBridge connect failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_5d
    invoke-direct {p0}, Lcn/workbuddy/r1client/AudioCapture;->closeBridge()V

    :goto_60
    return-void
.end method

.method private static downmix([B[BI)V
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_a

    const/16 p2, 0x780

    invoke-static {p0, v0, p1, v0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    :cond_a
    sget-boolean p2, Lcn/workbuddy/r1client/AudioCapture;->halTakeCh0:Z

    const/16 v2, 0x3c0

    if-eqz p2, :cond_24

    :goto_10
    if-ge v0, v2, :cond_23

    mul-int/lit8 p2, v0, 0x2

    mul-int/lit8 v3, v0, 0x4

    aget-byte v4, p0, v3

    aput-byte v4, p1, p2

    add-int/2addr p2, v1

    add-int/2addr v3, v1

    aget-byte v3, p0, v3

    aput-byte v3, p1, p2

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_23
    return-void

    :cond_24
    :goto_24
    if-ge v0, v2, :cond_57

    mul-int/lit8 p2, v0, 0x4

    aget-byte v3, p0, p2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, p2, 0x1

    aget-byte v4, p0, v4

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    int-to-short v3, v3

    add-int/lit8 v4, p2, 0x2

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 p2, p2, 0x3

    aget-byte p2, p0, p2

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p2, v4

    int-to-short p2, p2

    add-int/2addr v3, p2

    shr-int/lit8 p2, v3, 0x1

    mul-int/lit8 v3, v0, 0x2

    and-int/lit16 v4, p2, 0xff

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    add-int/2addr v3, v1

    shr-int/lit8 p2, p2, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    :cond_57
    return-void
.end method

.method private loop()V
    .registers 61

    move-object/from16 v1, p0

    iget-object v0, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeIn:Ljava/io/InputStream;

    if-eqz v0, :cond_8

    const/4 v4, 0x1

    goto :goto_9

    :cond_8
    const/4 v4, 0x0

    :goto_9
    const-wide/16 v5, -0x1

    if-nez v4, :cond_19

    iget-wide v7, v1, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    cmp-long v0, v7, v5

    if-nez v0, :cond_19

    iget-boolean v0, v1, Lcn/workbuddy/r1client/AudioCapture;->tapEnabled:Z

    if-eqz v0, :cond_19

    const/4 v7, 0x1

    goto :goto_1a

    :cond_19
    const/4 v7, 0x0

    :goto_1a
    iget-wide v8, v1, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    iget-object v10, v1, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    cmp-long v0, v8, v5

    if-eqz v0, :cond_26

    if-eqz v10, :cond_26

    const/4 v11, 0x1

    goto :goto_27

    :cond_26
    const/4 v11, 0x0

    :goto_27
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    sput-wide v12, Lcn/workbuddy/r1client/AudioCapture;->lastLoopFrameMs:J

    const/16 v12, 0x780

    if-nez v11, :cond_37

    if-eqz v7, :cond_34

    goto :goto_37

    :cond_34
    const/16 v13, 0x780

    goto :goto_3b

    :cond_37
    :goto_37
    const/16 v0, 0xf00

    const/16 v13, 0xf00

    :goto_3b
    new-array v14, v13, [B

    const/16 v0, 0x960

    if-eqz v4, :cond_44

    :cond_41
    :goto_41
    const/16 v15, 0x960

    goto :goto_4b

    :cond_44
    if-nez v11, :cond_41

    if-eqz v7, :cond_49

    goto :goto_41

    :cond_49
    const/16 v15, 0x780

    :goto_4b
    new-array v5, v15, [B

    new-array v6, v12, [B

    new-array v12, v13, [B

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v16

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcn/workbuddy/r1client/AudioCapture;->uniPaceStartMs:J

    iput-wide v2, v1, Lcn/workbuddy/r1client/AudioCapture;->uniPaceBytes:J

    move-wide/from16 v20, v2

    move-wide/from16 v22, v20

    move-wide/from16 v24, v22

    move-wide/from16 v26, v24

    move-wide/from16 v28, v26

    move-wide/from16 v31, v28

    move-wide/from16 v33, v31

    move-wide/from16 v35, v33

    move-wide/from16 v37, v35

    move-wide/from16 v39, v37

    const/4 v0, 0x0

    const/16 v30, 0x0

    :goto_72
    iget-boolean v2, v1, Lcn/workbuddy/r1client/AudioCapture;->running:Z

    const-string v3, "R1CLIENT"

    if-eqz v2, :cond_4c3

    const-string v2, " bytes="

    const-wide/16 v43, 0x1388

    move/from16 v45, v4

    if-eqz v4, :cond_116

    invoke-direct {v1, v5}, Lcn/workbuddy/r1client/AudioCapture;->bridgeRead([B)I

    move-result v4

    if-gtz v4, :cond_89

    move/from16 v4, v45

    goto :goto_72

    :cond_89
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v46

    sput-wide v46, Lcn/workbuddy/r1client/AudioCapture;->lastLoopFrameMs:J

    const-wide/16 v41, 0x0

    cmp-long v46, v20, v41

    if-nez v46, :cond_97

    sget-wide v20, Lcn/workbuddy/r1client/AudioCapture;->lastLoopFrameMs:J

    :cond_97
    move-object/from16 v46, v12

    div-int/lit8 v12, v4, 0x20

    move/from16 v47, v13

    int-to-long v12, v12

    add-long v26, v26, v12

    sget-wide v48, Lcn/workbuddy/r1client/AudioCapture;->lastLoopFrameMs:J

    sub-long v48, v48, v20

    move-wide/from16 v50, v8

    sub-long v8, v26, v48

    const-wide/16 v48, 0x5dc

    cmp-long v52, v8, v48

    if-lez v52, :cond_10a

    sub-long v26, v26, v12

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    sub-long v48, v12, v28

    cmp-long v2, v48, v43

    if-lez v2, :cond_100

    new-instance v2, Ljava/lang/StringBuilder;

    move-wide/from16 v48, v12

    const-string v12, "bridge backlog "

    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, "ms -> drop "

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v52, v6

    const-string v6, "B"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    move/from16 v4, v45

    move-object/from16 v12, v46

    move/from16 v13, v47

    move-wide/from16 v28, v48

    move-wide/from16 v8, v50

    goto/16 :goto_2a1

    :cond_100
    move/from16 v4, v45

    move-object/from16 v12, v46

    move/from16 v13, v47

    move-wide/from16 v8, v50

    goto/16 :goto_72

    :cond_10a
    move-object/from16 v52, v6

    move v6, v4

    move-wide/from16 v48, v22

    move-wide/from16 v8, v50

    move v4, v0

    move/from16 v22, v7

    goto/16 :goto_281

    :cond_116
    move-object/from16 v52, v6

    move-wide/from16 v50, v8

    move-object/from16 v46, v12

    move/from16 v47, v13

    if-eqz v7, :cond_210

    invoke-static {v5}, Lcn/workbuddy/r1client/UscTap;->poll([B)I

    move-result v4

    if-gtz v4, :cond_1fa

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    sub-long v12, v8, v24

    cmp-long v4, v12, v43

    if-lez v4, :cond_1a3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "usctap idle: blocks="

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v12, v22

    invoke-virtual {v4, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " fedBytes="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v22, v7

    sget-wide v6, Lcn/workbuddy/r1client/UscTap;->fedBytes:J

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " depth="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/UscTap;->depth()I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " lastFeedAgoMs="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v6, Lcn/workbuddy/r1client/UscTap;->lastFeedMs:J

    const-wide/16 v23, 0x0

    cmp-long v25, v6, v23

    if-nez v25, :cond_16a

    const-wide/16 v6, -0x1

    goto :goto_16e

    :cond_16a
    sget-wide v6, Lcn/workbuddy/r1client/UscTap;->lastFeedMs:J

    sub-long v6, v8, v6

    :goto_16e
    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "usctap idle: fedBytes="

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v6, Lcn/workbuddy/r1client/UscTap;->fedBytes:J

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v6, Lcn/workbuddy/r1client/UscTap;->lastFeedMs:J

    const-wide/16 v23, 0x0

    cmp-long v2, v6, v23

    if-nez v2, :cond_192

    const-wide/16 v6, -0x1

    goto :goto_196

    :cond_192
    sget-wide v6, Lcn/workbuddy/r1client/UscTap;->lastFeedMs:J

    sub-long v6, v8, v6

    :goto_196
    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    move-wide/from16 v24, v8

    goto :goto_1a7

    :cond_1a3
    move-wide/from16 v12, v22

    move/from16 v22, v7

    :goto_1a7
    sget-wide v6, Lcn/workbuddy/r1client/UscTap;->lastFeedMs:J

    const-wide/16 v41, 0x0

    cmp-long v2, v6, v41

    if-eqz v2, :cond_1e3

    sget-wide v6, Lcn/workbuddy/r1client/UscTap;->lastFeedMs:J

    sub-long v6, v8, v6

    const-wide/16 v43, 0xbb8

    cmp-long v2, v6, v43

    if-lez v2, :cond_1e3

    iget-wide v6, v1, Lcn/workbuddy/r1client/AudioCapture;->lastAsrReenterMs:J

    sub-long v6, v8, v6

    cmp-long v2, v6, v43

    if-lez v2, :cond_1e3

    iput-wide v8, v1, Lcn/workbuddy/r1client/AudioCapture;->lastAsrReenterMs:J

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "usctap stalled "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v6, Lcn/workbuddy/r1client/UscTap;->lastFeedMs:J

    sub-long/2addr v8, v6

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "ms -> re-enterASR (reopen USC mic)"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-static {v2}, Lcn/workbuddy/r1client/UscTap;->enterAsr(Ljava/lang/Object;)Z

    :cond_1e3
    const-wide/16 v2, 0x4

    :try_start_1e5
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1e8
    .catch Ljava/lang/InterruptedException; {:try_start_1e5 .. :try_end_1e8} :catch_1e9

    goto :goto_1ea

    :catch_1e9
    nop

    :goto_1ea
    move/from16 v7, v22

    move/from16 v4, v45

    move-wide/from16 v8, v50

    move-object/from16 v6, v52

    move-wide/from16 v22, v12

    move-object/from16 v12, v46

    move/from16 v13, v47

    goto/16 :goto_72

    :cond_1fa
    move-wide/from16 v12, v22

    move/from16 v22, v7

    add-int/lit8 v0, v0, 0x1

    int-to-long v6, v4

    add-long/2addr v6, v12

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    sput-wide v8, Lcn/workbuddy/r1client/AudioCapture;->lastLoopFrameMs:J

    move-wide/from16 v48, v6

    move-wide/from16 v8, v50

    :cond_20c
    :goto_20c
    move v6, v4

    move v4, v0

    goto/16 :goto_281

    :cond_210
    move-wide/from16 v12, v22

    move/from16 v22, v7

    if-eqz v11, :cond_275

    :try_start_216
    sget v4, Lcn/workbuddy/r1client/AudioCapture;->uniPaceRate:I

    if-lez v4, :cond_259

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iget-wide v8, v1, Lcn/workbuddy/r1client/AudioCapture;->uniPaceStartMs:J

    move-wide/from16 v48, v12

    const-wide/16 v12, 0x0

    cmp-long v4, v8, v12

    if-nez v4, :cond_22c

    iput-wide v6, v1, Lcn/workbuddy/r1client/AudioCapture;->uniPaceStartMs:J

    iput-wide v12, v1, Lcn/workbuddy/r1client/AudioCapture;->uniPaceBytes:J

    :cond_22c
    iget-wide v8, v1, Lcn/workbuddy/r1client/AudioCapture;->uniPaceStartMs:J

    sub-long/2addr v6, v8

    sget v4, Lcn/workbuddy/r1client/AudioCapture;->uniPaceRate:I

    int-to-long v8, v4

    mul-long v6, v6, v8

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    iget-wide v12, v1, Lcn/workbuddy/r1client/AudioCapture;->uniPaceBytes:J

    sub-long/2addr v6, v12

    add-int/lit16 v4, v15, 0x4b0

    int-to-long v12, v4

    cmp-long v4, v6, v12

    if-gez v4, :cond_25b

    sub-long/2addr v12, v6

    mul-long v12, v12, v8

    sget v4, Lcn/workbuddy/r1client/AudioCapture;->uniPaceRate:I

    int-to-long v6, v4

    div-long/2addr v12, v6
    :try_end_248
    .catchall {:try_start_216 .. :try_end_248} :catchall_4b6

    const-wide/16 v6, 0x28

    cmp-long v4, v12, v6

    if-lez v4, :cond_24f

    move-wide v12, v6

    :cond_24f
    const-wide/16 v6, 0x0

    cmp-long v4, v12, v6

    if-lez v4, :cond_25b

    :try_start_255
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V
    :try_end_258
    .catch Ljava/lang/InterruptedException; {:try_start_255 .. :try_end_258} :catch_25b
    .catchall {:try_start_255 .. :try_end_258} :catchall_4b6

    goto :goto_25b

    :cond_259
    move-wide/from16 v48, v12

    :catch_25b
    :cond_25b
    :goto_25b
    :try_start_25b
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    move-wide/from16 v8, v50

    invoke-virtual {v10, v8, v9, v5, v15}, Lcom/unisound/jni/Uni4micHalJNI;->readData(J[BI)I

    move-result v4

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v12

    sub-long/2addr v12, v6

    add-long v39, v12, v39

    if-lez v4, :cond_20c

    iget-wide v6, v1, Lcn/workbuddy/r1client/AudioCapture;->uniPaceBytes:J

    int-to-long v12, v4

    add-long/2addr v6, v12

    iput-wide v6, v1, Lcn/workbuddy/r1client/AudioCapture;->uniPaceBytes:J

    goto :goto_20c

    :cond_275
    move-wide/from16 v48, v12

    move-wide/from16 v8, v50

    iget-object v4, v1, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v15}, Landroid/media/AudioRecord;->read([BII)I

    move-result v4
    :try_end_280
    .catchall {:try_start_25b .. :try_end_280} :catchall_4b6

    goto :goto_20c

    :goto_281
    const-wide/16 v12, 0x1

    if-gtz v6, :cond_2a5

    if-eqz v11, :cond_296

    iget-wide v2, v1, Lcn/workbuddy/r1client/AudioCapture;->uniIdleReads:J

    add-long/2addr v2, v12

    iput-wide v2, v1, Lcn/workbuddy/r1client/AudioCapture;->uniIdleReads:J

    sget v0, Lcn/workbuddy/r1client/AudioCapture;->uniIdleBackoffMs:I

    if-lez v0, :cond_296

    int-to-long v2, v0

    :try_start_291
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_294
    .catch Ljava/lang/InterruptedException; {:try_start_291 .. :try_end_294} :catch_295

    goto :goto_296

    :catch_295
    nop

    :cond_296
    :goto_296
    move v0, v4

    move/from16 v7, v22

    move/from16 v4, v45

    move-object/from16 v12, v46

    move/from16 v13, v47

    move-wide/from16 v22, v48

    :goto_2a1
    move-object/from16 v6, v52

    goto/16 :goto_72

    :cond_2a5
    move-wide/from16 v50, v8

    if-eqz v11, :cond_2b4

    iget-wide v7, v1, Lcn/workbuddy/r1client/AudioCapture;->uniReads:J

    add-long/2addr v7, v12

    iput-wide v7, v1, Lcn/workbuddy/r1client/AudioCapture;->uniReads:J

    iget-wide v7, v1, Lcn/workbuddy/r1client/AudioCapture;->uniBytes:J

    int-to-long v12, v6

    add-long/2addr v7, v12

    iput-wide v7, v1, Lcn/workbuddy/r1client/AudioCapture;->uniBytes:J

    :cond_2b4
    move/from16 v7, v30

    move-wide/from16 v8, v39

    const/4 v0, 0x0

    :goto_2b9
    if-ge v0, v6, :cond_49c

    sub-int v13, v47, v7

    sub-int v12, v6, v0

    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-static {v5, v0, v14, v7, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v7, v12

    add-int/2addr v12, v0

    move/from16 v13, v47

    if-ne v7, v13, :cond_46c

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v39

    if-nez v11, :cond_2d9

    if-eqz v22, :cond_2d5

    goto :goto_2d9

    :cond_2d5
    move-object/from16 v7, v52

    const/4 v0, 0x1

    goto :goto_2dc

    :cond_2d9
    :goto_2d9
    const/4 v0, 0x2

    move-object/from16 v7, v52

    :goto_2dc
    invoke-static {v14, v7, v0}, Lcn/workbuddy/r1client/AudioCapture;->downmix([B[BI)V

    invoke-static {v7}, Lcn/workbuddy/r1client/AudioCapture;->rawRms([B)I

    move-result v0

    iput v0, v1, Lcn/workbuddy/r1client/AudioCapture;->lastRawRms:I

    sget-boolean v0, Lcn/workbuddy/r1client/AudioCapture;->alcEnabled:Z

    if-eqz v0, :cond_2f0

    invoke-direct {v1, v7}, Lcn/workbuddy/r1client/AudioCapture;->applyAlc([B)V

    move/from16 v23, v4

    const/4 v4, 0x1

    goto :goto_2fc

    :cond_2f0
    sget v0, Lcn/workbuddy/r1client/AudioCapture;->uplinkGain:I

    move/from16 v23, v4

    const/4 v4, 0x1

    if-le v0, v4, :cond_2fc

    sget v0, Lcn/workbuddy/r1client/AudioCapture;->uplinkGain:I

    invoke-static {v7, v0}, Lcn/workbuddy/r1client/AudioCapture;->applyGain([BI)V

    :cond_2fc
    :goto_2fc
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v52

    invoke-direct {v1, v7}, Lcn/workbuddy/r1client/AudioCapture;->telemetry([B)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v54

    if-eqz v11, :cond_318

    sub-long v56, v52, v39

    add-long v56, v56, v31

    sub-long v30, v54, v52

    add-long v30, v30, v33

    move-object/from16 v18, v5

    move-wide/from16 v58, v30

    move-wide/from16 v4, v56

    goto :goto_31e

    :cond_318
    move-object/from16 v18, v5

    move-wide/from16 v4, v31

    move-wide/from16 v58, v33

    :goto_31e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v31

    sput-wide v31, Lcn/workbuddy/r1client/AudioCapture;->lastLoopFrameMs:J

    move/from16 v47, v6

    move-object/from16 v19, v10

    move-object/from16 v10, v46

    const/4 v6, 0x0

    invoke-static {v14, v6, v10, v6, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-direct {v1, v7}, Lcn/workbuddy/r1client/AudioCapture;->pushPreroll([B)V

    iget-object v0, v1, Lcn/workbuddy/r1client/AudioCapture;->listener:Lcn/workbuddy/r1client/AudioCapture$FrameListener;

    if-eqz v0, :cond_342

    const/16 v6, 0x780

    :try_start_337
    invoke-interface {v0, v7, v6, v10}, Lcn/workbuddy/r1client/AudioCapture$FrameListener;->onFrame([BI[B)V
    :try_end_33a
    .catchall {:try_start_337 .. :try_end_33a} :catchall_33b

    goto :goto_342

    :catchall_33b
    move-exception v0

    move-object v6, v0

    const-string v0, "frame listener threw"

    invoke-static {v3, v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_342
    :goto_342
    if-eqz v11, :cond_351

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v31

    sub-long v31, v31, v54

    add-long v31, v31, v35

    move-object/from16 v52, v7

    move-wide/from16 v6, v31

    goto :goto_355

    :cond_351
    move-object/from16 v52, v7

    move-wide/from16 v6, v35

    :goto_355
    if-eqz v11, :cond_450

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v31

    sub-long v31, v31, v39

    move/from16 v39, v12

    move/from16 v40, v13

    add-long v12, v31, v37

    move-object/from16 v53, v14

    move/from16 v54, v15

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    move-object/from16 v56, v10

    move/from16 v55, v11

    iget-wide v10, v1, Lcn/workbuddy/r1client/AudioCapture;->lastUniStatMs:J

    sub-long v10, v14, v10

    cmp-long v0, v10, v43

    if-ltz v0, :cond_447

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    move-wide/from16 v31, v14

    sub-long v14, v10, v16

    long-to-double v14, v14

    const-wide v16, 0x412e848000000000L    # 1000000.0

    div-double v14, v14, v16

    long-to-double v8, v8

    div-double v8, v8, v16

    long-to-double v12, v12

    div-double v12, v12, v16

    new-instance v0, Ljava/lang/StringBuilder;

    move-wide/from16 v33, v10

    const-string v10, "uniIO(5s): reads="

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v10, v1, Lcn/workbuddy/r1client/AudioCapture;->uniReads:J

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, " idle="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v10, v1, Lcn/workbuddy/r1client/AudioCapture;->uniIdleReads:J

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v10, v1, Lcn/workbuddy/r1client/AudioCapture;->uniBytes:J

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, " pace="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v10, Lcn/workbuddy/r1client/AudioCapture;->uniPaceRate:I

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "B/s | readMs="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, "/"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, " workMs="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, " (r"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-double/2addr v8, v14

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    mul-double v8, v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, "%/w"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-double/2addr v12, v14

    mul-double v12, v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, "%) | down="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    long-to-double v4, v4

    div-double v4, v4, v16

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " tel="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v10, v58

    long-to-double v4, v10

    div-double v4, v4, v16

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " feed="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    long-to-double v4, v6

    div-double v4, v4, v16

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-wide/from16 v4, v31

    iput-wide v4, v1, Lcn/workbuddy/r1client/AudioCapture;->lastUniStatMs:J

    const-wide/16 v14, 0x0

    iput-wide v14, v1, Lcn/workbuddy/r1client/AudioCapture;->uniReads:J

    iput-wide v14, v1, Lcn/workbuddy/r1client/AudioCapture;->uniIdleReads:J

    iput-wide v14, v1, Lcn/workbuddy/r1client/AudioCapture;->uniBytes:J

    move-wide v6, v14

    move-wide v8, v6

    move-wide v10, v8

    move-wide/from16 v37, v10

    move-wide/from16 v41, v37

    move-wide/from16 v16, v33

    goto :goto_462

    :cond_447
    move-wide/from16 v10, v58

    const-wide/16 v14, 0x0

    move-wide/from16 v41, v4

    move-wide/from16 v37, v12

    goto :goto_462

    :cond_450
    move-object/from16 v56, v10

    move/from16 v55, v11

    move/from16 v39, v12

    move/from16 v40, v13

    move-object/from16 v53, v14

    move/from16 v54, v15

    move-wide/from16 v10, v58

    const-wide/16 v14, 0x0

    move-wide/from16 v41, v4

    :goto_462
    move-wide/from16 v35, v6

    move-wide/from16 v33, v10

    move-wide/from16 v31, v41

    move-object/from16 v4, v52

    const/4 v7, 0x0

    goto :goto_484

    :cond_46c
    move/from16 v23, v4

    move-object/from16 v18, v5

    move/from16 v47, v6

    move-object/from16 v19, v10

    move/from16 v55, v11

    move/from16 v39, v12

    move/from16 v40, v13

    move-object/from16 v53, v14

    move/from16 v54, v15

    move-object/from16 v56, v46

    move-object/from16 v4, v52

    const-wide/16 v14, 0x0

    :goto_484
    move-object/from16 v52, v4

    move-object/from16 v5, v18

    move-object/from16 v10, v19

    move/from16 v4, v23

    move/from16 v0, v39

    move/from16 v6, v47

    move-object/from16 v14, v53

    move/from16 v15, v54

    move/from16 v11, v55

    move-object/from16 v46, v56

    move/from16 v47, v40

    goto/16 :goto_2b9

    :cond_49c
    move/from16 v23, v4

    move-object/from16 v56, v46

    move/from16 v30, v7

    move-wide/from16 v39, v8

    move/from16 v7, v22

    move/from16 v0, v23

    move/from16 v4, v45

    move/from16 v13, v47

    move-wide/from16 v22, v48

    move-wide/from16 v8, v50

    move-object/from16 v6, v52

    move-object/from16 v12, v56

    goto/16 :goto_72

    :catchall_4b6
    move-exception v0

    move/from16 v55, v11

    if-eqz v55, :cond_4be

    const-string v2, "uni4mic readData threw"

    goto :goto_4c0

    :cond_4be
    const-string v2, "AudioRecord.read threw"

    :goto_4c0
    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4c3
    const-string v0, "AudioCapture loop exit"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private pushPreroll([B)V
    .registers 6

    iget-object v0, p0, Lcn/workbuddy/r1client/AudioCapture;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcn/workbuddy/r1client/AudioCapture;->preroll:[[B

    iget v2, p0, Lcn/workbuddy/r1client/AudioCapture;->prerollIdx:I

    aget-object v1, v1, v2

    const/16 v2, 0x780

    const/4 v3, 0x0

    invoke-static {p1, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lcn/workbuddy/r1client/AudioCapture;->prerollIdx:I

    add-int/lit8 p1, p1, 0x1

    const/16 v1, 0xa

    rem-int/2addr p1, v1

    iput p1, p0, Lcn/workbuddy/r1client/AudioCapture;->prerollIdx:I

    iget p1, p0, Lcn/workbuddy/r1client/AudioCapture;->prerollCount:I

    if-ge p1, v1, :cond_20

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcn/workbuddy/r1client/AudioCapture;->prerollCount:I

    :cond_20
    monitor-exit v0

    return-void

    :catchall_22
    move-exception p1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw p1
.end method

.method private static rawRms([B)I
    .registers 6

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_3
    const/16 v3, 0x3c0

    if-ge v2, v3, :cond_1c

    mul-int/lit8 v3, v2, 0x2

    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v3, v3, 0x1

    aget-byte v3, p0, v3

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v3, v4

    int-to-short v3, v3

    int-to-long v3, v3

    mul-long v3, v3, v3

    add-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_1c
    long-to-double v0, v0

    const-wide/high16 v2, 0x408e000000000000L    # 960.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-int p0, v0

    return p0
.end method

.method private static sleepQuiet(J)V
    .registers 2

    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method

.method private startSessionKeepAlive()V
    .registers 23

    move-object/from16 v1, p0

    const-string v2, "R1CLIENT"

    const-string v0, "session-bind ON ("

    const-string v3, "session="

    const-string v4, "session keep-alive AudioTrack init failed state="

    iget-object v5, v1, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    if-eqz v5, :cond_13

    invoke-virtual {v5}, Landroid/media/AudioRecord;->getAudioSessionId()I

    move-result v5

    goto :goto_14

    :cond_13
    const/4 v5, 0x0

    :goto_14
    const/16 v6, 0x640

    const/16 v7, 0x800

    const/4 v14, 0x0

    :try_start_19
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v20

    if-eqz v5, :cond_2f

    new-instance v15, Landroid/media/AudioTrack;

    const/4 v7, 0x3

    const/16 v8, 0x3e80

    const/4 v9, 0x4

    const/4 v10, 0x2

    const/4 v12, 0x1

    move-object v6, v15

    move/from16 v11, v20

    move v13, v5

    invoke-direct/range {v6 .. v13}, Landroid/media/AudioTrack;-><init>(IIIIIII)V

    goto :goto_40

    :cond_2f
    new-instance v6, Landroid/media/AudioTrack;

    const/16 v16, 0x3

    const/16 v17, 0x3e80

    const/16 v18, 0x4

    const/16 v19, 0x2

    const/16 v21, 0x1

    move-object v15, v6

    invoke-direct/range {v15 .. v21}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    move-object v15, v6

    :goto_40
    iput-object v15, v1, Lcn/workbuddy/r1client/AudioCapture;->keepAlive:Landroid/media/AudioTrack;

    invoke-virtual {v15}, Landroid/media/AudioTrack;->getState()I

    move-result v6

    const/4 v7, 0x1

    if-eq v6, v7, :cond_6e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcn/workbuddy/r1client/AudioCapture;->keepAlive:Landroid/media/AudioTrack;

    invoke-virtual {v3}, Landroid/media/AudioTrack;->getState()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " session="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_66
    .catchall {:try_start_19 .. :try_end_66} :catchall_c5

    :try_start_66
    iget-object v0, v1, Lcn/workbuddy/r1client/AudioCapture;->keepAlive:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V
    :try_end_6b
    .catchall {:try_start_66 .. :try_end_6b} :catchall_6b

    :catchall_6b
    :try_start_6b
    iput-object v14, v1, Lcn/workbuddy/r1client/AudioCapture;->keepAlive:Landroid/media/AudioTrack;

    return-void

    :cond_6e
    iget-object v4, v1, Lcn/workbuddy/r1client/AudioCapture;->keepAlive:Landroid/media/AudioTrack;

    invoke-virtual {v4}, Landroid/media/AudioTrack;->play()V

    iget-object v4, v1, Lcn/workbuddy/r1client/AudioCapture;->keepAlive:Landroid/media/AudioTrack;

    new-instance v6, Ljava/lang/Thread;

    new-instance v8, Lcn/workbuddy/r1client/AudioCapture$2;

    invoke-direct {v8, v1, v4}, Lcn/workbuddy/r1client/AudioCapture$2;-><init>(Lcn/workbuddy/r1client/AudioCapture;Landroid/media/AudioTrack;)V

    const-string v4, "R1SessionKeepAlive"

    invoke-direct {v6, v8, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v6, v1, Lcn/workbuddy/r1client/AudioCapture;->keepAliveThread:Ljava/lang/Thread;

    invoke-virtual {v6, v7}, Ljava/lang/Thread;->setDaemon(Z)V

    iget-object v4, v1, Lcn/workbuddy/r1client/AudioCapture;->keepAliveThread:Ljava/lang/Thread;

    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    if-eqz v5, :cond_9a

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_9c

    :cond_9a
    const-string v3, "tap-mode(no record, standalone track)"

    :goto_9c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ") keep-alive playback started -> keep HAL input powered"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") keep-alive playback started"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_c4
    .catchall {:try_start_6b .. :try_end_c4} :catchall_c5

    goto :goto_cd

    :catchall_c5
    move-exception v0

    const-string v3, "session keep-alive setup threw"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iput-object v14, v1, Lcn/workbuddy/r1client/AudioCapture;->keepAlive:Landroid/media/AudioTrack;

    :goto_cd
    return-void
.end method

.method private startUni4mic()V
    .registers 13

    const-string v0, "R1CLIENT"

    const-string v1, "uni4mic startRecorder failed ("

    const-string v2, "uni4mic startRecorder -> "

    const-string v3, "uni4mic openAudioIn(2) -> handle="

    const-string v4, "uni4mic board="

    const-string v5, "uni4mic init failed ("

    const-string v6, "uni4mic init(1) -> "

    const-wide/16 v7, -0x1

    const/4 v9, 0x0

    :try_start_11
    invoke-static {}, Lcom/unisound/jni/Uni4micHalJNI;->getInstance()Lcom/unisound/jni/Uni4micHalJNI;

    move-result-object v10

    iput-object v10, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    invoke-virtual {v10}, Lcom/unisound/jni/Uni4micHalJNI;->init()I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v10, :cond_43

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") -> fallback AudioRecord"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iput-object v9, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;
    :try_end_42
    .catchall {:try_start_11 .. :try_end_42} :catchall_108

    return-void

    :cond_43
    :try_start_43
    iget-object v5, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    invoke-virtual {v5}, Lcom/unisound/jni/Uni4micHalJNI;->get4MicBoardVersion()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcn/workbuddy/r1client/AudioCapture;->uniBoardVer:Ljava/lang/String;
    :try_end_4b
    .catchall {:try_start_43 .. :try_end_4b} :catchall_4b

    :catchall_4b
    :try_start_4b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcn/workbuddy/r1client/AudioCapture;->uniBoardVer:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " dbg="

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Lcom/unisound/jni/Uni4micHalJNI;->set4MicDebugMode(I)I

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " closeAlgo="

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Lcom/unisound/jni/Uni4micHalJNI;->close4MicAlgorithm(I)I

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " wakeUp="

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    invoke-virtual {v4, v6}, Lcom/unisound/jni/Uni4micHalJNI;->set4MicWakeUpStatus(I)I

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v4, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Lcom/unisound/jni/Uni4micHalJNI;->openAudioIn(I)J

    move-result-wide v4

    iput-wide v4, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " (0x"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    invoke-static {v5, v6}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-wide v3, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    const-wide/16 v5, 0x0

    cmp-long v10, v3, v5

    if-nez v10, :cond_cc

    const-string v1, "uni4mic openAudioIn returned NULL -> fallback AudioRecord"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    invoke-virtual {v1}, Lcom/unisound/jni/Uni4micHalJNI;->release()I

    iput-object v9, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    iput-wide v7, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    return-void

    :cond_cc
    iget-object v5, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    invoke-virtual {v5, v3, v4}, Lcom/unisound/jni/Uni4micHalJNI;->startRecorder(J)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v3, :cond_112

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") -> fallback"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f7
    .catchall {:try_start_4b .. :try_end_f7} :catchall_108

    :try_start_f7
    iget-object v1, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    iget-wide v2, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    invoke-virtual {v1, v2, v3}, Lcom/unisound/jni/Uni4micHalJNI;->closeAudioIn(J)I
    :try_end_fe
    .catchall {:try_start_f7 .. :try_end_fe} :catchall_fe

    :catchall_fe
    :try_start_fe
    iget-object v1, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    invoke-virtual {v1}, Lcom/unisound/jni/Uni4micHalJNI;->release()I

    iput-object v9, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    iput-wide v7, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J
    :try_end_107
    .catchall {:try_start_fe .. :try_end_107} :catchall_108

    goto :goto_112

    :catchall_108
    move-exception v1

    const-string v2, "uni4mic start threw -> fallback AudioRecord"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iput-wide v7, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    iput-object v9, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    :cond_112
    :goto_112
    return-void
.end method

.method private stopSessionKeepAlive()V
    .registers 6

    iget-object v0, p0, Lcn/workbuddy/r1client/AudioCapture;->keepAlive:Landroid/media/AudioTrack;

    const/4 v1, 0x0

    iput-object v1, p0, Lcn/workbuddy/r1client/AudioCapture;->keepAlive:Landroid/media/AudioTrack;

    iget-object v2, p0, Lcn/workbuddy/r1client/AudioCapture;->keepAliveThread:Ljava/lang/Thread;

    if-eqz v2, :cond_10

    const-wide/16 v3, 0x12c

    :try_start_b
    invoke-virtual {v2, v3, v4}, Ljava/lang/Thread;->join(J)V
    :try_end_e
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_e} :catch_e

    :catch_e
    iput-object v1, p0, Lcn/workbuddy/r1client/AudioCapture;->keepAliveThread:Ljava/lang/Thread;

    :cond_10
    if-eqz v0, :cond_18

    :try_start_12
    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_15

    :catchall_15
    :try_start_15
    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_18

    :catchall_18
    :cond_18
    return-void
.end method

.method private stopUni4mic()V
    .registers 10

    const-string v0, "uni4mic stopRecorder -> "

    const-string v1, "uni4mic release -> "

    iget-object v2, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    iget-wide v3, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    const-wide/16 v5, -0x1

    iput-wide v5, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    const/4 v7, 0x0

    iput-object v7, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHal:Lcom/unisound/jni/Uni4micHalJNI;

    if-nez v2, :cond_12

    return-void

    :cond_12
    const-string v7, "R1CLIENT"

    cmp-long v8, v3, v5

    if-eqz v8, :cond_37

    :try_start_18
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Lcom/unisound/jni/Uni4micHalJNI;->stopRecorder(J)I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", closeAudioIn -> "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3, v4}, Lcom/unisound/jni/Uni4micHalJNI;->closeAudioIn(J)I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/unisound/jni/Uni4micHalJNI;->release()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4a
    .catchall {:try_start_18 .. :try_end_4a} :catchall_4b

    goto :goto_51

    :catchall_4b
    move-exception v0

    const-string v1, "uni4mic stop threw"

    invoke-static {v7, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_51
    return-void
.end method

.method private telemetry([B)V
    .registers 15

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    const/16 v2, 0x3c0

    const/4 v3, 0x1

    if-ge v1, v2, :cond_2a

    mul-int/lit8 v2, v1, 0x2

    aget-byte v4, p1, v2

    and-int/lit16 v4, v4, 0xff

    add-int/2addr v2, v3

    aget-byte v2, p1, v2

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v4

    int-to-short v2, v2

    if-gez v2, :cond_18

    neg-int v3, v2

    goto :goto_19

    :cond_18
    move v3, v2

    :goto_19
    iget-wide v4, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSumsq:J

    int-to-long v6, v2

    mul-long v6, v6, v6

    add-long/2addr v6, v4

    iput-wide v6, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSumsq:J

    iget v2, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSecPeak:I

    if-le v3, v2, :cond_27

    iput v3, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSecPeak:I

    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2a
    iget p1, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSamples:I

    add-int/2addr p1, v2

    iput p1, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSamples:I

    iget v1, p0, Lcn/workbuddy/r1client/AudioCapture;->telemFrames:I

    add-int/2addr v1, v3

    iput v1, p0, Lcn/workbuddy/r1client/AudioCapture;->telemFrames:I

    const/16 v2, 0x10

    if-ge v1, v2, :cond_39

    return-void

    :cond_39
    iget-wide v1, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSumsq:J

    long-to-double v1, v1

    int-to-double v4, p1

    div-double/2addr v1, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    iget-object p1, p0, Lcn/workbuddy/r1client/AudioCapture;->telemRms:[D

    iget v4, p0, Lcn/workbuddy/r1client/AudioCapture;->telemIdx:I

    aput-wide v1, p1, v4

    iget-object p1, p0, Lcn/workbuddy/r1client/AudioCapture;->telemPeak:[I

    iget v1, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSecPeak:I

    aput v1, p1, v4

    add-int/2addr v4, v3

    const/16 p1, 0x1e

    rem-int/2addr v4, p1

    iput v4, p0, Lcn/workbuddy/r1client/AudioCapture;->telemIdx:I

    iget v1, p0, Lcn/workbuddy/r1client/AudioCapture;->telemCount:I

    if-ge v1, p1, :cond_5b

    add-int/2addr v1, v3

    iput v1, p0, Lcn/workbuddy/r1client/AudioCapture;->telemCount:I

    :cond_5b
    iput v0, p0, Lcn/workbuddy/r1client/AudioCapture;->telemFrames:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSumsq:J

    iput v0, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSamples:I

    iput v0, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSecPeak:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v4, p0, Lcn/workbuddy/r1client/AudioCapture;->lastTelemLogMs:J

    sub-long v4, v1, v4

    const-wide/16 v6, 0x1388

    const-string v8, "R1CLIENT"

    const-wide/16 v9, 0x3e8

    cmp-long v11, v4, v6

    if-ltz v11, :cond_e5

    iput-wide v1, p0, Lcn/workbuddy/r1client/AudioCapture;->lastTelemLogMs:J

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "micTelem t="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, p0, Lcn/workbuddy/r1client/AudioCapture;->telemStartMs:J

    sub-long v5, v1, v5

    div-long/2addr v5, v9

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "s rms["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    :goto_8e
    iget v6, p0, Lcn/workbuddy/r1client/AudioCapture;->telemCount:I

    if-ge v5, v6, :cond_aa

    if-lez v5, :cond_99

    const/16 v6, 0x2c

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_99
    iget-object v6, p0, Lcn/workbuddy/r1client/AudioCapture;->telemRms:[D

    iget v7, p0, Lcn/workbuddy/r1client/AudioCapture;->telemIdx:I

    add-int/2addr v7, p1

    sub-int/2addr v7, v3

    sub-int/2addr v7, v5

    rem-int/2addr v7, p1

    aget-wide v11, v6, v7

    double-to-long v6, v11

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_8e

    :cond_aa
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_ac
    iget v7, p0, Lcn/workbuddy/r1client/AudioCapture;->telemCount:I

    if-ge v5, v7, :cond_ba

    iget-object v7, p0, Lcn/workbuddy/r1client/AudioCapture;->telemPeak:[I

    aget v7, v7, v5

    if-le v7, v6, :cond_b7

    move v6, v7

    :cond_b7
    add-int/lit8 v5, v5, 0x1

    goto :goto_ac

    :cond_ba
    const-string v5, "] peak="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-boolean v5, Lcn/workbuddy/r1client/AudioCapture;->alcEnabled:Z

    if-eqz v5, :cond_d7

    const-string v5, " alc="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcn/workbuddy/r1client/AudioCapture;->alcLast:D

    const-wide/high16 v11, 0x4059000000000000L    # 100.0

    mul-double v5, v5, v11

    double-to-int v5, v5

    int-to-double v5, v5

    div-double/2addr v5, v11

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    :cond_d7
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e5
    iget v4, p0, Lcn/workbuddy/r1client/AudioCapture;->telemCount:I

    if-lt v4, p1, :cond_13c

    iget-wide v4, p0, Lcn/workbuddy/r1client/AudioCapture;->lastSigLogMs:J

    sub-long v4, v1, v4

    const-wide/16 v6, 0x7530

    cmp-long v11, v4, v6

    if-ltz v11, :cond_13c

    const/4 v4, 0x0

    :goto_f4
    if-ge v4, p1, :cond_118

    iget-object v5, p0, Lcn/workbuddy/r1client/AudioCapture;->telemRms:[D

    aget-wide v6, v5, v4

    const-wide v11, 0x406f400000000000L    # 250.0

    cmpg-double v5, v6, v11

    if-ltz v5, :cond_119

    const-wide v11, 0x408c200000000000L    # 900.0

    cmpl-double v5, v6, v11

    if-gtz v5, :cond_119

    iget-object v5, p0, Lcn/workbuddy/r1client/AudioCapture;->telemPeak:[I

    aget v5, v5, v4

    const/16 v6, 0x1388

    if-lt v5, v6, :cond_115

    goto :goto_119

    :cond_115
    add-int/lit8 v4, v4, 0x1

    goto :goto_f4

    :cond_118
    const/4 v0, 0x1

    :cond_119
    :goto_119
    if-eqz v0, :cond_13c

    iput-wide v1, p0, Lcn/workbuddy/r1client/AudioCapture;->lastSigLogMs:J

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "NOISE-SIGNATURE t="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Lcn/workbuddy/r1client/AudioCapture;->telemStartMs:J

    sub-long/2addr v1, v3

    div-long/2addr v1, v9

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "s (30s flat rms 250-900, peak<5000) -> stream is dangling-noise"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const-string p1, "NOISE-SIGNATURE confirmed (30s flat) -- dangling noise stream"

    invoke-static {v8, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_13c
    return-void
.end method

.method private telemetryReset()V
    .registers 5

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSumsq:J

    const/4 v2, 0x0

    iput v2, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSecPeak:I

    iput v2, p0, Lcn/workbuddy/r1client/AudioCapture;->telemSamples:I

    iput v2, p0, Lcn/workbuddy/r1client/AudioCapture;->telemFrames:I

    iput v2, p0, Lcn/workbuddy/r1client/AudioCapture;->telemIdx:I

    iput v2, p0, Lcn/workbuddy/r1client/AudioCapture;->telemCount:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcn/workbuddy/r1client/AudioCapture;->telemStartMs:J

    iput-wide v0, p0, Lcn/workbuddy/r1client/AudioCapture;->lastTelemLogMs:J

    iput-wide v0, p0, Lcn/workbuddy/r1client/AudioCapture;->lastSigLogMs:J

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcn/workbuddy/r1client/AudioCapture;->alcGain:D

    iput-wide v0, p0, Lcn/workbuddy/r1client/AudioCapture;->alcLast:D

    return-void
.end method

.method private uniOpen()Z
    .registers 6

    iget-wide v0, p0, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method


# virtual methods
.method public drainPreroll()[B
    .registers 10

    iget-object v0, p0, Lcn/workbuddy/r1client/AudioCapture;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcn/workbuddy/r1client/AudioCapture;->prerollCount:I

    const/4 v2, 0x0

    if-nez v1, :cond_c

    new-array v1, v2, [B

    monitor-exit v0

    return-object v1

    :cond_c
    mul-int/lit16 v3, v1, 0x780

    new-array v3, v3, [B

    iget v4, p0, Lcn/workbuddy/r1client/AudioCapture;->prerollIdx:I

    sub-int/2addr v4, v1

    add-int/lit8 v4, v4, 0xa

    rem-int/lit8 v4, v4, 0xa

    const/4 v5, 0x0

    :goto_18
    if-ge v5, v1, :cond_2c

    iget-object v6, p0, Lcn/workbuddy/r1client/AudioCapture;->preroll:[[B

    add-int v7, v4, v5

    rem-int/lit8 v7, v7, 0xa

    aget-object v6, v6, v7

    mul-int/lit16 v7, v5, 0x780

    const/16 v8, 0x780

    invoke-static {v6, v2, v3, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_18

    :cond_2c
    iput v2, p0, Lcn/workbuddy/r1client/AudioCapture;->prerollCount:I

    monitor-exit v0

    return-object v3

    :catchall_30
    move-exception v1

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_30

    throw v1
.end method

.method public isRunning()Z
    .registers 2

    iget-boolean v0, p0, Lcn/workbuddy/r1client/AudioCapture;->running:Z

    return v0
.end method

.method public rawFrameRms()I
    .registers 2

    iget v0, p0, Lcn/workbuddy/r1client/AudioCapture;->lastRawRms:I

    return v0
.end method

.method public setFrameListener(Lcn/workbuddy/r1client/AudioCapture$FrameListener;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/AudioCapture;->listener:Lcn/workbuddy/r1client/AudioCapture$FrameListener;

    return-void
.end method

.method public declared-synchronized start()Z
    .registers 20

    move-object/from16 v1, p0

    const-string v2, "uni4mic-hal(board "

    const-string v3, "AudioCapture started: src="

    const-string v4, " src="

    const-string v5, " **SRC=UNI4MIC-HAL** (board="

    const-string v0, "AEC enabled (session="

    const-string v6, "AEC disabled (v1.3.10 default; touch files/aec_on to enable) src="

    const-string v7, "AudioCapture started: 16000Hz/out-mono rawCh="

    const-string v8, "AudioRecord init failed state="

    monitor-enter p0

    :try_start_13
    iget-boolean v9, v1, Lcn/workbuddy/r1client/AudioCapture;->running:Z
    :try_end_15
    .catchall {:try_start_13 .. :try_end_15} :catchall_282

    const/4 v10, 0x1

    if-eqz v9, :cond_1a

    monitor-exit p0

    return v10

    :cond_1a
    :try_start_1a
    iget v9, v1, Lcn/workbuddy/r1client/AudioCapture;->generation:I

    const/16 v11, 0x1000

    iput v11, v1, Lcn/workbuddy/r1client/AudioCapture;->minBufSize:I

    mul-int/lit8 v11, v11, 0x4

    const/16 v12, 0x3c00

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v18

    sget-boolean v11, Lcn/workbuddy/r1client/AudioCapture;->useVoiceRec:Z

    if-eqz v11, :cond_2f

    const/4 v11, 0x6

    const/4 v14, 0x6

    goto :goto_31

    :cond_2f
    const/4 v11, 0x7

    const/4 v14, 0x7

    :goto_31
    sget-boolean v11, Lcn/workbuddy/r1client/AudioCapture;->useBridge:Z

    const/4 v12, 0x0

    if-eqz v11, :cond_4d

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->connectBridge()V

    iget-object v11, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeIn:Ljava/io/InputStream;

    if-eqz v11, :cond_4d

    iget v11, v1, Lcn/workbuddy/r1client/AudioCapture;->generation:I

    if-eq v9, v11, :cond_4d

    const-string v0, "R1CLIENT"

    const-string v2, "start() vetoed (bridge): stop() raced during connect -> self-release (no zombie mic)"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->closeBridge()V
    :try_end_4b
    .catchall {:try_start_1a .. :try_end_4b} :catchall_282

    monitor-exit p0

    return v12

    :cond_4d
    :try_start_4d
    iget-object v11, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeIn:Ljava/io/InputStream;

    if-nez v11, :cond_58

    sget-boolean v11, Lcn/workbuddy/r1client/AudioCapture;->useUni4mic:Z

    if-eqz v11, :cond_58

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->startUni4mic()V

    :cond_58
    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->uniOpen()Z

    move-result v11

    if-nez v11, :cond_13a

    iget-object v11, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeIn:Ljava/io/InputStream;

    if-nez v11, :cond_13a

    sget-boolean v11, Lcn/workbuddy/r1client/AudioCapture;->useUscTap:Z
    :try_end_64
    .catchall {:try_start_4d .. :try_end_64} :catchall_282

    if-nez v11, :cond_13a

    :try_start_66
    new-instance v11, Landroid/media/AudioRecord;

    const/16 v15, 0x3e80

    const/16 v16, 0x10

    const/16 v17, 0x2

    move-object v13, v11

    invoke-direct/range {v13 .. v18}, Landroid/media/AudioRecord;-><init>(IIIII)V

    iput-object v11, v1, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;
    :try_end_74
    .catchall {:try_start_66 .. :try_end_74} :catchall_130

    :try_start_74
    invoke-virtual {v11}, Landroid/media/AudioRecord;->getState()I

    move-result v11

    const/4 v13, 0x0

    if-eq v11, v10, :cond_a0

    const-string v0, "R1CLIENT"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    invoke-virtual {v3}, Landroid/media/AudioRecord;->getState()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " (device busy? unisound may be holding the 4-mic HAL)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, v1, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V

    iput-object v13, v1, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;
    :try_end_9e
    .catchall {:try_start_74 .. :try_end_9e} :catchall_282

    monitor-exit p0

    return v12

    :cond_a0
    :try_start_a0
    iget-object v8, v1, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    invoke-virtual {v8}, Landroid/media/AudioRecord;->startRecording()V

    iget v8, v1, Lcn/workbuddy/r1client/AudioCapture;->generation:I

    if-eq v9, v8, :cond_be

    const-string v0, "R1CLIENT"

    const-string v2, "start() vetoed: stop() happened while startRecording was stuck -> self-release (no zombie mic)"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b0
    .catchall {:try_start_a0 .. :try_end_b0} :catchall_282

    :try_start_b0
    iget-object v0, v1, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V
    :try_end_b5
    .catchall {:try_start_b0 .. :try_end_b5} :catchall_b5

    :catchall_b5
    :try_start_b5
    iget-object v0, v1, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V
    :try_end_ba
    .catchall {:try_start_b5 .. :try_end_ba} :catchall_ba

    :catchall_ba
    :try_start_ba
    iput-object v13, v1, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;
    :try_end_bc
    .catchall {:try_start_ba .. :try_end_bc} :catchall_282

    monitor-exit p0

    return v12

    :cond_be
    :try_start_be
    sget-boolean v8, Lcn/workbuddy/r1client/AudioCapture;->aecEnabled:Z

    if-nez v8, :cond_d6

    const-string v0, "R1CLIENT"

    sget-boolean v8, Lcn/workbuddy/r1client/AudioCapture;->useVoiceRec:Z

    if-eqz v8, :cond_cb

    const-string v8, "VOICE_RECOGNITION"

    goto :goto_cd

    :cond_cb
    const-string v8, "VOICE_COMMUNICATION"

    :goto_cd
    invoke-virtual {v6, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d4
    .catchall {:try_start_be .. :try_end_d4} :catchall_282

    goto/16 :goto_14e

    :cond_d6
    :try_start_d6
    invoke-static {}, Landroid/media/audiofx/AcousticEchoCanceler;->isAvailable()Z

    move-result v6

    if-eqz v6, :cond_120

    iget-object v6, v1, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    invoke-virtual {v6}, Landroid/media/AudioRecord;->getAudioSessionId()I

    move-result v6

    invoke-static {v6}, Landroid/media/audiofx/AcousticEchoCanceler;->create(I)Landroid/media/audiofx/AcousticEchoCanceler;

    move-result-object v6

    iput-object v6, v1, Lcn/workbuddy/r1client/AudioCapture;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    if-eqz v6, :cond_118

    invoke-virtual {v6, v10}, Landroid/media/audiofx/AudioEffect;->setEnabled(Z)I

    const-string v6, "R1CLIENT"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v1, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->getAudioSessionId()I

    move-result v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " state="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Lcn/workbuddy/r1client/AudioCapture;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    invoke-virtual {v0}, Landroid/media/audiofx/AudioEffect;->getEnabled()Z

    move-result v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_14e

    :cond_118
    const-string v0, "R1CLIENT"

    const-string v6, "AEC create returned null"

    :goto_11c
    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_14e

    :cond_120
    const-string v0, "R1CLIENT"

    const-string v6, "AcousticEchoCanceler not available on this device"
    :try_end_124
    .catchall {:try_start_d6 .. :try_end_124} :catchall_125

    goto :goto_11c

    :catchall_125
    move-exception v0

    :try_start_126
    const-string v6, "R1CLIENT"

    const-string v8, "AEC setup threw"

    invoke-static {v6, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iput-object v13, v1, Lcn/workbuddy/r1client/AudioCapture;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    goto :goto_14e

    :catchall_130
    move-exception v0

    const-string v2, "R1CLIENT"

    const-string v3, "AudioRecord ctor threw"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_138
    .catchall {:try_start_126 .. :try_end_138} :catchall_282

    monitor-exit p0

    return v12

    :cond_13a
    :try_start_13a
    iget-object v0, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeIn:Ljava/io/InputStream;

    if-nez v0, :cond_14e

    iget v0, v1, Lcn/workbuddy/r1client/AudioCapture;->generation:I

    if-eq v9, v0, :cond_14e

    const-string v0, "R1CLIENT"

    const-string v2, "start() vetoed (uni4mic): stop() raced during open -> self-release (no zombie mic)"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->stopUni4mic()V
    :try_end_14c
    .catchall {:try_start_13a .. :try_end_14c} :catchall_282

    monitor-exit p0

    return v12

    :cond_14e
    :goto_14e
    :try_start_14e
    sget-boolean v0, Lcn/workbuddy/r1client/AudioCapture;->useUscTap:Z

    if-eqz v0, :cond_15d

    iget-object v0, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeIn:Ljava/io/InputStream;

    if-nez v0, :cond_15d

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->uniOpen()Z

    move-result v0

    if-nez v0, :cond_15d

    const/4 v12, 0x1

    :cond_15d
    iput-boolean v12, v1, Lcn/workbuddy/r1client/AudioCapture;->tapEnabled:Z

    invoke-static {}, Lcn/workbuddy/r1client/UscTap;->reset()V

    iget-boolean v0, v1, Lcn/workbuddy/r1client/AudioCapture;->tapEnabled:Z

    sput-boolean v0, Lcn/workbuddy/r1client/UscTap;->enabled:Z

    iput-boolean v10, v1, Lcn/workbuddy/r1client/AudioCapture;->running:Z

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->telemetryReset()V

    new-instance v0, Ljava/lang/Thread;

    new-instance v6, Lcn/workbuddy/r1client/AudioCapture$1;

    invoke-direct {v6, v1}, Lcn/workbuddy/r1client/AudioCapture$1;-><init>(Lcn/workbuddy/r1client/AudioCapture;)V

    const-string v8, "R1MicReader"

    invoke-direct {v0, v6, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, v1, Lcn/workbuddy/r1client/AudioCapture;->reader:Ljava/lang/Thread;

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Ljava/lang/Thread;->setPriority(I)V

    iget-object v0, v1, Lcn/workbuddy/r1client/AudioCapture;->reader:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    sget-boolean v0, Lcn/workbuddy/r1client/AudioCapture;->sessionBind:Z

    if-nez v0, :cond_18f

    iget-boolean v0, v1, Lcn/workbuddy/r1client/AudioCapture;->tapEnabled:Z

    if-eqz v0, :cond_192

    sget-boolean v0, Lcn/workbuddy/r1client/AudioCapture;->noSessBind:Z

    if-nez v0, :cond_192

    :cond_18f
    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->startSessionKeepAlive()V

    :cond_192
    const-string v0, "R1CLIENT"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->uniOpen()Z

    move-result v7

    if-eqz v7, :cond_1a1

    const/4 v7, 0x2

    goto :goto_1a2

    :cond_1a1
    const/4 v7, 0x1

    :goto_1a2
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->uniOpen()Z

    move-result v7

    if-eqz v7, :cond_1b5

    sget-boolean v7, Lcn/workbuddy/r1client/AudioCapture;->halTakeCh0:Z

    if-eqz v7, :cond_1b2

    const-string v7, " take=ch0"

    goto :goto_1b7

    :cond_1b2
    const-string v7, " take=avg"

    goto :goto_1b7

    :cond_1b5
    const-string v7, ""

    :goto_1b7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeIn:Ljava/io/InputStream;

    if-eqz v7, :cond_1c1

    const-string v4, " **SRC=MICBRIDGE** (tcp://127.0.0.1:5013)"

    goto :goto_1f2

    :cond_1c1
    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->uniOpen()Z

    move-result v7

    if-eqz v7, :cond_1e5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v1, Lcn/workbuddy/r1client/AudioCapture;->uniBoardVer:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " handle="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v1, Lcn/workbuddy/r1client/AudioCapture;->uniHandle:J

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1f2

    :cond_1e5
    sget-boolean v5, Lcn/workbuddy/r1client/AudioCapture;->useVoiceRec:Z

    if-eqz v5, :cond_1ec

    const-string v5, "VOICE_RECOGNITION"

    goto :goto_1ee

    :cond_1ec
    const-string v5, "VOICE_COMMUNICATION"

    :goto_1ee
    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_1f2
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " aec="

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v4, Lcn/workbuddy/r1client/AudioCapture;->aecEnabled:Z

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " gain="

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcn/workbuddy/r1client/AudioCapture;->uplinkGain:I

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " sessBind="

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v4, Lcn/workbuddy/r1client/AudioCapture;->sessionBind:Z

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", 60ms mono, minBuf="

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcn/workbuddy/r1client/AudioCapture;->minBufSize:I

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "(fixed)"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcn/workbuddy/r1client/AudioCapture;->bridgeIn:Ljava/io/InputStream;

    if-eqz v3, :cond_235

    const-string v2, "micbridge"

    goto :goto_258

    :cond_235
    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/AudioCapture;->uniOpen()Z

    move-result v3

    if-eqz v3, :cond_24f

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcn/workbuddy/r1client/AudioCapture;->uniBoardVer:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_258

    :cond_24f
    sget-boolean v2, Lcn/workbuddy/r1client/AudioCapture;->useVoiceRec:Z

    if-eqz v2, :cond_256

    const-string v2, "VOICE_RECOGNITION"

    goto :goto_258

    :cond_256
    const-string v2, "VOICE_COMMUNICATION"

    :goto_258
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " aec="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcn/workbuddy/r1client/AudioCapture;->aecEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " gain="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcn/workbuddy/r1client/AudioCapture;->uplinkGain:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " sessBind="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcn/workbuddy/r1client/AudioCapture;->sessionBind:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_280
    .catchall {:try_start_14e .. :try_end_280} :catchall_282

    monitor-exit p0

    return v10

    :catchall_282
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public stop()V
    .registers 7

    iget v0, p0, Lcn/workbuddy/r1client/AudioCapture;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcn/workbuddy/r1client/AudioCapture;->generation:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/workbuddy/r1client/AudioCapture;->running:Z

    iput-boolean v0, p0, Lcn/workbuddy/r1client/AudioCapture;->tapEnabled:Z

    sput-boolean v0, Lcn/workbuddy/r1client/UscTap;->enabled:Z

    invoke-static {}, Lcn/workbuddy/r1client/UscTap;->reset()V

    invoke-direct {p0}, Lcn/workbuddy/r1client/AudioCapture;->closeBridge()V

    invoke-direct {p0}, Lcn/workbuddy/r1client/AudioCapture;->stopSessionKeepAlive()V

    invoke-direct {p0}, Lcn/workbuddy/r1client/AudioCapture;->stopUni4mic()V

    iget-object v1, p0, Lcn/workbuddy/r1client/AudioCapture;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    const/4 v2, 0x0

    const-string v3, "R1CLIENT"

    if-eqz v1, :cond_31

    :try_start_20
    invoke-virtual {v1, v0}, Landroid/media/audiofx/AudioEffect;->setEnabled(Z)I

    iget-object v0, p0, Lcn/workbuddy/r1client/AudioCapture;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    invoke-virtual {v0}, Landroid/media/audiofx/AudioEffect;->release()V
    :try_end_28
    .catchall {:try_start_20 .. :try_end_28} :catchall_29

    goto :goto_2f

    :catchall_29
    move-exception v0

    const-string v1, "AEC release threw"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2f
    iput-object v2, p0, Lcn/workbuddy/r1client/AudioCapture;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    :cond_31
    iget-object v0, p0, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    if-eqz v0, :cond_70

    :try_start_35
    invoke-virtual {v0}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_48

    iget-object v0, p0, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V
    :try_end_41
    .catchall {:try_start_35 .. :try_end_41} :catchall_42

    goto :goto_48

    :catchall_42
    move-exception v0

    const-string v1, "AudioRecord.stop threw (pre-release)"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_48
    :goto_48
    iget-object v0, p0, Lcn/workbuddy/r1client/AudioCapture;->reader:Ljava/lang/Thread;

    if-eqz v0, :cond_62

    const-wide/16 v4, 0x3e8

    :try_start_4e
    invoke-virtual {v0, v4, v5}, Ljava/lang/Thread;->join(J)V
    :try_end_51
    .catch Ljava/lang/InterruptedException; {:try_start_4e .. :try_end_51} :catch_52

    goto :goto_53

    :catch_52
    nop

    :goto_53
    iget-object v0, p0, Lcn/workbuddy/r1client/AudioCapture;->reader:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_60

    const-string v0, "mic reader still alive after stop+join(1000) -- leaking?"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_60
    iput-object v2, p0, Lcn/workbuddy/r1client/AudioCapture;->reader:Ljava/lang/Thread;

    :cond_62
    :try_start_62
    iget-object v0, p0, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V
    :try_end_67
    .catchall {:try_start_62 .. :try_end_67} :catchall_68

    goto :goto_6e

    :catchall_68
    move-exception v0

    const-string v1, "AudioRecord.release FAILED -- HAL input leaked!"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_6e
    iput-object v2, p0, Lcn/workbuddy/r1client/AudioCapture;->record:Landroid/media/AudioRecord;

    :cond_70
    const-string v0, "AudioCapture stopped"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
