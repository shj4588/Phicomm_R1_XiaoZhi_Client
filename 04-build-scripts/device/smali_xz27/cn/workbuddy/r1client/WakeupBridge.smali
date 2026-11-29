.class public final Lcn/workbuddy/r1client/WakeupBridge;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final KILL_UNISOUND_AFTER_WAKEUP:Z = false

.field private static final TAG:Ljava/lang/String; = "R1CLIENT"

.field private static final TK_EP_RE:Ljava/util/regex/Pattern;

.field private static final TK_WORD_RE:Ljava/util/regex/Pattern;

.field public static final TYPE_WAKEUP:I = 0x2000000

.field private static tkLastKick:J

.field private static tkPrevTitle:Ljava/lang/String;


# instance fields
.field private final cb:Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;

.field private final ctx:Landroid/content/Context;

.field private dispatchMgr:Ljava/lang/Object;

.field private mRegister:Ljava/lang/reflect/Method;

.field private mUnregister:Ljava/lang/reflect/Method;

.field private final main:Landroid/os/Handler;

.field private receiverProxy:Ljava/lang/Object;

.field private volatile registered:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "\u58f0\u97f3\u5267|\u5e7f\u64ad\u5267|\u6709\u58f0\u4e66|\u6709\u58f0\u5c0f\u8bf4|\u6709\u58f0\u5267|\u542c\u4e66|\u8bc4\u4e66|\u8bc4\u5f39|\u76f8\u58f0|\u5355\u7530\u82b3|\u8881\u9614\u6210|\u90ed\u5fb7\u7eb2|\u4e8e\u8c26|\u5cb3\u4e91\u9e4f|\u5fb7\u4e91\u793e|\u7d2b\u895f|\u5934\u9640\u6e0a|\u9752\u96ea"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/workbuddy/r1client/WakeupBridge;->TK_WORD_RE:Ljava/util/regex/Pattern;

    const-string v0, "\u7b2c\\s*\\d+\\s*[\u96c6\u56de\u8bdd\u7ae0]|\u7b2c[\u4e00\u4e8c\u4e09\u56db\u4e94\u516d\u4e03\u516b\u4e5d\u5341\u767e\u5343]+\\s*[\u96c6\u56de\u8bdd\u7ae0]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/workbuddy/r1client/WakeupBridge;->TK_EP_RE:Ljava/util/regex/Pattern;

    const-string v0, ""

    sput-object v0, Lcn/workbuddy/r1client/WakeupBridge;->tkPrevTitle:Ljava/lang/String;

    const-wide/16 v0, 0x0

    sput-wide v0, Lcn/workbuddy/r1client/WakeupBridge;->tkLastKick:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/workbuddy/r1client/WakeupBridge;->main:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcn/workbuddy/r1client/WakeupBridge;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcn/workbuddy/r1client/WakeupBridge;->cb:Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;

    return-void
.end method

