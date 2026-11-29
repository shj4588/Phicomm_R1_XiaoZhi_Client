.class public final Lcn/workbuddy/r1client/CpuGovernor;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final DEFAULT_NICE:I = 0xa

.field private static final HZ:J = 0x64L

.field private static final ORIG:Ljava/util/LinkedHashMap;

.field public static final PREFIX:Ljava/lang/String; = "usc"

.field private static volatile coolNice:I

.field private static volatile coolSinceMs:J

.field private static volatile cooled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/CpuGovernor;->ORIG:Ljava/util/LinkedHashMap;

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/CpuGovernor;->cooled:Z

    const-wide/16 v0, 0x0

    sput-wide v0, Lcn/workbuddy/r1client/CpuGovernor;->coolSinceMs:J

    const/16 v0, 0xa

    sput v0, Lcn/workbuddy/r1client/CpuGovernor;->coolNice:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cool(I)Ljava/lang/String;
    .registers 12

    invoke-static {}, Lcn/workbuddy/r1client/CpuGovernor;->scan()Ljava/util/ArrayList;

    move-result-object v0

    const-string v1, "usc"

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/CpuGovernor;->targets(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_13

    const-string p0, "\u672c\u8fdb\u7a0b\u91cc\u6ca1\u6709 usc* \u7ebf\u7a0b\uff08USC \u5f15\u64ce\u6ca1\u8d77\uff1f\uff09"

    return-object p0

    :cond_13
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cool \u2192 nice "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    :goto_23
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_cf

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/workbuddy/r1client/CpuGovernor$TI;

    sget-object v6, Lcn/workbuddy/r1client/CpuGovernor;->ORIG:Ljava/util/LinkedHashMap;

    iget v7, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->tid:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-nez v7, :cond_55

    iget v7, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->tid:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v8, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->nice:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v6, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->nice:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    :cond_55
    :try_start_55
    iget v6, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->tid:I

    invoke-static {v6, p0}, Landroid/os/Process;->setThreadPriority(II)V
    :try_end_5a
    .catchall {:try_start_55 .. :try_end_5a} :catchall_5d

    const-string v6, ""

    goto :goto_64

    :catchall_5d
    move-exception v6

    const-string v8, " SET_ERR:"

    .line 0
    invoke-static {v8, v6}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v6

    .line 0
    :goto_64
    iget v8, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->tid:I

    invoke-static {v8}, Lcn/workbuddy/r1client/CpuGovernor;->statSelf(I)Lcn/workbuddy/r1client/CpuGovernor$TI;

    move-result-object v8

    const/16 v9, -0x3e7

    if-nez v8, :cond_71

    const/16 v10, -0x3e7

    goto :goto_73

    :cond_71
    iget v10, v8, Lcn/workbuddy/r1client/CpuGovernor$TI;->nice:I

    :goto_73
    if-nez v8, :cond_76

    goto :goto_78

    :cond_76
    iget v9, v8, Lcn/workbuddy/r1client/CpuGovernor$TI;->prio:I

    :goto_78
    iget v8, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->prio:I

    if-gez v8, :cond_7d

    goto :goto_7e

    :cond_7d
    const/4 v5, 0x0

    :goto_7e
    const-string v8, "  "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->name:Ljava/lang/String;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " #"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->tid:I

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "  nice "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, "\u2192"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "   prio "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->prio:I

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_c8

    const-string v5, "   [RT rt_priority="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->prio:I

    rsub-int/lit8 v4, v4, -0x1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\uff1a\u6539 nice \u6539\u4e0d\u52a8\u5b83\u7684\u8c03\u5ea6]"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c8
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_23

    :cond_cf
    sput-boolean v5, Lcn/workbuddy/r1client/CpuGovernor;->cooled:Z

    sput p0, Lcn/workbuddy/r1client/CpuGovernor;->coolNice:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcn/workbuddy/r1client/CpuGovernor;->coolSinceMs:J

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "cpu: cool nice="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " threads="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const-string p0, "\u5df2\u964d\u7ea7 "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u4e2a\u7ebf\u7a0b\u3002"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static findPids([Ljava/lang/String;)Ljava/util/LinkedHashMap;
    .registers 9

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v1, Ljava/io/File;

    const-string v2, "/proc"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_13

    return-object v0

    :cond_13
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_15
    array-length v4, v1

    if-ge v3, v4, :cond_6f

    :try_start_18
    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_22
    .catchall {:try_start_18 .. :try_end_22} :catchall_6c

    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "/proc/"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "/cmdline"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcn/workbuddy/r1client/CpuGovernor;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x20

    invoke-virtual {v5, v2, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_4f

    goto :goto_6c

    :cond_4f
    const/4 v6, 0x0

    :goto_50
    array-length v7, p0

    if-ge v6, v7, :cond_6c

    aget-object v7, p0, v6

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_69

    invoke-virtual {v0, v5}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_69

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v5, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6c

    :cond_69
    add-int/lit8 v6, v6, 0x1

    goto :goto_50

    :catchall_6c
    :cond_6c
    :goto_6c
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :cond_6f
    return-object v0
.end method

.method private static fmt(D)Ljava/lang/String;
    .registers 5

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    mul-double p0, p0, v0

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    add-double/2addr p0, v0

    double-to-long p0, p0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x1

    if-gt p1, v0, :cond_16

    const-string p0, "0"

    return-object p0

    :cond_16
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v0

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static mapOf(Ljava/util/ArrayList;)Ljava/util/LinkedHashMap;
    .registers 5

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_24

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/workbuddy/r1client/CpuGovernor$TI;

    iget v2, v2, Lcn/workbuddy/r1client/CpuGovernor$TI;->tid:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/workbuddy/r1client/CpuGovernor$TI;

    invoke-virtual {v0, v2, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_24
    return-object v0
.end method

.method public static probe(J)Ljava/lang/String;
    .registers 25

    const-wide/16 v0, 0xc8

    cmp-long v2, p0, v0

    if-gez v2, :cond_7

    goto :goto_9

    :cond_7
    move-wide/from16 v0, p0

    :goto_9
    const-wide/16 v2, 0x1388

    cmp-long v4, v0, v2

    if-lez v4, :cond_10

    move-wide v0, v2

    :cond_10
    const-string v2, "com.phicomm.speaker.player"

    const-string v3, "/system/bin/mediaserver"

    const-string v4, "com.phicomm.speaker.device"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/CpuGovernor;->findPids([Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-static {}, Lcn/workbuddy/r1client/CpuGovernor;->scan()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Lcn/workbuddy/r1client/CpuGovernor;->mapOf(Ljava/util/ArrayList;)Ljava/util/LinkedHashMap;

    move-result-object v3

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/AbstractMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_33
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_62

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-static {v9}, Lcn/workbuddy/r1client/CpuGovernor;->stat(I)Lcn/workbuddy/r1client/CpuGovernor$TI;

    move-result-object v9

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v9, :cond_58

    const-wide/16 v7, 0x0

    goto :goto_5a

    :cond_58
    iget-wide v7, v9, Lcn/workbuddy/r1client/CpuGovernor$TI;->cpu:J

    :goto_5a
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_33

    :cond_62
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, v5

    invoke-static {}, Lcn/workbuddy/r1client/CpuGovernor;->scan()Ljava/util/ArrayList;

    move-result-object v5

    invoke-static {v5}, Lcn/workbuddy/r1client/CpuGovernor;->mapOf(Ljava/util/ArrayList;)Ljava/util/LinkedHashMap;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "=== \u91c7\u6837\u7a97\u53e3 "

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, "ms ===\n"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/util/AbstractMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_8d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-wide v10, 0x408f400000000000L    # 1000.0

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    if-eqz v9, :cond_fe

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    invoke-static {v14}, Lcn/workbuddy/r1client/CpuGovernor;->stat(I)Lcn/workbuddy/r1client/CpuGovernor$TI;

    move-result-object v15

    if-nez v15, :cond_b3

    const-wide/16 v7, 0x0

    goto :goto_b5

    :cond_b3
    iget-wide v7, v15, Lcn/workbuddy/r1client/CpuGovernor$TI;->cpu:J

    :goto_b5
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v4, v15}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Long;

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    sub-long/2addr v7, v15

    long-to-double v7, v7

    mul-double v7, v7, v12

    move-object/from16 v16, v2

    move-object v15, v3

    long-to-double v2, v0

    div-double/2addr v2, v10

    mul-double v2, v2, v12

    div-double/2addr v7, v2

    const-string v2, "  \u8fdb\u7a0b "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcn/workbuddy/r1client/CpuGovernor;->trimName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ["

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]  "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7, v8}, Lcn/workbuddy/r1client/CpuGovernor;->fmt(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "%\n"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v3, v15

    move-object/from16 v2, v16

    goto :goto_8d

    :cond_fe
    move-object v15, v3

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/AbstractMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_10c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_15f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v17

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/workbuddy/r1client/CpuGovernor$TI;

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object v7, v15

    invoke-virtual {v7, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/workbuddy/r1client/CpuGovernor$TI;

    iget-wide v8, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->cpu:J

    if-nez v5, :cond_139

    move-wide v14, v8

    goto :goto_13b

    :cond_139
    iget-wide v14, v5, Lcn/workbuddy/r1client/CpuGovernor$TI;->cpu:J

    :goto_13b
    sub-long/2addr v8, v14

    const-wide/16 v14, 0x0

    cmp-long v5, v8, v14

    if-gez v5, :cond_145

    move-wide/from16 v21, v14

    goto :goto_147

    :cond_145
    move-wide/from16 v21, v8

    :goto_147
    new-instance v5, Lcn/workbuddy/r1client/CpuGovernor$TI;

    iget-object v8, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->name:Ljava/lang/String;

    iget v9, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->prio:I

    iget v4, v4, Lcn/workbuddy/r1client/CpuGovernor$TI;->nice:I

    move-object/from16 v16, v5

    move-object/from16 v18, v8

    move/from16 v19, v9

    move/from16 v20, v4

    invoke-direct/range {v16 .. v22}, Lcn/workbuddy/r1client/CpuGovernor$TI;-><init>(ILjava/lang/String;IIJ)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v15, v7

    goto :goto_10c

    :cond_15f
    new-instance v3, Lcn/workbuddy/r1client/CpuGovernor$1;

    invoke-direct {v3}, Lcn/workbuddy/r1client/CpuGovernor$1;-><init>()V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const-string v3, "--- \u672c\u8fdb\u7a0b\u7ebf\u7a0b top12 ---\n"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xc

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    :goto_177
    if-ge v4, v3, :cond_1d1

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/workbuddy/r1client/CpuGovernor$TI;

    iget-wide v7, v5, Lcn/workbuddy/r1client/CpuGovernor$TI;->cpu:J

    long-to-double v7, v7

    mul-double v7, v7, v12

    long-to-double v14, v0

    div-double/2addr v14, v10

    mul-double v14, v14, v12

    div-double/2addr v7, v14

    const-wide/high16 v14, 0x3fe0000000000000L    # 0.5

    cmpg-double v9, v7, v14

    if-gez v9, :cond_193

    const/4 v9, 0x5

    if-le v4, v9, :cond_193

    goto :goto_1d1

    :cond_193
    const-string v9, "  "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v5, Lcn/workbuddy/r1client/CpuGovernor$TI;->name:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " #"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v5, Lcn/workbuddy/r1client/CpuGovernor$TI;->tid:I

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "  cpu "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7, v8}, Lcn/workbuddy/r1client/CpuGovernor;->fmt(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "%  nice "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v5, Lcn/workbuddy/r1client/CpuGovernor$TI;->nice:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget v5, v5, Lcn/workbuddy/r1client/CpuGovernor$TI;->prio:I

    if-gez v5, :cond_1c4

    const-string v5, "  RT"

    goto :goto_1c6

    :cond_1c4
    const-string v5, ""

    :goto_1c6
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_177

    :cond_1d1
    :goto_1d1
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static readAll(Ljava/io/File;)Ljava/lang/String;
    .registers 7

    const-string v0, ""

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_23

    const/16 p0, 0x2000

    :try_start_a
    new-array p0, p0, [B

    invoke-virtual {v2, p0}, Ljava/io/InputStream;->read([B)I

    move-result v1
    :try_end_10
    .catchall {:try_start_a .. :try_end_10} :catchall_22

    if-gtz v1, :cond_16

    :try_start_12
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_15

    :catchall_15
    return-object v0

    :cond_16
    :try_start_16
    new-instance v3, Ljava/lang/String;

    const-string v4, "UTF-8"

    const/4 v5, 0x0

    invoke-direct {v3, p0, v5, v1, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_1e
    .catchall {:try_start_16 .. :try_end_1e} :catchall_22

    :try_start_1e
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_21

    :catchall_21
    return-object v3

    :catchall_22
    move-object v1, v2

    :catchall_23
    if-eqz v1, :cond_28

    :try_start_25
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_28

    :catchall_28
    :cond_28
    return-object v0
.end method

.method public static restore()Ljava/lang/String;
    .registers 8

    sget-object v0, Lcn/workbuddy/r1client/CpuGovernor;->ORIG:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/AbstractMap;->size()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_e

    sput-boolean v2, Lcn/workbuddy/r1client/CpuGovernor;->cooled:Z

    const-string v0, "\u6ca1\u6709\u5f85\u6062\u590d\u7684\u7ebf\u7a0b\uff08\u6ca1\u964d\u7ea7\u8fc7\uff09"

    return-object v0

    :cond_e
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "restore\n"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/AbstractMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_75

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :try_start_3e
    invoke-static {v5, v4}, Landroid/os/Process;->setThreadPriority(II)V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_44

    const-string v4, ""

    goto :goto_4b

    :catchall_44
    move-exception v4

    const-string v6, " SET_ERR:"

    .line 0
    invoke-static {v6, v4}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    .line 0
    :goto_4b
    invoke-static {v5}, Lcn/workbuddy/r1client/CpuGovernor;->statSelf(I)Lcn/workbuddy/r1client/CpuGovernor$TI;

    move-result-object v6

    const-string v7, "  #"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u2192 nice "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v6, :cond_61

    const-string v5, "?"

    goto :goto_67

    :cond_61
    iget v5, v6, Lcn/workbuddy/r1client/CpuGovernor$TI;->nice:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    :goto_67
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1e

    :cond_75
    sget-object v0, Lcn/workbuddy/r1client/CpuGovernor;->ORIG:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    sput-boolean v2, Lcn/workbuddy/r1client/CpuGovernor;->cooled:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "cpu: restore threads="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const-string v0, "\u5df2\u6062\u590d "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u4e2a\u7ebf\u7a0b\u3002"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static scan()Ljava/util/ArrayList;
    .registers 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/io/File;

    const-string v2, "/proc/self/task"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_13

    return-object v0

    :cond_13
    const/4 v2, 0x0

    :goto_14
    array-length v3, v1

    if-ge v2, v3, :cond_2d

    :try_start_17
    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Lcn/workbuddy/r1client/CpuGovernor;->statSelf(I)Lcn/workbuddy/r1client/CpuGovernor$TI;

    move-result-object v3

    if-eqz v3, :cond_2a

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2a
    .catchall {:try_start_17 .. :try_end_2a} :catchall_2a

    :catchall_2a
    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_2d
    return-object v0
.end method

.method private static stat(I)Lcn/workbuddy/r1client/CpuGovernor$TI;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/proc/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "/stat"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/CpuGovernor;->stat(Ljava/lang/String;)Lcn/workbuddy/r1client/CpuGovernor$TI;

    move-result-object p0

    return-object p0
.end method

.method private static stat(Ljava/lang/String;)Lcn/workbuddy/r1client/CpuGovernor$TI;
    .registers 14

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcn/workbuddy/r1client/CpuGovernor;->readAll(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_11

    return-object v1

    :cond_11
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x29

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gtz v0, :cond_1e

    return-object v1

    :cond_1e
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x28

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gtz v4, :cond_2c

    return-object v1

    :cond_2c
    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v3, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    :try_start_32
    invoke-virtual {v3, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7
    :try_end_3e
    .catchall {:try_start_32 .. :try_end_3e} :catchall_79

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/16 v2, 0x14

    if-ge v0, v2, :cond_50

    return-object v1

    :cond_50
    const/16 v0, 0xb

    :try_start_52
    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const/16 v0, 0xc

    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    const/16 v0, 0xf

    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/16 v0, 0x10

    aget-object p0, p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    new-instance p0, Lcn/workbuddy/r1client/CpuGovernor$TI;

    add-long v11, v2, v4

    move-object v6, p0

    invoke-direct/range {v6 .. v12}, Lcn/workbuddy/r1client/CpuGovernor$TI;-><init>(ILjava/lang/String;IIJ)V
    :try_end_78
    .catchall {:try_start_52 .. :try_end_78} :catchall_79

    return-object p0

    :catchall_79
    return-object v1
.end method

.method private static statSelf(I)Lcn/workbuddy/r1client/CpuGovernor$TI;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/proc/self/task/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "/stat"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/CpuGovernor;->stat(Ljava/lang/String;)Lcn/workbuddy/r1client/CpuGovernor$TI;

    move-result-object p0

    return-object p0
.end method

.method public static state()Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-boolean v1, Lcn/workbuddy/r1client/CpuGovernor;->cooled:Z

    if-eqz v1, :cond_c

    const-string v1, "\u5df2\u964d\u7ea7"

    goto :goto_e

    :cond_c
    const-string v1, "\u672a\u964d\u7ea7"

    :goto_e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  nice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcn/workbuddy/r1client/CpuGovernor;->coolNice:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  \u7ebf\u7a0b="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcn/workbuddy/r1client/CpuGovernor;->ORIG:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/AbstractMap;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcn/workbuddy/r1client/CpuGovernor;->cooled:Z

    if-eqz v2, :cond_44

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-wide v4, Lcn/workbuddy/r1client/CpuGovernor;->coolSinceMs:J

    sub-long/2addr v2, v4

    const-string v4, "  \u5df2\u6301\u7eed "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v2, 0x73

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_44
    invoke-static {}, Lcn/workbuddy/r1client/CpuGovernor;->scan()Ljava/util/ArrayList;

    move-result-object v2

    const-string v3, "usc"

    invoke-static {v2, v3}, Lcn/workbuddy/r1client/CpuGovernor;->targets(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    :goto_54
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_98

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/workbuddy/r1client/CpuGovernor$TI;

    const-string v6, "  "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v5, Lcn/workbuddy/r1client/CpuGovernor$TI;->name:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " #"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v5, Lcn/workbuddy/r1client/CpuGovernor$TI;->tid:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v5, Lcn/workbuddy/r1client/CpuGovernor$TI;->nice:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "  prio="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v5, Lcn/workbuddy/r1client/CpuGovernor$TI;->prio:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget v5, v5, Lcn/workbuddy/r1client/CpuGovernor$TI;->prio:I

    if-gez v5, :cond_8d

    const-string v5, "  (RT/FIFO)"

    goto :goto_8f

    :cond_8d
    const-string v5, ""

    :goto_8f
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_54

    :cond_98
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static targets(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_20

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/workbuddy/r1client/CpuGovernor$TI;

    iget-object v3, v2, Lcn/workbuddy/r1client/CpuGovernor$TI;->name:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1d

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_20
    return-object v0
.end method

.method private static trimName(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_d

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_d
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_1b

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x22

    if-le v0, v2, :cond_27

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_27
    return-object p0
.end method
