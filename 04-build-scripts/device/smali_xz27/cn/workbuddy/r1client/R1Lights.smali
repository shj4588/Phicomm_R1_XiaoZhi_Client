.class public final Lcn/workbuddy/r1client/R1Lights;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final ALL_URL:Ljava/lang/String; = "http://127.0.0.1:8080/api/act?op=led1&v="

.field private static final AMB_CHROMA:I = 0x42

.field private static final AMB_CLEAR_IDS:[I

.field private static final AMB_COLOR:I = 0x46

.field private static final AMB_LUMA:I = 0x41

.field private static final AMB_MODE:I = 0x44

.field private static final AMB_MODE_NAMES:[Ljava/lang/String;

.field private static final AMB_OFF:I = 0x1f8

.field private static final AMB_RESTORE_DELAY_MS:J = 0x384L

.field private static final AMB_SWITCH:I = 0x40

.field private static final AMB_WHAT:I = 0x4

.field private static final ANIM_MS:J = 0x1518L

.field private static final A_CHROMA:I = 0x3

.field private static final A_COLOR:I = 0x4

.field private static final A_LEN:I = 0x5

.field private static final A_LUMA:I = 0x2

.field private static final A_MODE:I = 0x1

.field private static final A_ON:I = 0x0

.field private static final CLEAR_IDS:[I

.field private static final CLS_IDX:Ljava/lang/String; = "com.phicomm.speaker.device.custom.lights.PhicommLightIndexProcessor"

.field private static final CLS_MSG_MGR:Ljava/lang/String; = "com.phicomm.speaker.device.utils.PhicommMessageManager"

.field private static final CLS_OPT:Ljava/lang/String; = "com.unisound.vui.engine.ANTEngineOption"

.field private static final LIGHT_COUNT:I = 0x18

.field private static final LIGHT_LOADING:I = 0xcb

.field private static final LIGHT_WHAT:I = 0x1000

.field private static final NIGHT_OFF:I = 0x1f9

.field private static final NIGHT_ON:I = 0x1f7

.field private static final OFF:I = 0x1

.field private static final OFF_DEBOUNCE_MS:I = 0xfa

.field private static final ON:I = 0x0

.field private static final PICK_URL:Ljava/lang/String; = "http://127.0.0.1:8080/api/act?op=led1&v="

.field private static final TAG:Ljava/lang/String; = "R1Lights"

.field private static final TOP_URL:Ljava/lang/String; = "http://127.0.0.1:8080/api/act?op=led1&v="

.field private static final WIPE_IDS:[I

.field private static app:Landroid/content/Context; = null

.field private static volatile lastAngle:I = -0x1

.field private static volatile lastErr:Ljava/lang/String; = null

.field private static volatile lastIndex:I = -0x1

.field private static mGetIndex:Ljava/lang/reflect/Method; = null

.field private static mSend:Ljava/lang/reflect/Method; = null

.field private static msgMgr:Ljava/lang/Object; = null

.field private static final offTask:Ljava/lang/Runnable;

.field private static volatile ready:Z = false

.field private static volatile sAnimTs:J = 0x0L

.field private static volatile sHandler:Landroid/os/Handler; = null

.field private static volatile sListen:Z = false

.field private static volatile sNightAmb:Z = false

.field private static volatile sNightBypass:Z = false

.field private static volatile sNightColor:I = 0x0

.field private static volatile sNightLuma:I = 0x0

.field private static volatile sNightSel:Ljava/lang/String; = null

.field private static volatile sNightTop:Z = false

.field private static volatile sPickIdx:I = 0x0

.field private static volatile why:Ljava/lang/String; = "not init"


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcn/workbuddy/r1client/R1Lights$1;

    invoke-direct {v0}, Lcn/workbuddy/r1client/R1Lights$1;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/R1Lights;->offTask:Ljava/lang/Runnable;

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightTop:Z

    sput-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    const-string v1, "both"

    sput-object v1, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    const v1, 0xff8c1a

    sput v1, Lcn/workbuddy/r1client/R1Lights;->sNightColor:I

    const/16 v1, 0x1e

    sput v1, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    const/16 v1, 0xc

    new-array v1, v1, [I

    fill-array-data v1, :array_4c

    sput-object v1, Lcn/workbuddy/r1client/R1Lights;->CLEAR_IDS:[I

    sput-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightBypass:Z

    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_68

    sput-object v0, Lcn/workbuddy/r1client/R1Lights;->AMB_CLEAR_IDS:[I

    const-string v0, "\u4e03\u5f69\u65cb\u8f6c1"

    const-string v1, "\u5355\u8272"

    const-string v2, "\u5b98\u65b9\u6c1b\u56f4"

    const-string v3, "\u4e03\u5f69\u65cb\u8f6c"

    const-string v4, "\u4e03\u5f69"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/workbuddy/r1client/R1Lights;->AMB_MODE_NAMES:[Ljava/lang/String;

    const/16 v0, 0x1f8

    const/16 v1, 0xcb

    const/16 v2, 0x1f7

    const/16 v3, 0x1f9

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcn/workbuddy/r1client/R1Lights;->WIPE_IDS:[I

    return-void

    :array_4c
    .array-data 4
        0xcb
        0xfb
        0xfc
        0xfd
        0xfe
        0xff
        0x1f4
        0x1f5
        0x1f6
        0x1f7
        0x1f8
        0x1f9
    .end array-data

    :array_68
    .array-data 4
        0xfb
        0xfc
        0xfd
        0xfe
        0xff
        0x1f4
        0x1f5
        0x1f6
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->offNow()V

    return-void
.end method

.method static synthetic access$100(III)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcn/workbuddy/r1client/R1Lights;->sendRaw(III)V

    return-void
.end method

.method public static allOff()V
    .registers 2

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->enabled()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->cancelOff()V

    const-wide/16 v0, 0x0

    sput-wide v0, Lcn/workbuddy/r1client/R1Lights;->sAnimTs:J

    const/16 v0, 0xcb

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->wakeupAllOff()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->pickOff()V

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    const-string v0, "light all off"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method private static ambBack()V
    .registers 2

    const-string v0, "http://127.0.0.1:8080/api/act?op=led1&v=ambback"

    const-string v1, "\u6c1b\u56f4\u73af\u4ea4\u56de"

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/R1Lights;->ledWrite(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static ambClear()V
    .registers 6

    const/4 v0, 0x1

    sput-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightBypass:Z

    const/4 v1, 0x0

    :try_start_4
    sget-object v2, Lcn/workbuddy/r1client/R1Lights;->AMB_CLEAR_IDS:[I

    array-length v3, v2

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v3, :cond_12

    aget v5, v2, v4

    invoke-static {v5, v0}, Lcn/workbuddy/r1client/R1Lights;->send(II)V
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_15

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_12
    sput-boolean v1, Lcn/workbuddy/r1client/R1Lights;->sNightBypass:Z

    return-void

    :catchall_15
    move-exception v0

    sput-boolean v1, Lcn/workbuddy/r1client/R1Lights;->sNightBypass:Z

    throw v0
.end method

.method private static ambDesc([I)Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u6c1b\u56f4\u706f \u5f00\u5173="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    aget v1, p0, v1

    invoke-static {v1}, Lcn/workbuddy/r1client/R1Lights;->num(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u6548\u679c="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    aget v2, p0, v1

    const-string v3, "\u672a\u77e5"

    if-ltz v2, :cond_42

    sget-object v4, Lcn/workbuddy/r1client/R1Lights;->AMB_MODE_NAMES:[Ljava/lang/String;

    array-length v5, v4

    if-ge v2, v5, :cond_42

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget v5, p0, v1

    aget-object v4, v4, v5

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v1, p0, v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_43

    :cond_42
    move-object v1, v3

    :goto_43
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u4eae\u5ea6="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    aget v1, p0, v1

    invoke-static {v1}, Lcn/workbuddy/r1client/R1Lights;->num(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u6e10\u53d8="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    aget v1, p0, v1

    invoke-static {v1}, Lcn/workbuddy/r1client/R1Lights;->num(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u989c\u8272="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x4

    aget v2, p0, v1

    if-ltz v2, :cond_82

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "#"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget p0, p0, v1

    invoke-static {p0}, Lcn/workbuddy/r1client/R1Lights;->hex6(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_82
    const-string p0, "\uff08\u8fd9\u4e9b\u662f\u6211\u4eec\u5728\u672c\u9875\u8bbe\u8fc7\u7684\u503c\uff09"

    .line 0
    invoke-static {v0, v3, p0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ambErr()Ljava/lang/String;
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->lastErr:Ljava/lang/String;

    if-nez v0, :cond_7

    const-string v0, ""

    goto :goto_17

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  \u26a0 \u53d1\u9001\u5f02\u5e38:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->lastErr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_17
    return-object v0
.end method

.method private static ambFile()Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "ambient.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static ambLoad()[I
    .registers 10

    const/4 v0, 0x5

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    const/4 v4, -0x1

    if-ge v3, v0, :cond_d

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_d
    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->app:Landroid/content/Context;

    if-nez v0, :cond_12

    return-object v1

    :cond_12
    :try_start_12
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1d

    return-object v1

    :cond_1d
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    long-to-int v3, v5

    new-array v3, v3, [B

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_29
    .catchall {:try_start_12 .. :try_end_29} :catchall_ad

    :try_start_29
    invoke-virtual {v5, v3}, Ljava/io/InputStream;->read([B)I

    move-result v0
    :try_end_2d
    .catchall {:try_start_29 .. :try_end_2d} :catchall_a8

    if-gtz v0, :cond_33

    :try_start_2f
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_ad

    return-object v1

    :cond_33
    :try_start_33
    new-instance v6, Ljava/lang/String;

    const-string v7, "UTF-8"

    invoke-direct {v6, v3, v2, v0, v7}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    const-string v0, ";"

    invoke-virtual {v6, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    const/4 v6, 0x0

    :goto_42
    if-ge v6, v3, :cond_a4

    aget-object v7, v0, v6

    const/16 v8, 0x3d

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-gtz v8, :cond_4f

    goto :goto_a1

    :cond_4f
    invoke-virtual {v7, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9
    :try_end_57
    .catchall {:try_start_33 .. :try_end_57} :catchall_a8

    add-int/lit8 v8, v8, 0x1

    :try_start_59
    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7
    :try_end_65
    .catchall {:try_start_59 .. :try_end_65} :catchall_66

    goto :goto_67

    :catchall_66
    const/4 v7, -0x1

    :goto_67
    :try_start_67
    const-string v8, "on"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_72

    aput v7, v1, v2

    goto :goto_a1

    :cond_72
    const-string v8, "mode"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7e

    const/4 v8, 0x1

    aput v7, v1, v8

    goto :goto_a1

    :cond_7e
    const-string v8, "luma"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8a

    const/4 v8, 0x2

    aput v7, v1, v8

    goto :goto_a1

    :cond_8a
    const-string v8, "chroma"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_96

    const/4 v8, 0x3

    aput v7, v1, v8

    goto :goto_a1

    :cond_96
    const-string v8, "color"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a1

    const/4 v8, 0x4

    aput v7, v1, v8
    :try_end_a1
    .catchall {:try_start_67 .. :try_end_a1} :catchall_a8

    :cond_a1
    :goto_a1
    add-int/lit8 v6, v6, 0x1

    goto :goto_42

    :cond_a4
    :try_start_a4
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    goto :goto_ad

    :catchall_a8
    move-exception v0

    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    throw v0
    :try_end_ad
    .catchall {:try_start_a4 .. :try_end_ad} :catchall_ad

    :catchall_ad
    :goto_ad
    return-object v1
.end method

.method private static ambSave([I)V
    .registers 3

    const-string v0, "on="

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->app:Landroid/content/Context;

    if-nez v1, :cond_7

    return-void

    :cond_7
    :try_start_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    aget v0, p0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ";mode="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    aget v0, p0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ";luma="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x2

    aget v0, p0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ";chroma="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x3

    aget v0, p0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ";color="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x4

    aget p0, p0, v0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambFile()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4b
    .catchall {:try_start_7 .. :try_end_4b} :catchall_5d

    :try_start_4b
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_54
    .catchall {:try_start_4b .. :try_end_54} :catchall_58

    :try_start_54
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    goto :goto_5d

    :catchall_58
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    throw p0
    :try_end_5d
    .catchall {:try_start_54 .. :try_end_5d} :catchall_5d

    :catchall_5d
    :goto_5d
    return-void
.end method

.method private static ambWrite()V
    .registers 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://127.0.0.1:8080/api/act?op=led1&v=ambon:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcn/workbuddy/r1client/R1Lights;->sNightColor:I

    invoke-static {v1}, Lcn/workbuddy/r1client/R1Lights;->hex6(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u6c1b\u56f4\u73af"

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/R1Lights;->ledWrite(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static ambWrite(I)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://127.0.0.1:8080/api/act?op=led1&v="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p0, :cond_c

    const-string p0, "alloff"

    goto :goto_1e

    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "all:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/workbuddy/r1client/R1Lights;->hex6(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1e
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u6c1b\u56f4\u73af"

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/R1Lights;->ledWrite(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static ambient(Ljava/lang/String;)Ljava/lang/String;
    .registers 19

    const-string v0, "on"

    const-string v1, "\u6548\u679c="

    const-string v2, "\u989c\u8272=#"

    const-string v3, "raw arg1="

    const-string v4, "\u6e10\u53d8\u901f\u5ea6="

    const-string v5, "ambient color=0x"

    const-string v6, "\u4eae\u5ea6="

    const-string v7, "unknown v="

    const-string v8, "ambient mode="

    const-string v9, "\u6c1b\u56f4\u706f\u5df2"

    const-string v10, "ambient chroma="

    const-string v11, "ambient switch "

    const-string v12, "ambient luma="

    sget-boolean v13, Lcn/workbuddy/r1client/R1Lights;->ready:Z

    if-nez v13, :cond_2f

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u706f\u603b\u7ebf\u6ca1\u8d77\u6765: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->why:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2f
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambLoad()[I

    move-result-object v13

    const-string v14, "state"

    if-nez p0, :cond_39

    move-object v15, v14

    goto :goto_3d

    :cond_39
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    :goto_3d
    :try_start_3d
    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_48

    invoke-static {v13}, Lcn/workbuddy/r1client/R1Lights;->ambDesc([I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_48
    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14
    :try_end_4c
    .catchall {:try_start_3d .. :try_end_4c} :catchall_224

    move-object/from16 v16, v9

    const-string v9, "off"

    move-object/from16 v17, v11

    const/4 v11, 0x4

    if-nez v14, :cond_1e4

    :try_start_55
    invoke-virtual {v9, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5d

    goto/16 :goto_1e4

    :cond_5d
    const-string v0, "luma:"

    invoke-virtual {v15, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v9, 0x64

    const/4 v14, 0x5

    if-eqz v0, :cond_9f

    invoke-virtual {v15, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1, v9}, Lcn/workbuddy/r1client/R1Lights;->clampInt(Ljava/lang/String;II)I

    move-result v0

    const/16 v1, 0x41

    invoke-static {v11, v1, v0}, Lcn/workbuddy/r1client/R1Lights;->sendRaw(III)V

    const/4 v1, 0x2

    aput v0, v13, v1

    invoke-static {v13}, Lcn/workbuddy/r1client/R1Lights;->ambSave([I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambErr()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9f
    const-string v0, "chroma:"

    invoke-virtual {v15, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_df

    const/4 v0, 0x7

    invoke-virtual {v15, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1, v9}, Lcn/workbuddy/r1client/R1Lights;->clampInt(Ljava/lang/String;II)I

    move-result v0

    const/16 v1, 0x42

    invoke-static {v11, v1, v0}, Lcn/workbuddy/r1client/R1Lights;->sendRaw(III)V

    const/4 v1, 0x3

    aput v0, v13, v1

    invoke-static {v13}, Lcn/workbuddy/r1client/R1Lights;->ambSave([I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambErr()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_df
    const-string v0, "mode:"

    invoke-virtual {v15, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_136

    invoke-virtual {v15, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2, v11}, Lcn/workbuddy/r1client/R1Lights;->clampInt(Ljava/lang/String;II)I

    move-result v0

    const/16 v2, 0x44

    invoke-static {v11, v2, v0}, Lcn/workbuddy/r1client/R1Lights;->sendRaw(III)V

    const/4 v2, 0x1

    aput v0, v13, v2

    invoke-static {v13}, Lcn/workbuddy/r1client/R1Lights;->ambSave([I)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcn/workbuddy/r1client/R1Lights;->AMB_MODE_NAMES:[Ljava/lang/String;

    aget-object v4, v3, v0

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v0, v3, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff08\u26a0 \u539f\u5382 player \u6ca1\u5b9e\u73b0 68\uff0c\u53ea\u6709\u5c0f\u98de\u9b54\u6539\u7248\u624d\u6709\u6548\u679c\u6a21\u5f0f\uff0c\u5b9e\u6d4b\u706f\u4e0d\u4f1a\u53d8\uff09"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambErr()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_136
    const-string v0, "color:"

    invoke-virtual {v15, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_186

    const/4 v0, 0x6

    invoke-virtual {v15, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->parseColor(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_14c

    const-string v0, "\u989c\u8272\u683c\u5f0f\u4e0d\u5bf9\uff08\u8981 #66CCFF \u6216\u5341\u8fdb\u5236\u6574\u6570\uff09"

    return-object v0

    :cond_14c
    const/16 v1, 0x46

    invoke-static {v11, v1, v0}, Lcn/workbuddy/r1client/R1Lights;->sendRaw(III)V

    aput v0, v13, v11

    invoke-static {v13}, Lcn/workbuddy/r1client/R1Lights;->ambSave([I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->hex6(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff08\u26a0 \u539f\u5382 player \u6ca1\u5b9e\u73b0 70\uff0c\u53ea\u6709\u5c0f\u98de\u9b54\u6539\u7248\u8ba4\uff09"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambErr()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_186
    const-string v0, "raw:"

    invoke-virtual {v15, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d2

    invoke-virtual {v15, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    array-length v2, v0

    const/4 v4, 0x1

    if-le v2, v4, :cond_1b2

    aget-object v0, v0, v4

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_1b3

    :cond_1b2
    const/4 v0, 0x0

    :goto_1b3
    invoke-static {v11, v1, v0}, Lcn/workbuddy/r1client/R1Lights;->sendRaw(III)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " arg2="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambErr()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1d2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff08on|off|luma:N|chroma:N|mode:N|color:RRGGBB|state\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1e4
    :goto_1e4
    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1ec

    const/4 v1, 0x1

    goto :goto_1ed

    :cond_1ec
    const/4 v1, 0x0

    :goto_1ed
    const/16 v2, 0x40

    invoke-static {v11, v2, v1}, Lcn/workbuddy/r1client/R1Lights;->sendRaw(III)V

    const/4 v2, 0x0

    aput v1, v13, v2

    invoke-static {v13}, Lcn/workbuddy/r1client/R1Lights;->ambSave([I)V

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1fc

    goto :goto_1fd

    :cond_1fc
    move-object v0, v9

    :goto_1fd
    move-object/from16 v2, v17

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v16

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    if-ne v1, v2, :cond_213

    const-string v1, "\u6253\u5f00"

    goto :goto_215

    :cond_213
    const-string v1, "\u5173\u95ed"

    :goto_215
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambErr()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_223
    .catchall {:try_start_55 .. :try_end_223} :catchall_224

    return-object v0

    :catchall_224
    move-exception v0

    const-string v1, "ambient \u51fa\u9519: "

    .line 0
    invoke-static {v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static ambientMcp(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 7

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->ready:Z

    if-nez v0, :cond_15

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u706f\u603b\u7ebf\u6ca1\u8d77\u6765: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->why:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_15
    const-string v0, "state"

    if-eqz p0, :cond_f0

    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-nez v1, :cond_21

    goto/16 :goto_f0

    :cond_21
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "on"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "\uff1b"

    if-eqz v3, :cond_49

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    invoke-static {v3, v5}, Lcn/workbuddy/r1client/R1Lights;->parseOnOff(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3d

    goto :goto_3f

    :cond_3d
    const-string v2, "off"

    :goto_3f
    invoke-static {v2}, Lcn/workbuddy/r1client/R1Lights;->ambient(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_49
    const-string v2, "mode"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6e

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "mode:"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x0

    invoke-virtual {p0, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/R1Lights;->ambient(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6e
    const-string v2, "luma"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_94

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "luma:"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v5, 0x64

    invoke-virtual {p0, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/R1Lights;->ambient(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_94
    const-string v2, "chroma"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b9

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "chroma:"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x4

    invoke-virtual {p0, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/R1Lights;->ambient(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b9
    const-string v2, "color"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e1

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_e1

    const-string v2, "color:"

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/R1Lights;->ambient(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_e1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_ef

    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->ambient(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_ef
    return-object p0

    :cond_f0
    :goto_f0
    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->ambient(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static ambientModeNames()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->AMB_MODE_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method public static ambientState()Lorg/json/JSONObject;
    .registers 7

    const-string v0, "#"

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambLoad()[I

    move-result-object v2

    :try_start_b
    const-string v3, "ready"

    sget-boolean v4, Lcn/workbuddy/r1client/R1Lights;->ready:Z

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "on"

    const/4 v4, 0x0

    aget v4, v2, v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "mode"

    const/4 v4, 0x1

    aget v5, v2, v4

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "luma"

    const/4 v5, 0x2

    aget v5, v2, v5

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "chroma"

    const/4 v5, 0x3

    aget v5, v2, v5

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "color"

    const/4 v5, 0x4

    aget v6, v2, v5

    invoke-virtual {v1, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    aget v3, v2, v4

    if-ltz v3, :cond_4a

    sget-object v4, Lcn/workbuddy/r1client/R1Lights;->AMB_MODE_NAMES:[Ljava/lang/String;

    array-length v6, v4

    if-ge v3, v6, :cond_4a

    const-string v6, "modeName"

    aget-object v3, v4, v3

    invoke-virtual {v1, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4a
    aget v3, v2, v5

    if-ltz v3, :cond_65

    const-string v3, "colorHex"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v0, v2, v5

    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->hex6(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_65
    .catchall {:try_start_b .. :try_end_65} :catchall_65

    :catchall_65
    :cond_65
    return-object v1
.end method

.method private static busyEnabled()Z
    .registers 4

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->enabled()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    const/4 v0, 0x1

    :try_start_9
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/R1Lights;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "busy_light_off"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_1a
    .catchall {:try_start_9 .. :try_end_1a} :catchall_1b

    xor-int/2addr v0, v1

    :catchall_1b
    return v0
.end method

.method public static busyOff()V
    .registers 2

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->enabled()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/16 v0, 0xcb

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    const-string v0, "light \u64ad\u62a5\u706f off"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static busyOn()V
    .registers 2

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->busyEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->cancelOff()V

    const-wide/16 v0, 0x0

    sput-wide v0, Lcn/workbuddy/r1client/R1Lights;->sAnimTs:J

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->wakeupAllOff()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->pickOff()V

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    const/16 v1, 0xcb

    invoke-static {v1, v0}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    const-string v0, "light \u64ad\u62a5\u706f on (loading)"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method private static cancelOff()V
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->sHandler:Landroid/os/Handler;

    if-eqz v0, :cond_9

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->offTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_9
    return-void
.end method

.method private static clampInt(Ljava/lang/String;II)I
    .registers 3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-ge p0, p1, :cond_b

    goto :goto_c

    :cond_b
    move p1, p0

    :goto_c
    if-le p1, p2, :cond_f

    goto :goto_10

    :cond_f
    move p2, p1

    :goto_10
    return p2
.end method

.method private static clearAllEffects()V
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1f

    sget-object v2, Lcn/workbuddy/r1client/R1Lights;->CLEAR_IDS:[I

    array-length v3, v2

    const/4 v4, 0x0

    :goto_9
    if-ge v4, v3, :cond_14

    aget v5, v2, v4

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_14
    if-eqz v1, :cond_19

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1c

    :cond_19
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->wakeupAllOff()V

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1f
    return-void
.end method

.method public static debug(Ljava/lang/String;)Ljava/lang/String;
    .registers 18

    move-object/from16 v0, p0

    const-string v1, " arg2="

    const-string v2, " -> index="

    const-string v3, "raw arg1="

    const-string v4, "\u5355\u9897\u76f4\u5199 \u7b2c"

    const-string v5, "angle="

    const-string v6, "\u5355\u9897\u76f4\u5199 \u706d\uff08\u7b2c"

    const-string v7, "light debug raw arg1="

    const-string v8, "light debug pick="

    const-string v9, "unknown v="

    const-string v10, "light debug angle="

    const-string v11, "light debug idx="

    const-string v12, "\u8046\u542c\u706f on\uff08index="

    sget-boolean v13, Lcn/workbuddy/r1client/R1Lights;->ready:Z

    if-nez v13, :cond_2f

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "lights not ready: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->why:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2f
    const/4 v13, 0x0

    const-string v14, "\u62fe\u97f3\u706f index="

    if-eqz v0, :cond_1ea

    :try_start_34
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v15

    if-eqz v15, :cond_1ea

    const-string v15, "wake"

    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_44

    goto/16 :goto_1ea

    :cond_44
    const-string v15, "listen"

    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    move-object/from16 v16, v9

    const/4 v9, 0x1

    if-eqz v15, :cond_6c

    sput-boolean v13, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    const-wide/16 v0, 0x0

    sput-wide v0, Lcn/workbuddy/r1client/R1Lights;->sAnimTs:J

    invoke-static {v9}, Lcn/workbuddy/r1client/R1Lights;->setListening(Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\uff0c\u5b8c\u6574\u52a8\u753b\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_6c
    const-string v12, "state"

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_79

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->state()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_79
    const-string v12, "idle"

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8a

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->cancelOff()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->offNow()V

    const-string v0, "\u8046\u542c\u706f off"

    return-object v0

    :cond_8a
    const-string v12, "busy"

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_98

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->busyOn()V

    const-string v0, "\u64ad\u62a5\u706f(loading) on"

    return-object v0

    :cond_98
    const-string v12, "off"

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_a6

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->allOff()V

    const-string v0, "\u5168\u706d"

    return-object v0

    :cond_a6
    const-string v12, "wipe"

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_b3

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->wipe()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b3
    const-string v12, "idx:"

    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    const/4 v15, 0x4

    if-eqz v12, :cond_ea

    invoke-virtual {v0, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    invoke-static {v0, v13}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\uff08\u624b\u52a8\uff09"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_ea
    const-string v11, "angle:"

    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_12e

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->toIndex(I)I

    move-result v1

    sput v0, Lcn/workbuddy/r1client/R1Lights;->lastAngle:I

    sput v1, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    invoke-static {v1, v13}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_12e
    const-string v2, "raw:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_17a

    invoke-virtual {v0, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v2, v0, v13

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    array-length v4, v0

    if-le v4, v9, :cond_14f

    aget-object v0, v0, v9

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    :cond_14f
    invoke-static {v2, v13}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_17a
    const-string v1, "pick:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b3

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v13, Lcn/workbuddy/r1client/R1Lights;->sPickIdx:I

    invoke-static {v0, v9}, Lcn/workbuddy/r1client/R1Lights;->pick(IZ)V

    sput v0, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u9897\uff08\u4e0d\u64ad\u52a8\u753b\uff0c\u7ecf player :8080\uff09"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1b3
    const-string v1, "pickoff"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d6

    sget v0, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    if-lez v0, :cond_1c1

    sget v9, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    :cond_1c1
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->pickOff()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\u9897\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1d6
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v16

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (wake|listen|idle|busy|off|wipe|state|idx:N|angle:N|raw:A1:A2|pick:N|pickoff)"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1ea
    :goto_1ea
    sput-boolean v13, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    const/4 v0, 0x0

    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->onWakeup(Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " angle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcn/workbuddy/r1client/R1Lights;->lastAngle:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_208
    .catchall {:try_start_34 .. :try_end_208} :catchall_209

    return-object v0

    :catchall_209
    move-exception v0

    const-string v1, "light debug failed: "

    .line 0
    invoke-static {v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static enabled()Z
    .registers 4

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->ready:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->app:Landroid/content/Context;

    if-nez v0, :cond_a

    goto :goto_20

    :cond_a
    :try_start_a
    new-instance v0, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/R1Lights;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "lights_off"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_1b
    .catchall {:try_start_a .. :try_end_1b} :catchall_1e

    if-eqz v0, :cond_1e

    return v1

    :catchall_1e
    :cond_1e
    const/4 v0, 0x1

    return v0

    :cond_20
    :goto_20
    return v1
.end method

.method private static findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;
    .registers 9

    move-object v0, p0

    :goto_1
    if-eqz v0, :cond_58

    const-class v1, Ljava/lang/Object;

    if-eq v0, v1, :cond_58

    const/4 v1, 0x0

    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    :goto_d
    array-length v4, v2

    if-ge v3, v4, :cond_31

    aget-object v4, v2, v3

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    aget-object v4, v2, v3

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v4, v4

    if-ne v4, p2, :cond_2e

    aget-object v4, v2, v3

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    aget-object p0, v2, v3
    :try_end_2d
    .catchall {:try_start_8 .. :try_end_2d} :catchall_31

    return-object p0

    :cond_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :catchall_31
    :cond_31
    :try_start_31
    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    :goto_35
    array-length v3, v2

    if-ge v1, v3, :cond_53

    aget-object v3, v2, v1

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_50

    aget-object v3, v2, v1

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v3

    array-length v3, v3

    if-ne v3, p2, :cond_50

    aget-object p0, v2, v1
    :try_end_4f
    .catchall {:try_start_31 .. :try_end_4f} :catchall_53

    return-object p0

    :cond_50
    add-int/lit8 v1, v1, 0x1

    goto :goto_35

    :catchall_53
    :cond_53
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_1

    :cond_58
    new-instance v0, Ljava/lang/NoSuchMethodException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " on "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static forceBlackTop()V
    .registers 2

    const/4 v0, 0x0

    const/16 v1, 0x1f9

    invoke-static {v1, v0}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    const/4 v0, 0x1

    invoke-static {v1, v0}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    return-void
.end method

.method private static hex6(I)Ljava/lang/String;
    .registers 3

    const v0, 0xffffff

    and-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    :goto_c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-ge v0, v1, :cond_1a

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_c

    :cond_1a
    return-object p0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 11

    const-string v0, ")"

    const-string v1, "R1Lights"

    const-string v2, "light init ok: msgcenter \u76f4\u53d1 (indexProcessor="

    const-string v3, "lights ready via msgcenter (indexProcessor="

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcn/workbuddy/r1client/R1Lights;->app:Landroid/content/Context;

    const/4 p0, 0x0

    :try_start_f
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v4, Lcn/workbuddy/r1client/R1Lights;->sHandler:Landroid/os/Handler;
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_1b

    goto :goto_1d

    :catchall_1b
    sput-object p0, Lcn/workbuddy/r1client/R1Lights;->sHandler:Landroid/os/Handler;

    :goto_1d
    const/4 v4, 0x0

    :try_start_1e
    const-string v5, "com.phicomm.speaker.device.utils.PhicommMessageManager"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "messageCenter"

    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/Class;

    const-class v9, Landroid/content/Context;

    aput-object v9, v8, v4

    invoke-virtual {v5, v6, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v7, [Ljava/lang/Object;

    sget-object v8, Lcn/workbuddy/r1client/R1Lights;->app:Landroid/content/Context;

    aput-object v8, v6, v4

    invoke-virtual {v5, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    sput-object v5, Lcn/workbuddy/r1client/R1Lights;->msgMgr:Ljava/lang/Object;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "sendMessage"

    const/4 v8, 0x4

    invoke-static {v5, v6, v8}, Lcn/workbuddy/r1client/R1Lights;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v5

    sput-object v5, Lcn/workbuddy/r1client/R1Lights;->mSend:Ljava/lang/reflect/Method;
    :try_end_4a
    .catchall {:try_start_1e .. :try_end_4a} :catchall_99

    :try_start_4a
    const-string v5, "com.phicomm.speaker.device.custom.lights.PhicommLightIndexProcessor"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "getIndex"

    new-array v8, v7, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v4

    invoke-virtual {v5, v6, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    sput-object v5, Lcn/workbuddy/r1client/R1Lights;->mGetIndex:Ljava/lang/reflect/Method;
    :try_end_5e
    .catchall {:try_start_4a .. :try_end_5e} :catchall_5f

    goto :goto_61

    :catchall_5f
    :try_start_5f
    sput-object p0, Lcn/workbuddy/r1client/R1Lights;->mGetIndex:Ljava/lang/reflect/Method;

    :goto_61
    sput-boolean v7, Lcn/workbuddy/r1client/R1Lights;->ready:Z

    const-string p0, "ok"

    sput-object p0, Lcn/workbuddy/r1client/R1Lights;->why:Ljava/lang/String;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcn/workbuddy/r1client/R1Lights;->mGetIndex:Ljava/lang/reflect/Method;

    if-eqz v3, :cond_72

    const/4 v3, 0x1

    goto :goto_73

    :cond_72
    const/4 v3, 0x0

    :goto_73
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcn/workbuddy/r1client/R1Lights;->mGetIndex:Ljava/lang/reflect/Method;

    if-eqz v2, :cond_8a

    goto :goto_8b

    :cond_8a
    const/4 v7, 0x0

    :goto_8b
    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_98
    .catchall {:try_start_5f .. :try_end_98} :catchall_99

    goto :goto_ba

    :catchall_99
    move-exception p0

    sput-boolean v4, Lcn/workbuddy/r1client/R1Lights;->ready:Z

    const-string v0, ""

    .line 0
    invoke-static {v0, p0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 0
    sput-object v0, Lcn/workbuddy/r1client/R1Lights;->why:Ljava/lang/String;

    const-string v0, "lights init failed"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "light init FAILED: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :goto_ba
    :try_start_ba
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcn/workbuddy/r1client/R1Lights$4;

    invoke-direct {v0}, Lcn/workbuddy/r1client/R1Lights$4;-><init>()V

    const-wide/16 v1, 0xbb8

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_cd
    .catchall {:try_start_ba .. :try_end_cd} :catchall_cd

    :catchall_cd
    return-void
.end method

.method private static isPickup(I)Z
    .registers 3

    const/4 v0, 0x1

    if-lt p0, v0, :cond_7

    const/16 v1, 0x18

    if-le p0, v1, :cond_d

    :cond_7
    const/16 v1, 0xcb

    if-ne p0, v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :cond_d
    :goto_d
    return v0
.end method

.method public static keepListening()V
    .registers 0

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->cancelOff()V

    return-void
.end method

.method private static kv(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 3

    invoke-static {p0, p1}, Lcn/workbuddy/r1client/R1Lights;->kvStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_7

    return p2

    :cond_7
    :try_start_7
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_10

    return p0

    :catchall_10
    return p2
.end method

.method private static kvStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_19

    const/4 p0, 0x0

    return-object p0

    :cond_19
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x1

    move v0, p1

    :goto_21
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_42

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x20

    if-eq v1, v2, :cond_42

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0xa

    if-eq v1, v2, :cond_42

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0xd

    if-eq v1, v2, :cond_42

    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    :cond_42
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ledWrite(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/workbuddy/r1client/R1Lights$3;

    invoke-direct {v1, p0, p1}, Lcn/workbuddy/r1client/R1Lights$3;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "r1-night-amb"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static listenEnabled()Z
    .registers 4

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->enabled()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    const/4 v0, 0x1

    :try_start_9
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/R1Lights;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "listen_light_off"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_1a
    .catchall {:try_start_9 .. :try_end_1a} :catchall_1b

    xor-int/2addr v0, v1

    :catchall_1b
    return v0
.end method

.method public static listening()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    return v0
.end method

.method public static mcp(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 4

    const-string v0, "unknown light tool: "

    :try_start_2
    const-string v1, "ambient"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-static {p1}, Lcn/workbuddy/r1client/R1Lights;->ambientMcp(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f
    const-string v1, "night"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-static {p1}, Lcn/workbuddy/r1client/R1Lights;->nightMcp(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_28
    .catchall {:try_start_2 .. :try_end_28} :catchall_29

    return-object p0

    :catchall_29
    move-exception p0

    const-string p1, "ERR "

    .line 0
    invoke-static {p1, p0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static night(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const-string v0, "state"

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    :cond_a
    move-object p0, v0

    :cond_b
    const-string v1, "on"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "\uff09"

    if-eqz v1, :cond_28

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightApplySel()V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u591c\u706f\u5df2\u5f00\uff08"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->selText()Ljava/lang/String;

    move-result-object v0

    .line 0
    invoke-static {p0, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_28
    const-string v1, "off"

    .line 0
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_44

    invoke-static {v3, v3}, Lcn/workbuddy/r1client/R1Lights;->nightApply(ZZ)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u591c\u706f\u5df2\u5173\uff0c\u706f\u6548\u6062\u590d\u6b63\u5e38\uff08\u8bb0\u4f4f\u7684\u662f\uff1a"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->selText()Ljava/lang/String;

    move-result-object v0

    .line 0
    invoke-static {p0, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_44
    const-string v1, "part:"

    .line 0
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x5

    if-eqz v1, :cond_98

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/R1Lights;->normSel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->saveNightCfg()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightOn()Z

    move-result p0

    if-eqz p0, :cond_86

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightApplySel()V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u591c\u706f\u6539\u4eae\u300c"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->selText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u300d"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightStateTail()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_86
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u5df2\u8bb0\u4e0b\uff1a\u4e0b\u6b21\u5f00\u591c\u706f\u4eae\u300c"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->selText()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u300d\uff08\u5f53\u524d\u591c\u706f\u662f\u5173\u7740\u7684\uff0c\u6ca1\u6709\u70b9\u706f\uff09"

    .line 0
    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_98
    const-string v1, "top:"

    .line 0
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v4, 0x1

    const/4 v5, 0x4

    if-eqz v1, :cond_ba

    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v4}, Lcn/workbuddy/r1client/R1Lights;->parseOnOff(Ljava/lang/String;Z)Z

    move-result p0

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/R1Lights;->nightApply(ZZ)V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->syncSel()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->saveNightCfg()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightState()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_ba
    const-string v1, "amb:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_da

    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v4}, Lcn/workbuddy/r1client/R1Lights;->parseOnOff(Ljava/lang/String;Z)Z

    move-result p0

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightTop:Z

    invoke-static {v0, p0}, Lcn/workbuddy/r1client/R1Lights;->nightApply(ZZ)V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->syncSel()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->saveNightCfg()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightState()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_da
    const-string v1, "color:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_124

    const/4 v0, 0x6

    :try_start_e3
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    long-to-int p0, v0

    const v0, 0xffffff

    and-int/2addr p0, v0

    sput p0, Lcn/workbuddy/r1client/R1Lights;->sNightColor:I
    :try_end_f8
    .catchall {:try_start_e3 .. :try_end_f8} :catchall_121

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->saveNightCfg()V

    sget-boolean p0, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    if-eqz p0, :cond_105

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambClear()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambWrite()V

    :cond_105
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u591c\u706f\u989c\u8272 #"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lcn/workbuddy/r1client/R1Lights;->sNightColor:I

    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->hex6(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightStateTail()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_121
    const-string p0, "\u989c\u8272\u683c\u5f0f\u4e0d\u5bf9\uff08\u8981 RRGGBB\uff0c\u5982 FF8C1A\uff09"

    return-object p0

    :cond_124
    const-string v1, "luma:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_175

    :try_start_12c
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    sput p0, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I
    :try_end_13a
    .catchall {:try_start_12c .. :try_end_13a} :catchall_172

    sget p0, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    if-gez p0, :cond_140

    sput v3, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    :cond_140
    sget p0, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    const/16 v0, 0x64

    if-le p0, v0, :cond_148

    sput v0, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    :cond_148
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->saveNightCfg()V

    sget-boolean p0, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    if-eqz p0, :cond_155

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambClear()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambWrite()V

    :cond_155
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u591c\u706f\u4eae\u5ea6 "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightStateTail()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_172
    const-string p0, "\u4eae\u5ea6\u4e0d\u662f\u6570\u5b57"

    return-object p0

    :cond_175
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_180

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightState()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_180
    const-string p0, "\u591c\u706f\uff1aon | off | top:1|0 | amb:1|0 | color:RRGGBB | luma:N(0..100) | state"

    return-object p0
.end method

.method private static nightApply(ZZ)V
    .registers 5

    const-string v0, "light \u591c\u706f on\uff1atop="

    sput-boolean p0, Lcn/workbuddy/r1client/R1Lights;->sNightTop:Z

    sput-boolean p1, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->saveNightCfg()V

    const/4 v1, 0x1

    sput-boolean v1, Lcn/workbuddy/r1client/R1Lights;->sNightBypass:Z

    const/4 v1, 0x0

    :try_start_d
    sput-boolean v1, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->clearAllEffects()V

    if-nez p0, :cond_2a

    if-nez p1, :cond_2a

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->forceBlackTop()V

    invoke-static {v1}, Lcn/workbuddy/r1client/R1Lights;->topWrite(I)V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambBack()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->restoreAmbientLater()V

    const-string p0, "light \u591c\u706f off\uff08\u706f\u6548\u6062\u590d\u6b63\u5e38\uff09"

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_79

    sput-boolean v1, Lcn/workbuddy/r1client/R1Lights;->sNightBypass:Z

    return-void

    :cond_2a
    if-eqz p0, :cond_2f

    :try_start_2c
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->stopPickup()V

    :cond_2f
    if-eqz p0, :cond_35

    const v2, 0xffffff

    goto :goto_36

    :cond_35
    const/4 v2, 0x0

    :goto_36
    invoke-static {v2}, Lcn/workbuddy/r1client/R1Lights;->topWrite(I)V

    if-eqz p1, :cond_3f

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambWrite()V

    goto :goto_42

    :cond_3f
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambBack()V

    :goto_42
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " amb="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " color=#"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p0, Lcn/workbuddy/r1client/R1Lights;->sNightColor:I

    invoke-static {p0}, Lcn/workbuddy/r1client/R1Lights;->hex6(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " luma="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p0, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "%"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_76
    .catchall {:try_start_2c .. :try_end_76} :catchall_79

    sput-boolean v1, Lcn/workbuddy/r1client/R1Lights;->sNightBypass:Z

    return-void

    :catchall_79
    move-exception p0

    sput-boolean v1, Lcn/workbuddy/r1client/R1Lights;->sNightBypass:Z

    throw p0
.end method

.method private static nightApplySel()V
    .registers 2

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->selTop()Z

    move-result v0

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->selAmb()Z

    move-result v1

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/R1Lights;->nightApply(ZZ)V

    return-void
.end method

.method private static nightFile()Ljava/io/File;
    .registers 3

    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->app:Landroid/content/Context;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_13

    :cond_6
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "night.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_13
    return-object v0
.end method

.method public static nightJson()Lorg/json/JSONObject;
    .registers 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "top"

    sget-boolean v2, Lcn/workbuddy/r1client/R1Lights;->sNightTop:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "amb"

    sget-boolean v2, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "on"

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightOn()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "part"

    sget-object v2, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "color"

    sget v2, Lcn/workbuddy/r1client/R1Lights;->sNightColor:I

    invoke-static {v2}, Lcn/workbuddy/r1client/R1Lights;->hex6(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "luma"

    sget v2, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_35
    .catchall {:try_start_5 .. :try_end_35} :catchall_35

    :catchall_35
    return-object v0
.end method

.method private static nightMcp(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 9

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->ready:Z

    if-nez v0, :cond_15

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u706f\u603b\u7ebf\u6ca1\u8d77\u6765: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->why:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_15
    const-string v0, "state"

    if-eqz p0, :cond_12f

    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-nez v1, :cond_21

    goto/16 :goto_12f

    :cond_21
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "on"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-string v6, "\uff1b"

    if-eqz v3, :cond_49

    invoke-virtual {p0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v5}, Lcn/workbuddy/r1client/R1Lights;->parseOnOff(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3d

    goto :goto_3f

    :cond_3d
    const-string v2, "off"

    :goto_3f
    invoke-static {v2}, Lcn/workbuddy/r1client/R1Lights;->night(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_49
    const-string v2, "top"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_71

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "top:"

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5}, Lcn/workbuddy/r1client/R1Lights;->parseOnOff(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/R1Lights;->night(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_71
    const-string v2, "amb"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_99

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "amb:"

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5}, Lcn/workbuddy/r1client/R1Lights;->parseOnOff(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/R1Lights;->night(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_99
    const-string v2, "part"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "part:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "both"

    invoke-virtual {p0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/R1Lights;->night(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c3
    const-string v2, "color"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f9

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e1

    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    :cond_e1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "color:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/R1Lights;->night(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_f9
    const-string v2, "luma"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_11f

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "luma:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x1e

    invoke-virtual {p0, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/R1Lights;->night(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_11f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_12a

    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->night(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_12a
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_12f
    :goto_12f
    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->night(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static nightOn()Z
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightTop:Z

    if-nez v0, :cond_b

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    if-eqz v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method public static nightState()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u591c\u706f"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightOn()Z

    move-result v1

    if-eqz v1, :cond_10

    const-string v1, "\u5f00"

    goto :goto_12

    :cond_10
    const-string v1, "\u5173"

    :goto_12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff1a\u62fe\u97f3\u706f(\u987624\u9897)="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lcn/workbuddy/r1client/R1Lights;->sNightTop:Z

    const-string v2, "\u4eae"

    const-string v3, "\u706d"

    if-eqz v1, :cond_24

    move-object v1, v2

    goto :goto_25

    :cond_24
    move-object v1, v3

    :goto_25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u6c1b\u56f4\u706f(\u5e9515\u9897)="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    if-eqz v1, :cond_32

    goto :goto_33

    :cond_32
    move-object v2, v3

    :goto_33
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u4eae\u54ea\u4e00\u7ec4="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u989c\u8272=#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcn/workbuddy/r1client/R1Lights;->sNightColor:I

    invoke-static {v1}, Lcn/workbuddy/r1client/R1Lights;->hex6(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u4eae\u5ea6="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%(0..100)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static nightStateTail()Ljava/lang/String;
    .registers 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\uff08\u5f53\u524d"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    if-eqz v1, :cond_e

    const-string v1, "\u4eae\u7740"

    goto :goto_10

    :cond_e
    const-string v1, "\u706d\u7740"

    :goto_10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff0c\u4eae\u5ea6 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static normSel(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "top"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "amb"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const-string p0, "both"

    :cond_13
    :goto_13
    return-object p0
.end method

.method private static num(I)Ljava/lang/String;
    .registers 1

    if-gez p0, :cond_5

    const-string p0, "\u672a\u77e5"

    goto :goto_9

    :cond_5
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    :goto_9
    return-object p0
.end method

.method private static offNow()V
    .registers 2

    const-wide/16 v0, 0x0

    sput-wide v0, Lcn/workbuddy/r1client/R1Lights;->sAnimTs:J

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    if-nez v0, :cond_9

    return-void

    :cond_9
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->wakeupAllOff()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->pickOff()V

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    const-string v0, "light \u62fe\u97f3\u706f off\uff08not listening\uff09"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static onWakeup(Ljava/lang/Object;)V
    .registers 8

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->enabled()Z

    move-result v0

    const-string v1, ")"

    if-nez v0, :cond_16

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "light wakeup skip: enabled=false ("

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->why:Ljava/lang/String;

    .line 0
    invoke-static {p0, v0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_7a

    .line 0
    :cond_16
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->wakeEnabled()Z

    move-result v0

    if-nez v0, :cond_1f

    const-string p0, "light wakeup skip: wake_light_off"

    goto :goto_7a

    :cond_1f
    invoke-static {p0}, Lcn/workbuddy/r1client/R1Lights;->readDoa(Ljava/lang/Object;)I

    move-result p0

    const/4 v0, 0x1

    if-ltz p0, :cond_2d

    sput p0, Lcn/workbuddy/r1client/R1Lights;->lastAngle:I

    invoke-static {p0}, Lcn/workbuddy/r1client/R1Lights;->toIndex(I)I

    move-result v2

    goto :goto_35

    :cond_2d
    sget v2, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    if-lez v2, :cond_34

    sget v2, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    goto :goto_35

    :cond_34
    const/4 v2, 0x1

    :goto_35
    sget-boolean v3, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_40

    sget v3, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    if-ne v2, v3, :cond_40

    const/4 v3, 0x1

    goto :goto_41

    :cond_40
    const/4 v3, 0x0

    :goto_41
    sput v2, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->cancelOff()V

    if-nez v3, :cond_4d

    invoke-static {v2, v4}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    sput v4, Lcn/workbuddy/r1client/R1Lights;->sPickIdx:I

    :cond_4d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sput-wide v5, Lcn/workbuddy/r1client/R1Lights;->sAnimTs:J

    sput v4, Lcn/workbuddy/r1client/R1Lights;->sPickIdx:I

    sput-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "light \u62fe\u97f3\u706f on: index="

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " (DOA angle="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_71

    const-string p0, " (\u5df2\u4eae\u540c\u706f\u4f4d\uff0c\u8df3\u8fc7\u91cd\u64ad)"

    goto :goto_73

    :cond_71
    const-string p0, ""

    :goto_73
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_7a
    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method private static parseColor(Ljava/lang/String;)I
    .registers 3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_11
    :try_start_11
    const-string v0, "^[0-9]+$"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    const v1, 0xffffff

    if-eqz v0, :cond_22

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    and-int/2addr p0, v1

    return p0

    :cond_22
    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_28
    .catchall {:try_start_11 .. :try_end_28} :catchall_2a

    and-int/2addr p0, v1

    return p0

    :catchall_2a
    const/4 p0, -0x1

    return p0
.end method

.method private static parseOnOff(Ljava/lang/String;Z)Z
    .registers 3

    if-nez p0, :cond_3

    return p1

    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e

    return p1

    :cond_e
    const-string v0, "on"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_73

    const-string v0, "1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73

    const-string v0, "true"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_73

    const-string v0, "\u5f00"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73

    const-string v0, "\u4eae"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73

    const-string v0, "\u6253\u5f00"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    goto :goto_73

    :cond_3f
    const-string v0, "off"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_71

    const-string v0, "0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_71

    const-string v0, "false"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_71

    const-string v0, "\u5173"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_71

    const-string v0, "\u706d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_71

    const-string v0, "\u5173\u95ed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_70

    goto :goto_71

    :cond_70
    return p1

    :cond_71
    :goto_71
    const/4 p0, 0x0

    return p0

    :cond_73
    :goto_73
    const/4 p0, 0x1

    return p0
.end method

.method private static pick(IZ)V
    .registers 5

    if-eqz p1, :cond_9

    if-lez p0, :cond_8

    sget v0, Lcn/workbuddy/r1client/R1Lights;->sPickIdx:I

    if-ne p0, v0, :cond_e

    :cond_8
    return-void

    :cond_9
    sget v0, Lcn/workbuddy/r1client/R1Lights;->sPickIdx:I

    if-gtz v0, :cond_e

    return-void

    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://127.0.0.1:8080/api/act?op=led1&v="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_26

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "on:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_1e
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_32

    :cond_26
    if-lez p0, :cond_30

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "off:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_1e

    :cond_30
    const-string v1, "off"

    :goto_32
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_3c

    goto :goto_3d

    :cond_3c
    const/4 p0, 0x0

    :goto_3d
    sput p0, Lcn/workbuddy/r1client/R1Lights;->sPickIdx:I

    new-instance p0, Ljava/lang/Thread;

    new-instance p1, Lcn/workbuddy/r1client/R1Lights$5;

    invoke-direct {p1, v0}, Lcn/workbuddy/r1client/R1Lights$5;-><init>(Ljava/lang/String;)V

    const-string v0, "r1-light-pick"

    invoke-direct {p0, p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static pickOff()V
    .registers 1

    sget v0, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    if-lez v0, :cond_7

    sget v0, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    goto :goto_8

    :cond_7
    const/4 v0, 0x1

    :goto_8
    sput v0, Lcn/workbuddy/r1client/R1Lights;->sPickIdx:I

    const/4 v0, 0x0

    invoke-static {v0, v0}, Lcn/workbuddy/r1client/R1Lights;->pick(IZ)V

    return-void
.end method

.method private static readDoa(Ljava/lang/Object;)I
    .registers 7

    const/4 v0, -0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "engine"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcn/workbuddy/r1client/R1Lights;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_18

    return v0

    :cond_18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "config"

    invoke-static {v1, v2, v3}, Lcn/workbuddy/r1client/R1Lights;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_2b

    return v0

    :cond_2b
    const-string v1, "com.unisound.vui.engine.ANTEngineOption"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "ASR_FOURMIC_DOA_RESULT"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "getOption"

    const/4 v5, 0x1

    invoke-static {v2, v4, v5}, Lcn/workbuddy/r1client/R1Lights;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v1, v4, v3

    invoke-virtual {v2, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/lang/Integer;

    if-eqz v1, :cond_5a

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_59
    .catchall {:try_start_4 .. :try_end_59} :catchall_5b

    return p0

    :cond_5a
    return v0

    :catchall_5b
    move-exception p0

    const-string v1, "light DOA read failed: "

    .line 0
    invoke-static {v1, p0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    .line 0
    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return v0
.end method

.method private static restoreAmbientLater()V
    .registers 5

    :try_start_0
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->ambLoad()[I

    move-result-object v0

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_b

    return-void

    :cond_b
    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->sHandler:Landroid/os/Handler;

    if-nez v1, :cond_10

    return-void

    :cond_10
    new-instance v2, Lcn/workbuddy/r1client/R1Lights$2;

    invoke-direct {v2, v0}, Lcn/workbuddy/r1client/R1Lights$2;-><init>([I)V

    const-wide/16 v3, 0x384

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    goto :goto_25

    :catchall_1b
    move-exception v0

    const-string v1, "light \u6062\u590d\u6c1b\u56f4\u706f\u6392\u671f\u5931\u8d25: "

    .line 0
    invoke-static {v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 0
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :goto_25
    return-void
.end method

.method public static restoreNight()V
    .registers 7

    const-string v0, "light \u591c\u706f\u6062\u590d\uff08\u91cd\u542f\u7eed\u63a5\uff09\uff1atop="

    :try_start_2
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_a4

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_10

    goto/16 :goto_a4

    :cond_10
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int v3, v2

    new-array v2, v3, [B

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1c
    .catchall {:try_start_2 .. :try_end_1c} :catchall_a5

    :try_start_1c
    invoke-virtual {v3, v2}, Ljava/io/InputStream;->read([B)I
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_9f

    :try_start_1f
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    new-instance v1, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v2, "top"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcn/workbuddy/r1client/R1Lights;->kv(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    const-string v4, "amb"

    invoke-static {v1, v4, v3}, Lcn/workbuddy/r1client/R1Lights;->kv(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    const-string v5, "part"

    invoke-static {v1, v5}, Lcn/workbuddy/r1client/R1Lights;->kvStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_48

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcn/workbuddy/r1client/R1Lights;->normSel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    :cond_48
    const-string v5, "color"

    invoke-static {v1, v5}, Lcn/workbuddy/r1client/R1Lights;->kvStr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_61

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v5

    long-to-int v6, v5

    const v5, 0xffffff

    and-int/2addr v5, v6

    sput v5, Lcn/workbuddy/r1client/R1Lights;->sNightColor:I

    :cond_61
    const-string v5, "luma"

    const/16 v6, 0x1e

    invoke-static {v1, v5, v6}, Lcn/workbuddy/r1client/R1Lights;->kv(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    sput v1, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    sget v1, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    if-ltz v1, :cond_75

    sget v1, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    const/16 v5, 0x64

    if-le v1, v5, :cond_77

    :cond_75
    sput v6, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    :cond_77
    const/4 v1, 0x1

    if-eq v2, v1, :cond_7c

    if-ne v4, v1, :cond_af

    :cond_7c
    if-ne v2, v1, :cond_80

    const/4 v5, 0x1

    goto :goto_81

    :cond_80
    const/4 v5, 0x0

    :goto_81
    if-ne v4, v1, :cond_84

    const/4 v3, 0x1

    :cond_84
    invoke-static {v5, v3}, Lcn/workbuddy/r1client/R1Lights;->nightApply(ZZ)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " amb="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    goto :goto_af

    :catchall_9f
    move-exception v0

    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    throw v0
    :try_end_a4
    .catchall {:try_start_1f .. :try_end_a4} :catchall_a5

    :cond_a4
    :goto_a4
    return-void

    :catchall_a5
    move-exception v0

    const-string v1, "light \u591c\u706f\u6062\u590d\u5931\u8d25: "

    .line 0
    invoke-static {v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 0
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_af
    :goto_af
    return-void
.end method

.method private static saveNightCfg()V
    .registers 5

    const-string v0, "top="

    :try_start_2
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->nightFile()Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    new-instance v2, Ljava/io/FileOutputStream;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_69

    :try_start_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightTop:Z

    const/4 v4, 0x1

    if-eqz v0, :cond_1b

    const/4 v0, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    :goto_1c
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " amb="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    if-eqz v0, :cond_29

    const/4 v3, 0x1

    :cond_29
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " part="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " color="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lcn/workbuddy/r1client/R1Lights;->sNightColor:I

    invoke-static {v0}, Lcn/workbuddy/r1client/R1Lights;->hex6(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " luma="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lcn/workbuddy/r1client/R1Lights;->sNightLuma:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_60
    .catchall {:try_start_f .. :try_end_60} :catchall_64

    :try_start_60
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    goto :goto_69

    :catchall_64
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    throw v0
    :try_end_69
    .catchall {:try_start_60 .. :try_end_69} :catchall_69

    :catchall_69
    :goto_69
    return-void
.end method

.method private static scaleLuma(II)I
    .registers 5

    const/16 v0, 0x64

    if-gez p1, :cond_6

    const/4 p1, 0x0

    goto :goto_a

    :cond_6
    if-le p1, v0, :cond_a

    const/16 p1, 0x64

    :cond_a
    :goto_a
    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    mul-int v1, v1, p1

    div-int/2addr v1, v0

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    mul-int v2, v2, p1

    div-int/2addr v2, v0

    and-int/lit16 p0, p0, 0xff

    mul-int p0, p0, p1

    div-int/2addr p0, v0

    shl-int/lit8 p1, v1, 0x10

    shl-int/lit8 v0, v2, 0x8

    or-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static selAmb()Z
    .registers 2

    const-string v0, "both"

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "amb"

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    :goto_18
    return v0
.end method

.method private static selText()Ljava/lang/String;
    .registers 2

    const-string v0, "top"

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "\u53ea\u9876\u90e8\u62fe\u97f3\u706f"

    return-object v0

    :cond_d
    const-string v0, "amb"

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string v0, "\u53ea\u5e95\u90e8\u6c1b\u56f4\u706f"

    return-object v0

    :cond_1a
    const-string v0, "\u9876\u90e8\u62fe\u97f3\u706f + \u5e95\u90e8\u6c1b\u56f4\u706f"

    return-object v0
.end method

.method private static selTop()Z
    .registers 2

    const-string v0, "both"

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "top"

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    :goto_18
    return v0
.end method

.method private static send(II)V
    .registers 3

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightBypass:Z

    if-nez v0, :cond_23

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightTop:Z

    if-nez v0, :cond_c

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    if-eqz v0, :cond_23

    :cond_c
    const/16 v0, 0x1f7

    if-eq p0, v0, :cond_23

    const/16 v0, 0x1f9

    if-eq p0, v0, :cond_23

    const/16 v0, 0x1f8

    if-eq p0, v0, :cond_23

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightTop:Z

    if-nez v0, :cond_22

    invoke-static {p0}, Lcn/workbuddy/r1client/R1Lights;->isPickup(I)Z

    move-result v0

    if-nez v0, :cond_23

    :cond_22
    return-void

    :cond_23
    const/16 v0, 0x1000

    invoke-static {v0, p0, p1}, Lcn/workbuddy/r1client/R1Lights;->sendRaw(III)V

    return-void
.end method

.method private static sendRaw(III)V
    .registers 8

    :try_start_0
    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->mSend:Ljava/lang/reflect/Method;

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->msgMgr:Ljava/lang/Object;

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    const/4 v3, 0x0

    const/4 v4, 0x3

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    sput-object v3, Lcn/workbuddy/r1client/R1Lights;->lastErr:Ljava/lang/String;
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_26

    goto :goto_58

    :catchall_26
    move-exception v0

    const-string v1, ""

    .line 0
    invoke-static {v1, v0}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    .line 0
    sput-object v1, Lcn/workbuddy/r1client/R1Lights;->lastErr:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "light send FAIL what="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " arg1="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " arg2="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :goto_58
    return-void
.end method

.method public static setDormant(Z)V
    .registers 4

    xor-int/lit8 v0, p0, 0x1

    const/16 v1, 0x1000

    const/16 v2, 0x64

    invoke-static {v1, v2, v0}, Lcn/workbuddy/r1client/R1Lights;->sendRaw(III)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "R1Lights.setDormant("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "R1Lights"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static setListening(Z)V
    .registers 4

    if-eqz p0, :cond_4a

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->cancelOff()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->listenEnabled()Z

    move-result p0

    if-eqz p0, :cond_49

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->wakeEnabled()Z

    move-result p0

    if-eqz p0, :cond_49

    sget-boolean p0, Lcn/workbuddy/r1client/R1Lights;->ready:Z

    if-nez p0, :cond_16

    goto :goto_49

    :cond_16
    sget p0, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    const/4 v0, 0x1

    if-lez p0, :cond_1e

    sget p0, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    goto :goto_1f

    :cond_1e
    const/4 p0, 0x1

    :goto_1f
    sput p0, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    sget-boolean v1, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    if-eqz v1, :cond_26

    return-void

    :cond_26
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Lcn/workbuddy/r1client/R1Lights;->sAnimTs:J

    sput-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "light \u62fe\u97f3\u706f on\uff08listening index="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\uff0c\u5b8c\u6574\u52a8\u753b\uff09"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    goto :goto_67

    :cond_49
    :goto_49
    return-void

    :cond_4a
    sget-boolean p0, Lcn/workbuddy/r1client/R1Lights;->ready:Z

    if-eqz p0, :cond_67

    sget-boolean p0, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    if-nez p0, :cond_53

    goto :goto_67

    :cond_53
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->cancelOff()V

    sget-object p0, Lcn/workbuddy/r1client/R1Lights;->sHandler:Landroid/os/Handler;

    if-nez p0, :cond_5e

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->offNow()V

    return-void

    :cond_5e
    sget-object p0, Lcn/workbuddy/r1client/R1Lights;->sHandler:Landroid/os/Handler;

    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->offTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0xfa

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_67
    :goto_67
    return-void
.end method

.method public static state()Ljava/lang/String;
    .registers 7

    sget-wide v0, Lcn/workbuddy/r1client/R1Lights;->sAnimTs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v4, Lcn/workbuddy/r1client/R1Lights;->sAnimTs:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x1518

    sub-long/2addr v4, v0

    goto :goto_14

    :cond_13
    move-wide v4, v2

    :goto_14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-boolean v1, Lcn/workbuddy/r1client/R1Lights;->ready:Z

    if-eqz v1, :cond_25

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "ok:"

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_2c

    :cond_25
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "off:"

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_2c
    sget-object v6, Lcn/workbuddy/r1client/R1Lights;->why:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " listen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " idx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcn/workbuddy/r1client/R1Lights;->lastIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " pick="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcn/workbuddy/r1client/R1Lights;->sPickIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " animRest="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long v1, v4, v2

    if-lez v1, :cond_60

    move-wide v2, v4

    :cond_60
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->lastErr:Ljava/lang/String;

    if-eqz v1, :cond_78

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " err="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcn/workbuddy/r1client/R1Lights;->lastErr:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7a

    :cond_78
    const-string v1, ""

    :goto_7a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static stopPickup()V
    .registers 3

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    const-wide/16 v1, 0x0

    sput-wide v1, Lcn/workbuddy/r1client/R1Lights;->sAnimTs:J

    sput v0, Lcn/workbuddy/r1client/R1Lights;->sPickIdx:I

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->wakeupAllOff()V

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->pickOff()V

    const/16 v0, 0xcb

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    return-void
.end method

.method private static syncSel()V
    .registers 1

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightTop:Z

    if-eqz v0, :cond_b

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    if-eqz v0, :cond_b

    const-string v0, "both"

    goto :goto_11

    :cond_b
    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightTop:Z

    if-eqz v0, :cond_14

    const-string v0, "top"

    :goto_11
    sput-object v0, Lcn/workbuddy/r1client/R1Lights;->sNightSel:Ljava/lang/String;

    goto :goto_1b

    :cond_14
    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sNightAmb:Z

    if-eqz v0, :cond_1b

    const-string v0, "amb"

    goto :goto_11

    :cond_1b
    :goto_1b
    return-void
.end method

.method private static toIndex(I)I
    .registers 6

    sget-object v0, Lcn/workbuddy/r1client/R1Lights;->mGetIndex:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    if-eqz v0, :cond_1b

    :try_start_5
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_1a

    return p0

    :catchall_1a
    nop

    :cond_1b
    div-int/lit8 p0, p0, 0xf

    add-int/2addr p0, v1

    const/16 v0, 0x18

    if-le p0, v0, :cond_24

    add-int/lit8 p0, p0, -0x18

    :cond_24
    return p0
.end method

.method private static topWrite(I)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://127.0.0.1:8080/api/act?op=led1&v="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p0, :cond_c

    const-string p0, "topoff"

    goto :goto_1e

    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "top:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/workbuddy/r1client/R1Lights;->hex6(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1e
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u9876\u90e8"

    invoke-static {p0, v0}, Lcn/workbuddy/r1client/R1Lights;->ledWrite(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static wakeEnabled()Z
    .registers 4

    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->enabled()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    const/4 v0, 0x1

    :try_start_9
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/R1Lights;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "wake_light_off"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_1a
    .catchall {:try_start_9 .. :try_end_1a} :catchall_1b

    xor-int/2addr v0, v1

    :catchall_1b
    return v0
.end method

.method private static wakeupAllOff()V
    .registers 3

    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_2
    const/16 v2, 0x18

    if-gt v1, v2, :cond_c

    invoke-static {v1, v0}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_c
    return-void
.end method

.method public static wipe()Ljava/lang/String;
    .registers 7

    sget-boolean v0, Lcn/workbuddy/r1client/R1Lights;->ready:Z

    if-nez v0, :cond_15

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u706f\u603b\u7ebf\u6ca1\u8d77\u6765: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->why:Ljava/lang/String;

    :goto_d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_15
    invoke-static {}, Lcn/workbuddy/r1client/R1Lights;->cancelOff()V

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/R1Lights;->sListen:Z

    const/4 v1, 0x0

    :goto_1c
    const/4 v2, 0x6

    if-ge v1, v2, :cond_31

    sget-object v2, Lcn/workbuddy/r1client/R1Lights;->WIPE_IDS:[I

    array-length v3, v2

    const/4 v4, 0x0

    :goto_23
    if-ge v4, v3, :cond_2e

    aget v5, v2, v4

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lcn/workbuddy/r1client/R1Lights;->send(II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    :cond_2e
    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    :cond_31
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "light wipe\uff08"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcn/workbuddy/r1client/R1Lights;->WIPE_IDS:[I

    array-length v3, v1

    mul-int/lit8 v3, v3, 0x6

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u6761 close \u6e05 pending \u8865\u4f4d\u94fe\uff09"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u5df2\u53d1 "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u6761 close\u3002\u4ecd\u5e38\u4eae\u8bf4\u660e\u662f\u65e7\u8fdb\u7a0b\u6b8b\u7559\uff08owner pid \u4e0d\u662f\u6211\u4eec\uff09\u21d2 \u53ea\u80fd\u91cd\u542f\u97f3\u7bb1"

    goto :goto_d
.end method