.method static synthetic access$000(Lcn/workbuddy/r1client/WakeupBridge;Ljava/lang/reflect/Method;[Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcn/workbuddy/r1client/WakeupBridge;->handleMessage(Ljava/lang/reflect/Method;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 1

    invoke-static {p0}, Lcn/workbuddy/r1client/WakeupBridge;->primitiveDefault(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcn/workbuddy/r1client/WakeupBridge;)Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/WakeupBridge;->cb:Lcn/workbuddy/r1client/WakeupBridge$OnWakeup;

    return-object p0
.end method

.method private static dumpMethods(Ljava/lang/Class;)V
    .registers 7

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_23

    aget-object v2, p0, v1

    const-string v3, "R1CLIENT"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  method: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_23

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :catchall_23
    :cond_23
    return-void
.end method

.method private static extractWakupWord(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "unknown"

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    const-string v1, "\"wakeupWord\":\""

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_e

    return-object v0

    :cond_e
    add-int/lit8 v1, v1, 0xe

    const/16 v2, 0x22

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-gt v2, v1, :cond_19

    return-object v0

    :cond_19
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static findMethodByArgc(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;
    .registers 11

    move-object v0, p0

    :goto_1
    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    const-class v2, Ljava/lang/Object;

    if-eq v0, v2, :cond_2b

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    :goto_d
    if-ge v1, v3, :cond_26

    aget-object v4, v2, v1

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    array-length v5, v5

    if-ne v5, p2, :cond_23

    return-object v4

    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_26
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_1

    :cond_2b
    invoke-virtual {p0}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x0

    :goto_31
    if-ge v2, v0, :cond_57

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_3b
    if-ge v5, v4, :cond_54

    aget-object v6, v3, v5

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_51

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-ne v7, p2, :cond_51

    return-object v6

    :cond_51
    add-int/lit8 v5, v5, 0x1

    goto :goto_3b

    :cond_54
    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    :cond_57
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findRegister(Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 11

    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_4c

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "registerMessageReceiver"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_18

    goto :goto_48

    :cond_18
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x2

    if-eq v5, v6, :cond_21

    goto :goto_48

    :cond_21
    aget-object v5, v4, v1

    invoke-virtual {v5, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_32

    aget-object v5, v4, v6

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v5, v7, :cond_32

    const/4 v5, 0x1

    goto :goto_33

    :cond_32
    const/4 v5, 0x0

    :goto_33
    aget-object v7, v4, v1

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_42

    aget-object v4, v4, v6

    invoke-virtual {v4, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_42

    goto :goto_43

    :cond_42
    const/4 v6, 0x0

    :goto_43
    if-nez v5, :cond_4b

    if-eqz v6, :cond_48

    goto :goto_4b

    :cond_48
    :goto_48
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_4b
    :goto_4b
    return-object v3

    :cond_4c
    const/4 p0, 0x0

    return-object p0
.end method

.method private static guessIfaceFromMethod(Ljava/lang/Class;)Ljava/lang/Class;
    .registers 8

    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_5b

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "registerMessageReceiver"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_18

    goto :goto_58

    :cond_18
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x2

    if-eq v4, v5, :cond_21

    goto :goto_58

    :cond_21
    aget-object v4, v3, v1

    invoke-virtual {v4}, Ljava/lang/Class;->isInterface()Z

    move-result v4

    const-string v5, "R1CLIENT"

    if-eqz v4, :cond_3d

    aget-object p0, v3, v1

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "iface guessed from method sig (param0): "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    aget-object p0, v3, v1

    return-object p0

    :cond_3d
    const/4 v4, 0x1

    aget-object v6, v3, v4

    invoke-virtual {v6}, Ljava/lang/Class;->isInterface()Z

    move-result v6

    if-eqz v6, :cond_58

    aget-object p0, v3, v4

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "iface guessed from method sig (param1): "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    aget-object p0, v3, v4

    return-object p0

    :cond_58
    :goto_58
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_5b
    const/4 p0, 0x0

    return-object p0
.end method

.method private handleMessage(Ljava/lang/reflect/Method;[Ljava/lang/Object;)V
    .registers 8

    if-eqz p2, :cond_b3

    array-length v0, p2

    const/4 v1, 0x4

    if-ge v0, v1, :cond_8

    goto/16 :goto_b3

    :cond_8
    const/4 v0, 0x0

    aget-object v0, p2, v0

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcn/workbuddy/r1client/WakeupBridge;->toInt(Ljava/lang/Object;I)I

    move-result v0

    const/high16 v2, 0x2000000

    if-eq v0, v2, :cond_15

    return-void

    :cond_15
    const/4 v2, 0x3

    aget-object v2, p2, v2

    invoke-static {v2}, Lcn/workbuddy/r1client/WakeupBridge;->payloadToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[wakeup-bus] "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " what="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " arg1="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x1

    aget-object v0, p2, p1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " arg2="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x2

    aget-object v0, p2, v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " val="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "R1CLIENT"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v2, :cond_84

    const-string v0, "\"songName\""

    invoke-virtual {v2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_84

    aget-object p2, p2, p1

    invoke-static {p2, v1}, Lcn/workbuddy/r1client/WakeupBridge;->toInt(Ljava/lang/Object;I)I

    move-result p2

    if-ne p2, p1, :cond_84

    const-string p1, "songName"

    invoke-static {v2, p1}, Lcn/workbuddy/r1client/WakeupBridge;->jsonField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "singer"

    invoke-static {v2, p2}, Lcn/workbuddy/r1client/WakeupBridge;->jsonField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "music_id"

    invoke-static {v2, v0}, Lcn/workbuddy/r1client/WakeupBridge;->jsonField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, p1, v0}, Lcn/workbuddy/r1client/PlayerBridge;->onBusSong(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcn/workbuddy/r1client/WakeupBridge;->tailKickWatch(Ljava/lang/String;)V

    return-void

    :cond_84
    if-eqz v2, :cond_94

    const-string p1, "\"key\":\"wakeup\""

    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_94

    const-string p1, "[wakeup-bus] not a wakeup event, ignored"

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_94
    invoke-static {v2}, Lcn/workbuddy/r1client/WakeupBridge;->extractWakupWord(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "*** BUS WAKEUP: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p2, p0, Lcn/workbuddy/r1client/WakeupBridge;->main:Landroid/os/Handler;

    new-instance v0, Lcn/workbuddy/r1client/WakeupBridge$2;

    invoke-direct {v0, p0, p1}, Lcn/workbuddy/r1client/WakeupBridge$2;-><init>(Lcn/workbuddy/r1client/WakeupBridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_b3
    :goto_b3
    return-void
.end method

.method private static jsonField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, ""

    if-eqz p0, :cond_4f

    if-nez p1, :cond_7

    goto :goto_4f

    :cond_7
    const-string v1, "\""

    const-string v2, "\":\""

    .line 0
    invoke-static {v1, p1, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 0
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_16

    return-object v0

    :cond_16
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p1, v1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_20
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge p1, v1, :cond_4a

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x22

    if-ne v1, v2, :cond_2f

    goto :goto_4a

    :cond_2f
    const/16 v2, 0x5c

    if-ne v1, v2, :cond_44

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_44

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move p1, v2

    goto :goto_47

    :cond_44
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_47
    add-int/lit8 p1, p1, 0x1

    goto :goto_20

    :cond_4a
    :goto_4a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4f
    :goto_4f
    return-object v0
.end method

.method private static payloadToString(Ljava/lang/Object;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getValue"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1e

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_1d
    .catchall {:try_start_4 .. :try_end_1d} :catchall_1e

    return-object p0

    :catchall_1e
    :cond_1e
    :try_start_1e
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_1e .. :try_end_22} :catchall_23

    return-object p0

    :catchall_23
    return-object v0
.end method

.method private static primitiveDefault(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_5a

    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    if-eqz v1, :cond_5a

    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne p0, v1, :cond_e

    goto :goto_5a

    :cond_e
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p0, v1, :cond_15

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    :cond_15
    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x0

    if-ne p0, v1, :cond_1f

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    :cond_1f
    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne p0, v1, :cond_28

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    return-object p0

    :cond_28
    sget-object v1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne p0, v1, :cond_31

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    return-object p0

    :cond_31
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne p0, v1, :cond_3a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_3a
    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne p0, v1, :cond_45

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    :cond_45
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne p0, v1, :cond_4f

    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    :cond_4f
    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne p0, v1, :cond_5a

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_5a
    :goto_5a
    return-object v0
.end method

.method private static tailKickWatch(Ljava/lang/String;)V
    .registers 21

    move-object/from16 v0, p0

    const-string v1, "narrator"

    const-string v2, "R1CLIENT"

    const-string v3, "[tail-kick] loop-back: ep"

    const-string v4, "[tail-kick] book \""

    const-string v5, "[tail-kick] no book in \""

    const-string v6, "[tail-kick] prev \""

    const-string v7, "[tail-kick] recent push (manual play) => skip \""

    :try_start_10
    sget-object v8, Lcn/workbuddy/r1client/WakeupBridge;->tkPrevTitle:Ljava/lang/String;
    :try_end_12
    .catchall {:try_start_10 .. :try_end_12} :catchall_16e

    const-string v9, ""

    if-nez v0, :cond_18

    move-object v10, v9

    goto :goto_19

    :cond_18
    move-object v10, v0

    :goto_19
    :try_start_19
    sput-object v10, Lcn/workbuddy/r1client/WakeupBridge;->tkPrevTitle:Ljava/lang/String;

    if-eqz v8, :cond_16d

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    if-eqz v10, :cond_16d

    if-eqz v0, :cond_16d

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_2d

    goto/16 :goto_16d

    :cond_2d
    invoke-static {v8}, Lcn/workbuddy/r1client/WakeupBridge;->tkEpNo(Ljava/lang/String;)I

    move-result v10

    invoke-static/range {p0 .. p0}, Lcn/workbuddy/r1client/WakeupBridge;->tkEpNo(Ljava/lang/String;)I

    move-result v11

    const/4 v12, 0x1

    if-le v10, v12, :cond_16d

    if-lez v11, :cond_16d

    if-lt v11, v10, :cond_3e

    goto/16 :goto_16d

    :cond_3e
    invoke-static {v8}, Lcn/workbuddy/r1client/WakeupBridge;->tkLikely(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_45

    return-void

    :cond_45
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lcn/workbuddy/r1client/WakeupBridge;->tkLastKick:J

    sub-long v15, v13, v15

    const-wide/16 v17, 0x3a98

    cmp-long v19, v15, v17

    if-gez v19, :cond_54

    return-void

    :cond_54
    const-wide/16 v15, 0x7530

    invoke-static/range {v15 .. v16}, Lcn/workbuddy/r1client/PlayerBridge;->recentPushMs(J)Z

    move-result v15

    if-eqz v15, :cond_71

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\""

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_71
    invoke-static {v8}, Lcn/workbuddy/r1client/PlayerBridge;->isQueueTailTitle(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_8c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\" is not current queue tail => skip"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_8c
    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->queueTailBook()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_9c

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_a0

    :cond_9c
    invoke-static {v8}, Lcn/workbuddy/r1client/WakeupBridge;->tkBookOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_a0
    if-eqz v6, :cond_ae

    const-string v7, "\u3000"

    const-string v15, " "

    invoke-virtual {v6, v7, v15}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    :cond_ae
    if-eqz v6, :cond_159

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_159

    sget-object v7, Lcn/workbuddy/r1client/WakeupBridge;->TK_EP_RE:Ljava/util/regex/Pattern;

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v7, v15}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7

    if-eqz v7, :cond_cc

    goto/16 :goto_159

    :cond_cc
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v6}, Lcn/workbuddy/r1client/Prog;->findByName(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7
    :try_end_d5
    .catchall {:try_start_19 .. :try_end_d5} :catchall_16e

    const-string v8, "albumId"

    if-nez v7, :cond_db

    move-object v15, v9

    goto :goto_e3

    :cond_db
    :try_start_db
    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    :goto_e3
    if-eqz v7, :cond_144

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v16

    if-nez v16, :cond_ec

    goto :goto_144

    :cond_ec
    sput-wide v13, Lcn/workbuddy/r1client/WakeupBridge;->tkLastKick:J

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " -> ep"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \""

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\" => play ep="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v10, v12

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "book"

    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v5, v8, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v7, v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_12f

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_12f
    const-string v0, "ep"

    invoke-virtual {v5, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/workbuddy/r1client/WakeupBridge$3;

    invoke-direct {v1, v5}, Lcn/workbuddy/r1client/WakeupBridge$3;-><init>(Lorg/json/JSONObject;)V

    const-string v3, "tail-kick"

    invoke-direct {v0, v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_174

    :cond_144
    :goto_144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\" not in Prog (no albumId) => skip"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_159
    :goto_159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\" => skip"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16d
    .catchall {:try_start_db .. :try_end_16d} :catchall_16e

    :cond_16d
    :goto_16d
    return-void

    :catchall_16e
    move-exception v0

    const-string v1, "[tail-kick] watch: "

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_174
    return-void
.end method

.method private static tkBookOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const-string v0, ""

    const/16 v1, 0x300a

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/16 v2, 0x300b

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v1, :cond_19

    if-le v2, v1, :cond_19

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_27

    :cond_19
    sget-object v1, Lcn/workbuddy/r1client/WakeupBridge;->TK_EP_RE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_27
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2e

    return-object p0

    :cond_2e
    invoke-static {}, Lcn/workbuddy/r1client/Prog;->list()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    :goto_33
    if-eqz v2, :cond_5f

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_5f

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_43

    move-object v4, v0

    goto :goto_49

    :cond_43
    const-string v5, "book"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_49
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_5c

    invoke-virtual {v4, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-gez v5, :cond_5b

    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5
    :try_end_59
    .catchall {:try_start_4 .. :try_end_59} :catchall_60

    if-ltz v5, :cond_5c

    :cond_5b
    return-object v4

    :cond_5c
    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    :cond_5f
    return-object v1

    :catchall_60
    nop

    if-nez p0, :cond_64

    move-object p0, v0

    :cond_64
    return-object p0
.end method

.method private static tkCnNum(Ljava/lang/String;)I
    .registers 9

    const/4 v0, 0x0

    if-eqz p0, :cond_55

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_55

    :cond_a
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_53

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const-string v5, "\u96f6\u4e00\u4e8c\u4e09\u56db\u4e94\u516d\u4e03\u516b\u4e5d"

    invoke-virtual {v5, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_23

    mul-int/lit8 v3, v3, 0xa

    add-int/2addr v3, v5

    goto :goto_50

    :cond_23
    const/16 v6, 0x5341

    const/4 v7, 0x1

    if-ne v4, v6, :cond_30

    if-nez v3, :cond_2b

    const/4 v3, 0x1

    :cond_2b
    mul-int/lit8 v3, v3, 0xa

    :goto_2d
    add-int/2addr v2, v3

    const/4 v3, 0x0

    goto :goto_50

    :cond_30
    const/16 v6, 0x767e

    if-ne v4, v6, :cond_3a

    if-nez v3, :cond_37

    const/4 v3, 0x1

    :cond_37
    mul-int/lit8 v3, v3, 0x64

    goto :goto_2d

    :cond_3a
    const/16 v6, 0x5343

    if-ne v4, v6, :cond_44

    if-nez v3, :cond_41

    const/4 v3, 0x1

    :cond_41
    mul-int/lit16 v3, v3, 0x3e8

    goto :goto_2d

    :cond_44
    const/16 v6, 0x4e24

    if-ne v4, v6, :cond_4d

    mul-int/lit8 v3, v3, 0xa

    add-int/lit8 v3, v3, 0x2

    goto :goto_50

    :cond_4d
    if-eqz v5, :cond_50

    return v0

    :cond_50
    :goto_50
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_53
    add-int/2addr v2, v3

    return v2

    :cond_55
    :goto_55
    return v0
.end method

.method private static tkEpNo(Ljava/lang/String;)I
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_42

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_42

    :cond_a
    sget-object v1, Lcn/workbuddy/r1client/WakeupBridge;->TK_EP_RE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-nez v1, :cond_17

    return v0

    :cond_17
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object p0

    const-string v1, "[0-9]+"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_35

    :try_start_2b
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_33
    .catchall {:try_start_2b .. :try_end_33} :catchall_34

    return p0

    :catchall_34
    return v0

    :cond_35
    const-string v0, "[\u7b2c\u96c6\u56de\u8bdd\u7ae0\\s\u3000]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/workbuddy/r1client/WakeupBridge;->tkCnNum(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_42
    :goto_42
    return v0
.end method

.method private static tkLikely(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_22

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_22

    :cond_9
    sget-object v0, Lcn/workbuddy/r1client/WakeupBridge;->TK_WORD_RE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_17
    sget-object v0, Lcn/workbuddy/r1client/WakeupBridge;->TK_EP_RE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    return p0

    :cond_22
    :goto_22
    const/4 p0, 0x0

    return p0
.end method

.method private static toInt(Ljava/lang/Object;I)I
    .registers 3

    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_b
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_16

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_16
    return p1
.end method


# virtual methods
.method public register()Z
    .registers 13

    const-string v0, "R1CLIENT"

    const-string v1, "msgcenter manager class = "

    iget-boolean v2, p0, Lcn/workbuddy/r1client/WakeupBridge;->registered:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_a

    return v3

    :cond_a
    const/4 v2, 0x0

    :try_start_b
    iget-object v4, p0, Lcn/workbuddy/r1client/WakeupBridge;->ctx:Landroid/content/Context;

    const-string v5, "msgcenter"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Lcn/workbuddy/r1client/WakeupBridge;->dispatchMgr:Ljava/lang/Object;

    if-nez v4, :cond_1d

    const-string v1, "msgcenter service is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_1d
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x3

    new-array v5, v1, [Ljava/lang/String;

    const-string v6, "android.os.MessageDispatchManager$MessageReceiver"

    aput-object v6, v5, v2

    const-string v6, "android.os.IMessageReceiver"

    aput-object v6, v5, v3

    const-string v6, "android.os.MessageDispatchManager$IReceiver"

    const/4 v7, 0x2

    aput-object v6, v5, v7

    const/4 v6, 0x0

    const/4 v8, 0x0

    :goto_3e
    if-ge v8, v1, :cond_5e

    aget-object v9, v5, v8
    :try_end_42
    .catchall {:try_start_b .. :try_end_42} :catchall_10b

    :try_start_42
    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "receiver iface resolved: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5a
    .catchall {:try_start_42 .. :try_end_5a} :catchall_5b

    goto :goto_5e

    :catchall_5b
    add-int/lit8 v8, v8, 0x1

    goto :goto_3e

    :cond_5e
    :goto_5e
    if-nez v6, :cond_7e

    :try_start_60
    invoke-static {v4}, Lcn/workbuddy/r1client/WakeupBridge;->guessIfaceFromMethod(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v6

    if-eqz v6, :cond_7e

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "receiver iface guessed: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7e
    if-nez v6, :cond_9a

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "receiver interface not found; tried "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " names + method-signature scan"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_9a
    invoke-virtual {v6}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    new-array v5, v3, [Ljava/lang/Class;

    aput-object v6, v5, v2

    new-instance v8, Lcn/workbuddy/r1client/WakeupBridge$1;

    invoke-direct {v8, p0}, Lcn/workbuddy/r1client/WakeupBridge$1;-><init>(Lcn/workbuddy/r1client/WakeupBridge;)V

    invoke-static {v1, v5, v8}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcn/workbuddy/r1client/WakeupBridge;->receiverProxy:Ljava/lang/Object;

    invoke-static {v4, v6}, Lcn/workbuddy/r1client/WakeupBridge;->findRegister(Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcn/workbuddy/r1client/WakeupBridge;->mRegister:Ljava/lang/reflect/Method;

    if-nez v1, :cond_d1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no matching registerMessageReceiver(receiver,int) on "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v4}, Lcn/workbuddy/r1client/WakeupBridge;->dumpMethods(Ljava/lang/Class;)V

    return v2

    :cond_d1
    invoke-virtual {v1, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    iget-object v1, p0, Lcn/workbuddy/r1client/WakeupBridge;->mRegister:Ljava/lang/reflect/Method;

    iget-object v4, p0, Lcn/workbuddy/r1client/WakeupBridge;->dispatchMgr:Ljava/lang/Object;

    new-array v5, v7, [Ljava/lang/Object;

    iget-object v6, p0, Lcn/workbuddy/r1client/WakeupBridge;->receiverProxy:Ljava/lang/Object;

    aput-object v6, v5, v2

    const/high16 v6, 0x2000000

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v3

    invoke-virtual {v1, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-boolean v3, p0, Lcn/workbuddy/r1client/WakeupBridge;->registered:Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "wakeup bridge REGISTERED on type=33554432 via "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcn/workbuddy/r1client/WakeupBridge;->mRegister:Ljava/lang/reflect/Method;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " ret="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10a
    .catchall {:try_start_60 .. :try_end_10a} :catchall_10b

    return v3

    :catchall_10b
    move-exception v1

    const-string v3, "wakeup bridge register failed"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2
.end method

.method public declared-synchronized unregister()V
    .registers 6

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcn/workbuddy/r1client/WakeupBridge;->registered:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_4b

    if-nez v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    const/4 v0, 0x0

    :try_start_8
    iget-object v1, p0, Lcn/workbuddy/r1client/WakeupBridge;->mUnregister:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    if-nez v1, :cond_1b

    iget-object v1, p0, Lcn/workbuddy/r1client/WakeupBridge;->dispatchMgr:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "unregisterMessageReceiver"

    invoke-static {v1, v3, v2}, Lcn/workbuddy/r1client/WakeupBridge;->findMethodByArgc(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcn/workbuddy/r1client/WakeupBridge;->mUnregister:Ljava/lang/reflect/Method;

    :cond_1b
    iget-object v1, p0, Lcn/workbuddy/r1client/WakeupBridge;->mUnregister:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_40

    iget-object v3, p0, Lcn/workbuddy/r1client/WakeupBridge;->dispatchMgr:Ljava/lang/Object;

    if-eqz v3, :cond_40

    iget-object v3, p0, Lcn/workbuddy/r1client/WakeupBridge;->receiverProxy:Ljava/lang/Object;

    if-eqz v3, :cond_40

    invoke-virtual {v1, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    iget-object v1, p0, Lcn/workbuddy/r1client/WakeupBridge;->mUnregister:Ljava/lang/reflect/Method;

    iget-object v3, p0, Lcn/workbuddy/r1client/WakeupBridge;->dispatchMgr:Ljava/lang/Object;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lcn/workbuddy/r1client/WakeupBridge;->receiverProxy:Ljava/lang/Object;

    aput-object v4, v2, v0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_37
    .catchall {:try_start_8 .. :try_end_37} :catchall_38

    goto :goto_40

    :catchall_38
    move-exception v1

    :try_start_39
    const-string v2, "R1CLIENT"

    const-string v3, "unregister threw"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_40
    :goto_40
    iput-boolean v0, p0, Lcn/workbuddy/r1client/WakeupBridge;->registered:Z

    const-string v0, "R1CLIENT"

    const-string v1, "wakeup bridge unregistered"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_49
    .catchall {:try_start_39 .. :try_end_49} :catchall_4b

    monitor-exit p0

    return-void

    :catchall_4b
    move-exception v0

    monitor-exit p0

    throw v0
.end method
