.class public final Lcn/workbuddy/r1client/XiaoZhiWs;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final ALARM_PREFIX:Ljava/lang/String; = "self.r1alarm."

.field private static final BACKOFF_MAX_MS:J = 0x7530L

.field private static final IDLE_CLOSE_DELAY_MS:J = 0x1d4c0L

.field private static final LIGHT_PREFIX:Ljava/lang/String; = "self.r1light."

.field private static final PLAYER_PREFIX:Ljava/lang/String; = "self.r1player."

.field private static final SESSION_PREFIX:Ljava/lang/String; = "self.r1session."

.field private static final TAG:Ljava/lang/String; = "R1CLIENT"

.field private static final WS_URL:Ljava/lang/String; = "wss://api.tenclass.net/xiaozhi/v1/"


# instance fields
.field private binLogged:I

.field private client:Lokhttp3/OkHttpClient;

.field private volatile clientId:Ljava/lang/String;

.field private volatile connGen:I

.field private volatile deviceId:Ljava/lang/String;

.field private volatile helloDone:Z

.field private volatile idleCloseDelayMs:J

.field private idleCloseSeq:I

.field private final idleCloseTask:Ljava/lang/Runnable;

.field private final listener:Lcn/workbuddy/r1client/XiaoZhiWs$Listener;

.field private final main:Landroid/os/Handler;

.field private final open:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private volatile quitPending:Z

.field private reconnectBackoff:J

.field private token:Ljava/lang/String;

.field private volatile uplinkFail:I

.field private volatile uplinkSent:I

.field private volatile wantConnected:Z

.field private volatile ws:Lokhttp3/WebSocket;

.field private volatile wsUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcn/workbuddy/r1client/XiaoZhiWs$Listener;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "wss://api.tenclass.net/xiaozhi/v1/"

    iput-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->wsUrl:Ljava/lang/String;

    const-wide/32 v0, 0x1d4c0

    iput-wide v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->idleCloseDelayMs:J

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->open:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-boolean v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->quitPending:Z

    const-wide/16 v0, 0x3e8

    iput-wide v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->reconnectBackoff:J

    new-instance v0, Lcn/workbuddy/r1client/XiaoZhiWs$1;

    invoke-direct {v0, p0}, Lcn/workbuddy/r1client/XiaoZhiWs$1;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;)V

    iput-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->idleCloseTask:Ljava/lang/Runnable;

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->listener:Lcn/workbuddy/r1client/XiaoZhiWs$Listener;

    return-void
.end method

.method static synthetic access$000(Lcn/workbuddy/r1client/XiaoZhiWs;)I
    .registers 1

    iget p0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->connGen:I

    return p0
.end method

.method static synthetic access$1000(Lcn/workbuddy/r1client/XiaoZhiWs;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->handleText(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$102(Lcn/workbuddy/r1client/XiaoZhiWs;Lokhttp3/WebSocket;)Lokhttp3/WebSocket;
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->ws:Lokhttp3/WebSocket;

    return-object p1
.end method

.method static synthetic access$1100(Lcn/workbuddy/r1client/XiaoZhiWs;)Z
    .registers 1

    iget-boolean p0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->wantConnected:Z

    return p0
.end method

.method static synthetic access$1200(Lcn/workbuddy/r1client/XiaoZhiWs;)V
    .registers 1

    invoke-direct {p0}, Lcn/workbuddy/r1client/XiaoZhiWs;->scheduleReconnect()V

    return-void
.end method

.method static synthetic access$1300(Lcn/workbuddy/r1client/XiaoZhiWs;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->idleCloseTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1400(Ljava/lang/String;)Z
    .registers 1

    invoke-static {p0}, Lcn/workbuddy/r1client/XiaoZhiWs;->isQuitCommand(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Lcn/workbuddy/r1client/XiaoZhiWs;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->requestQuit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1602(Lcn/workbuddy/r1client/XiaoZhiWs;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->quitPending:Z

    return p1
.end method

.method static synthetic access$200(Lcn/workbuddy/r1client/XiaoZhiWs;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->open:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$302(Lcn/workbuddy/r1client/XiaoZhiWs;J)J
    .registers 3

    iput-wide p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->reconnectBackoff:J

    return-wide p1
.end method

.method static synthetic access$400(Lcn/workbuddy/r1client/XiaoZhiWs;)I
    .registers 1

    iget p0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->binLogged:I

    return p0
.end method

.method static synthetic access$402(Lcn/workbuddy/r1client/XiaoZhiWs;I)I
    .registers 2

    iput p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->binLogged:I

    return p1
.end method

.method static synthetic access$408(Lcn/workbuddy/r1client/XiaoZhiWs;)I
    .registers 3

    iget v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->binLogged:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->binLogged:I

    return v0
.end method

.method static synthetic access$500(Lcn/workbuddy/r1client/XiaoZhiWs;)I
    .registers 1

    iget p0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkSent:I

    return p0
.end method

.method static synthetic access$502(Lcn/workbuddy/r1client/XiaoZhiWs;I)I
    .registers 2

    iput p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkSent:I

    return p1
.end method

.method static synthetic access$600(Lcn/workbuddy/r1client/XiaoZhiWs;)I
    .registers 1

    iget p0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I

    return p0
.end method

.method static synthetic access$602(Lcn/workbuddy/r1client/XiaoZhiWs;I)I
    .registers 2

    iput p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I

    return p1
.end method

.method static synthetic access$700(Lcn/workbuddy/r1client/XiaoZhiWs;)V
    .registers 1

    invoke-direct {p0}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendHello()V

    return-void
.end method

.method static synthetic access$800(Lcn/workbuddy/r1client/XiaoZhiWs;)Lcn/workbuddy/r1client/XiaoZhiWs$Listener;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->listener:Lcn/workbuddy/r1client/XiaoZhiWs$Listener;

    return-object p0
.end method

.method static synthetic access$900(Lcn/workbuddy/r1client/XiaoZhiWs;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    return-object p0
.end method

.method private addAlarmTools(Lorg/json/JSONArray;)V
    .registers 19

    move-object/from16 v0, p1

    const/4 v1, 0x6

    new-array v1, v1, [Lorg/json/JSONObject;

    const-string v2, "\u5c0f\u65f6\uff0c24 \u5c0f\u65f6\u5236 0~23\u3002\u4f8b\u5982\u65e9\u4e0a\u4e03\u70b9 = 7"

    const-string v3, "hour"

    const-string v4, "integer"

    invoke-static {v3, v4, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const/4 v5, 0x0

    aput-object v2, v1, v5

    const-string v2, "\u5206\u949f 0~59\uff0c\u4e0d\u4f20 = 0"

    const-string v6, "minute"

    invoke-static {v6, v4, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const/4 v7, 0x1

    aput-object v2, v1, v7

    const-string v2, "\u91cd\u590d\u65b9\u5f0f\uff1a\"once\" \u4ec5\u4e00\u6b21 / \"daily\" \u6bcf\u5929 / \"weekly\" \u6bcf\u5468\uff08\u914d\u5408 days\uff09"

    const-string v8, "repeat"

    const-string v9, "string"

    invoke-static {v8, v9, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const/4 v8, 0x2

    aput-object v2, v1, v8

    const-string v2, "days"

    const-string v10, "weekly \u65f6\u54ea\u51e0\u5929\uff1a\"1\" \u8868\u793a\u5468\u4e00 \u2026 \"7\" \u8868\u793a\u5468\u65e5\uff0c\u53ef\u4ee5\u5199 \"1,2,3,4,5\" \u6216 \"1-5\" \u6216 \"\u5468\u4e00\u5230\u5468\u4e94\"\uff08\u5de5\u4f5c\u65e5 = 1-5\uff0c\u5468\u672b = 6,7\uff09"

    invoke-static {v2, v9, v10}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const/4 v10, 0x3

    aput-object v2, v1, v10

    const-string v2, "date"

    const-string v11, "\u53ef\u9009\uff1aonce \u7684\u65e5\u671f\uff0c\u683c\u5f0f 2026-10-27\u3002\u7528\u6237\u8bf4\u4e86\u5177\u4f53\u65e5\u671f\u624d\u4f20\uff1b\u53ea\u8bf4\u300c\u660e\u5929 / \u4e03\u70b9\u300d\u4e0d\u7528\u4f20"

    invoke-static {v2, v9, v11}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const/4 v11, 0x4

    aput-object v2, v1, v11

    const-string v2, "label"

    const-string v12, "\u53ef\u9009\uff1a\u7ed9\u95f9\u949f\u8d77\u4e2a\u540d\uff0c\u5982\u300c\u8d77\u5e8a\u300d\u300c\u5403\u836f\u300d"

    invoke-static {v2, v9, v12}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const/4 v12, 0x5

    aput-object v2, v1, v12

    invoke-static {v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "self.r1alarm."

    const-string v12, "add"

    const-string v13, "\u6dfb\u52a0\u4e00\u4e2a**\u95f9\u949f**\uff08\u5230\u70b9\u4f1a\u64ad\u4e00\u9996\u6b4c\u5f53\u95f9\u94c3\uff09\u3002\u7528\u6237\u8bf4\u300c\u6bcf\u5929\u65e9\u4e0a\u4e03\u70b9\u53eb\u6211\u300d\u300c\u660e\u5929\u4e03\u70b9\u53eb\u6211\u8d77\u5e8a\u300d\u300c\u5468\u4e00\u5230\u5468\u4e94\u4e03\u70b9\u534a\u53eb\u6211\u300d\u300c\u4e03\u70b9\u53eb\u6211\u300d\u65f6\u7528\u8fd9\u4e2a\u3002\u2605 \u65f6\u95f4\u7528 24 \u5c0f\u65f6\u5236\uff1ahour=7 minute=0 \u5c31\u662f\u65e9\u4e0a\u4e03\u70b9\uff1b\u4e0b\u5348\u4e09\u70b9\u662f hour=15\u3002\u8bf4\u4e0d\u6e05\u4e0a\u5348\u4e0b\u5348\u65f6\uff0c\u6309\u7528\u6237\u5b57\u9762\u610f\u601d\u586b\u3002\u2605 repeat \u4e09\u9009\u4e00\uff1aonce = \u53ea\u54cd\u4e00\u6b21\uff08\u300c\u660e\u5929\u300d\u300c\u5c31\u4eca\u5929\u300d\uff09\uff1bdaily = \u6bcf\u5929\uff1bweekly = \u6bcf\u5468\u67d0\u51e0\u5929\uff08\u5fc5\u987b\u5728 days \u91cc\u5199\u6e05\u662f\u54ea\u51e0\u5929\uff09\u3002\u2605 \u6ca1\u8bf4\u91cd\u590d\u65b9\u5f0f\u65f6\uff1a\u8bf4\u4e86\u300c\u660e\u5929 / \u4eca\u5929\u300d\u7528 once\uff0c\u5426\u5219\u7528 daily\u3002\u2605 \u95f9\u949f\u9ed8\u8ba4\u54cd\u94c3\u662f**\u968f\u673a\u64ad\u4e00\u9996\u6b4c**\uff08\u6536\u85cf\u3001\u5728\u7ebf\u66f2\u5e93\u3001\u672c\u5730\u968f\u673a\uff09\uff0c\u4e0d\u7528\u4f20\u6b4c\u540d\u3002"

    invoke-static {v2, v12, v13, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v1, "list"

    const-string v12, "\u67e5\u8be2**\u73b0\u5728\u6709\u54ea\u4e9b\u95f9\u949f\u3001\u90fd\u5f00\u7740\u6ca1\u6709**\u3002\u7528\u6237\u95ee\u300c\u6211\u6709\u54ea\u4e9b\u95f9\u949f\u300d\u300c\u95f9\u949f\u5f00\u7740\u5417\u300d\u300c\u660e\u5929\u51e0\u70b9\u53eb\u6211\u300d\u300c\u6211\u8bbe\u4e86\u95f9\u949f\u5417\u300d\u65f6\u7528\u8fd9\u4e2a\u3002\u8fd4\u56de\u91cc\u5e26\u5e8f\u53f7\u3001\u65f6\u95f4\u3001\u91cd\u590d\u65b9\u5f0f\u3001\u54cd\u94c3\u6b4c\u66f2\u3001\u4e0b\u6b21\u51e0\u70b9\u54cd\u3001\u662f\u5426\u505c\u7528\u3002\u2605 \u63a5\u4e0b\u6765\u7684\u505c\u7528 / \u5220\u9664\u8981\u7528\u8fd9\u91cc\u7684**\u5e8f\u53f7**\u3002"

    const/4 v13, 0x0

    invoke-static {v2, v1, v12, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    new-array v1, v11, [Lorg/json/JSONObject;

    const-string v11, "index"

    const-string v12, "\u95f9\u949f\u5e8f\u53f7\uff08alarm_list \u91cc\u7684\u7f16\u53f7\uff0c\u4ece 1 \u5f00\u59cb\uff09"

    invoke-static {v11, v4, v12}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    aput-object v14, v1, v5

    const-string v14, "\u53ef\u9009\uff1a\u6309\u65f6\u95f4\u5b9a\u4f4d\uff0c\u51e0\u70b9\uff080~23\uff09"

    invoke-static {v3, v4, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    aput-object v15, v1, v7

    const-string v15, "\u53ef\u9009\uff1a\u6309\u65f6\u95f4\u5b9a\u4f4d\uff0c\u51e0\u5206"

    invoke-static {v6, v4, v15}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v16

    aput-object v16, v1, v8

    const-string v13, "enabled"

    const-string v8, "\"off\" \u505c\u7528 / \"on\" \u542f\u7528\uff1b\u4e0d\u4f20 = \u7ffb\u8f6c"

    invoke-static {v13, v9, v8}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    aput-object v8, v1, v10

    invoke-static {v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v8, "toggle"

    const-string v9, "**\u505c\u7528 / \u542f\u7528**\u67d0\u4e2a\u95f9\u949f\uff08\u505c\u7528\u4e4b\u540e**\u4ee5\u540e\u90fd\u4e0d\u54cd\u4e86**\uff0c\u660e\u5929\u4e5f\u4e0d\u4f1a\u54cd\uff09\u3002\u7528\u6237\u8bf4\u300c\u628a\u4e03\u70b9\u7684\u95f9\u949f\u5173\u6389\u300d\u300c\u505c\u7528\u95f9\u949f\u300d\u300c\u95f9\u949f\u5173\u6389\u522b\u54cd\u4e86\u300d\u300c\u91cd\u65b0\u6253\u5f00\u90a3\u4e2a\u95f9\u949f\u300d\u65f6\u7528\u8fd9\u4e2a\u3002\u2605\u26a0\ufe0f \u5982\u679c\u7528\u6237\u662f**\u5728\u95f9\u949f\u6b63\u54cd\u7684\u65f6\u5019**\u8bf4\u300c\u5173\u95ed\u95f9\u949f\u300d\u300c\u522b\u54cd\u4e86\u300d\u300c\u5173\u6389\u95f9\u949f\u300d\uff0c\u90a3\u662f**\u5173\u6389\u8fd9\u4e00\u6b21\u54cd\u94c3**\uff0c\u5fc5\u987b\u7528 dismiss\uff0c**\u4e0d\u8981\u7528\u8fd9\u4e2a** \u2014\u2014 \u7528\u8fd9\u4e2a\u4f1a\u8ba9\u95f9\u949f\u660e\u5929\u4e5f\u4e0d\u54cd\uff0c\u4e0d\u662f\u7528\u6237\u8981\u7684\u3002\u2605 index \u662f alarm_list \u91cc\u7684\u5e8f\u53f7\uff08\u4ece 1 \u5f00\u59cb\uff09\uff1b\u4e5f\u53ef\u4ee5\u76f4\u63a5\u4f20 hour/minute \u6307\u660e\u662f\u51e0\u70b9\u90a3\u4e2a\u95f9\u949f\u3002enabled \u4e0d\u4f20 = \u7ffb\u8f6c\u5f53\u524d\u72b6\u6001\u3002"

    invoke-static {v2, v8, v9, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    new-array v1, v10, [Lorg/json/JSONObject;

    invoke-static {v11, v4, v12}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    aput-object v8, v1, v5

    invoke-static {v3, v4, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    aput-object v3, v1, v7

    invoke-static {v6, v4, v15}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const/4 v6, 0x2

    aput-object v3, v1, v6

    invoke-static {v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "del"

    const-string v6, "**\u5f7b\u5e95\u5220\u9664**\u4e00\u4e2a\u95f9\u949f\uff08\u5220\u4e86\u5c31\u6ca1\u4e86\uff0c\u4ee5\u540e\u90fd\u4e0d\u54cd\uff09\u3002\u7528\u6237\u8bf4\u300c\u628a\u4e03\u70b9\u7684\u95f9\u949f\u5220\u4e86\u300d\u300c\u5220\u6389\u8fd9\u4e2a\u95f9\u949f\u300d\u300c\u4e0d\u8981\u8fd9\u4e2a\u95f9\u949f\u4e86\u300d\u65f6\u7528\u8fd9\u4e2a\u3002\u2605 \u53ea\u662f\u60f3\u8ba9\u67d0\u4e2a\u95f9\u949f\u6682\u65f6\u4e0d\u54cd\u8bf7\u7528 toggle\uff08\u505c\u7528\uff09\uff0c\u4e0d\u8981\u5220\u3002\u2605 index \u662f alarm_list \u91cc\u7684\u5e8f\u53f7\uff1b\u4e5f\u53ef\u4ee5\u4f20 hour/minute \u5b9a\u4f4d\u3002"

    invoke-static {v2, v3, v6, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v1, "dismiss"

    const-string v3, "**\u5173\u95ed\u6b63\u5728\u54cd\u7684\u95f9\u949f** \u2014\u2014 \u53ea\u8ba9\u8fd9\u4e00\u6b21\u522b\u54cd\u4e86\uff0c**\u95f9\u949f\u672c\u8eab\u7167\u65e7\u5f00\u7740**\uff0c\u660e\u5929/\u4e0b\u4e00\u6b21\u5230\u70b9\u8fd8\u4f1a\u54cd\u3002\u7528\u6237\u8bf4\u300c\u5173\u95ed\u95f9\u949f\u300d\u300c\u522b\u54cd\u4e86\u300d\u300c\u5173\u6389\u95f9\u949f\u300d\u300c\u95f9\u949f\u5173\u4e00\u4e0b\u300d\uff08\u5c24\u5176\u662f**\u95f9\u949f\u6b63\u5728\u54cd**\u7684\u65f6\u5019\uff09\u5c31\u7528\u8fd9\u4e2a\u3002\u2605 \u5b83\u540c\u65f6\u4f1a\u628a\u6b63\u5728\u653e\u7684\u6b4c\u548c\u63d0\u793a\u97f3\u90fd\u505c\u6389\uff0c\u5e76\u628a\u4e34\u65f6\u62ac\u9ad8\u7684\u97f3\u91cf\u8fd8\u539f\u3002\u2605\u26a0\ufe0f \u4e0d\u8981\u62ff\u5b83\u4ee3\u66ff\u300c\u505c\u7528\u300d\uff1a\u7528\u6237\u8bf4\u300c\u4ee5\u540e\u8fd9\u4e2a\u95f9\u949f\u522b\u54cd\u4e86\u300d\u8981\u7528 toggle\uff08enabled=off\uff09\u3002"

    const/4 v6, 0x0

    invoke-static {v2, v1, v3, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    new-array v1, v7, [Lorg/json/JSONObject;

    const-string v3, "v"

    const-string v6, "\u97f3\u91cf\u767e\u5206\u6bd4 20~100\uff0c\u63a8\u8350 50\uff1b\u4e0d\u4f20 = \u53ea\u67e5\u8be2"

    invoke-static {v3, v4, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    aput-object v3, v1, v5

    invoke-static {v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "vol"

    const-string v4, "\u67e5\u8be2 / \u8bbe\u7f6e**\u95f9\u949f\u97f3\u91cf**\u3002\u7528\u6237\u8bf4\u300c\u95f9\u949f\u58f0\u97f3\u592a\u5c0f\u300d\u300c\u95f9\u949f\u5927\u58f0\u70b9\u300d\u300c\u95f9\u949f\u97f3\u91cf\u8c03\u5230\u6700\u5927\u300d\u300c\u95f9\u949f\u97f3\u91cf\u662f\u591a\u5c11\u300d\u65f6\u7528\u8fd9\u4e2a\u3002\u2605 \u5b9e\u73b0\u65b9\u5f0f\uff1a\u54cd\u94c3\u65f6\u628a**\u5a92\u4f53\u97f3\u91cf**\u4e34\u65f6\u62ac\u5230\u8fd9\u4e2a\u503c\uff08\u5173\u6389\u540e\u8fd8\u539f\uff09\uff0c\u6240\u4ee5\u5c31\u7b97\u5a92\u4f53\u88ab\u9759\u97f3\u4e86\uff0c\u95f9\u949f\u4e5f\u542c\u5f97\u89c1\u3002\u2605 v \u4e0d\u4f20 = \u53ea\u67e5\u8be2\uff0c\u8fd4\u56de\u5f53\u524d\u8bbe\u5b9a\u503c\u548c\u5a92\u4f53\u6d41\u5b9e\u9645\u97f3\u91cf\u3002"

    invoke-static {v2, v3, v4, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    return-void
.end method

.method private addLightTools(Lorg/json/JSONArray;)V
    .registers 18

    move-object/from16 v0, p1

    const/4 v1, 0x5

    new-array v2, v1, [Lorg/json/JSONObject;

    const-string v3, "\u5f00\u6216\u5173\uff1a\"on\" / \"off\"\u3002\u4e0d\u4f20 = \u4e0d\u6539\u8fd9\u4e00\u9879"

    const-string v4, "on"

    const-string v5, "string"

    invoke-static {v4, v5, v3}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const/4 v6, 0x0

    aput-object v3, v2, v6

    const-string v3, "\u706f\u6548\uff1a0 \u5b98\u65b9 / 1 \u4e03\u5f69\u65cb\u8f6c / 2 \u4e03\u5f69 / 3 \u4e03\u5f69\u65cb\u8f6c1 / 4 \u5355\u8272\u3002\u4e0d\u4f20 = \u4e0d\u6539"

    const-string v7, "mode"

    const-string v8, "integer"

    invoke-static {v7, v8, v3}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const/4 v7, 0x1

    aput-object v3, v2, v7

    const-string v3, "\u4eae\u5ea6 1~200\uff08\u9ed8\u8ba4 100\uff09\u3002\u4e0d\u4f20 = \u4e0d\u6539"

    const-string v9, "luma"

    invoke-static {v9, v8, v3}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const/4 v10, 0x2

    aput-object v3, v2, v10

    const-string v3, "chroma"

    const-string v11, "\u989c\u8272\u6e10\u53d8\u901f\u5ea6 0~100\uff08\u9ed8\u8ba4 4\uff09\u3002\u4e0d\u4f20 = \u4e0d\u6539"

    invoke-static {v3, v8, v11}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const/4 v11, 0x3

    aput-object v3, v2, v11

    const-string v3, "\u5355\u8272\u6a21\u5f0f\u7684\u989c\u8272\uff0c\u5982 \"#66CCFF\" \u6216 \"66CCFF\"\uff1b\u53ea\u6709 mode=4 \u5355\u8272\u65f6\u624d\u770b\u5f97\u51fa\u6765"

    const-string v12, "color"

    invoke-static {v12, v5, v3}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const/4 v13, 0x4

    aput-object v3, v2, v13

    invoke-static {v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "self.r1light."

    const-string v14, "ambient"

    const-string v15, "\u63a7\u5236\u97f3\u7bb1\u7684**\u6c1b\u56f4\u706f**\uff08\u5f69\u8272\u706f\u6548\uff0c\u4e0d\u662f\u5524\u9192\u65f6\u90a3\u5708\u767d\u706f\uff09\u3002\u7528\u6237\u8bf4\u300c\u5f00\u6c1b\u56f4\u706f\u300d\u300c\u5f69\u706f\u8c03\u6210\u4e03\u5f69\u300d\u300c\u706f\u4eae\u4e00\u70b9\u300d\u300c\u706f\u6697\u4e00\u70b9\u300d\u300c\u6e10\u53d8\u5feb\u70b9\u300d\u300c\u628a\u706f\u53d8\u6210\u84dd\u8272\u300d\u300c\u5173\u6389\u6c1b\u56f4\u706f\u300d\u65f6\u7528\u8fd9\u4e2a\u3002\u6240\u6709\u53c2\u6570\u90fd\u662f\u53ef\u9009\u7684\uff0c**\u53ea\u4f20\u8981\u6539\u7684\u90a3\u51e0\u9879**\uff1b\u8981\u4e00\u6b21\u6539\u591a\u9879\uff08\u300c\u5f00\u706f\u5e76\u8c03\u6210\u84dd\u8272\u300d\uff09\u5c31\u540c\u65f6\u4f20\u591a\u4e2a\u53c2\u6570\u3002"

    invoke-static {v3, v14, v15, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    new-array v1, v1, [Lorg/json/JSONObject;

    const-string v2, "\"on\" \u5f00 / \"off\" \u5173\u3002\u4e0d\u4f20 = \u4e0d\u6539\u8fd9\u4e00\u9879"

    invoke-static {v4, v5, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    aput-object v2, v1, v6

    const-string v2, "top"

    const-string v4, "\u53ea\u63a7\u5236\u9876\u90e8\u62fe\u97f3\u706f\uff1a\"on\" / \"off\"\u3002\u4e0d\u4f20 = \u4e0d\u6539"

    invoke-static {v2, v5, v4}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    aput-object v2, v1, v7

    const-string v2, "amb"

    const-string v4, "\u53ea\u63a7\u5236\u5e95\u90e8\u6c1b\u56f4\u706f\uff1a\"on\" / \"off\"\u3002\u4e0d\u4f20 = \u4e0d\u6539"

    invoke-static {v2, v5, v4}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    aput-object v2, v1, v10

    const-string v2, "\u591c\u706f\u989c\u8272\uff0c\u5982 \"#FF8C1A\"\uff08\u6696\u6a59\uff09\u6216 \"FF8C1A\"\u3002\u4e0d\u4f20 = \u4e0d\u6539"

    invoke-static {v12, v5, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    aput-object v2, v1, v11

    const-string v2, "\u591c\u706f\u4eae\u5ea6 0~100\uff08\u9ed8\u8ba4 30\uff0c\u591c\u91cc\u5f53\u5c0f\u591c\u706f\u7528\uff0c\u522b\u592a\u4eae\uff09"

    invoke-static {v9, v8, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    aput-object v2, v1, v13

    invoke-static {v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "night"

    const-string v4, "\u628a\u97f3\u7bb1\u5f53**\u5c0f\u591c\u706f**\u7528\uff1a\u9876\u90e8\u62fe\u97f3\u706f 24 \u9897\u5168\u4eae\u3001\u5e95\u90e8\u6c1b\u56f4\u706f\u5168\u4eae\uff0c\u4e5f\u53ef\u4ee5\u53ea\u5f00\u4e00\u6837\u3002\u7528\u6237\u8bf4\u300c\u5f00\u591c\u706f\u300d\u300c\u591c\u706f\u53ea\u5f00\u4e0b\u9762\u7684\u706f\u300d\u300c\u591c\u706f\u8c03\u6210\u6696\u6a59\u8272\u300d\u300c\u591c\u706f\u6697\u4e00\u70b9\u300d\u300c\u5173\u6389\u591c\u706f\u300d\u65f6\u7528\u8fd9\u4e2a\u3002\u2605 \u591c\u706f\u671f\u95f4\u5524\u9192\u706f\u3001\u64ad\u62a5\u706f\u3001\u8046\u542c\u706f\u4f1a**\u5168\u90e8\u505c\u7528**\uff08\u514d\u5f97\u4e92\u76f8\u6253\u67b6\uff09\uff0c\u53ea\u6709\u8bf4\u300c\u5173\u6389\u591c\u706f\u300d\u624d\u4f1a\u6062\u590d \u2014\u2014 \u56de\u590d\u7528\u6237\u65f6\u8981\u987a\u5e26\u8bf4\u660e\u8fd9\u4e00\u70b9\u3002\u6240\u6709\u53c2\u6570\u90fd\u662f\u53ef\u9009\u7684\uff0c\u53ea\u4f20\u8981\u6539\u7684\u90a3\u51e0\u9879\u3002"

    invoke-static {v3, v2, v4, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    return-void
.end method

.method private addSessionTools(Lorg/json/JSONArray;)V
    .registers 6

    const-string v0, "**\u7ed3\u675f\u672c\u8f6e\u5bf9\u8bdd\u3001\u8ba9\u97f3\u7bb1\u771f\u6b63\u9000\u4e0b**\u3002\u7528\u6237\u8bf4\u4ee5\u4e0b\u4efb\u610f\u4e00\u79cd\u8bdd\u65f6\uff0c**\u5fc5\u987b\u8c03\u7528\u8fd9\u4e2a\u5de5\u5177**\uff0c\u4e0d\u80fd\u53ea\u56de\u4e00\u53e5\u300c\u597d\u7684\u300d\u300c\u90a3\u6211\u4e0d\u6253\u6270\u4e86\u300d\u5c31\u7b97\u5b8c \u2014\u2014 \u53ea\u56de\u8bdd\u4e0d\u8c03\u5de5\u5177\uff0c\u8bbe\u5907\u4f1a\u4e00\u76f4\u4fdd\u6301\u8046\u542c\u3001\u7ee7\u7eed\u6536\u97f3\uff0c\u8fc7\u4e00\u4f1a\u513f\u53c8\u4f1a\u5f00\u53e3\u642d\u8bdd\u3002\u2460 \u76f4\u63a5\u9063\u6563\uff1a\u300c\u9000\u4e0b\u300d\u300c\u4f60\u5148\u9000\u4e0b\u5427\u300d\u300c\u5b89\u9759\u300d\u300c\u522b\u8bf4\u4e86\u300d\u300c\u4e0d\u8981\u8bf4\u8bdd\u300d\u300c\u95ed\u5634\u300d\u300c\u522b\u5435\u300d\u300c\u4f11\u606f\u5427\u300d\u300c\u4f60\u5148\u4f11\u606f\u300d\u300c\u522b\u6253\u6270\u6211\u300d\u300c\u505c\u6b62\u5bf9\u8bdd\u300d\u300c\u7ed3\u675f\u5bf9\u8bdd\u300d\u300c\u522b\u7406\u6211\u300d\u300c\u5148\u8fd9\u6837\u300d\u300c\u5c31\u8fd9\u6837\u300d\uff1b\u2461 \u4e0b\u7ebf/\u4e0b\u73ed\uff1a\u300c\u4f60\u53ef\u4ee5\u4e0b\u7ebf\u4e86\u300d\u300c\u4f60\u4e0b\u7ebf\u5427\u300d\u300c\u4e0b\u7ebf\u300d\u300c\u4f60\u4e0b\u73ed\u5427\u300d\u300c\u4e0b\u73ed\u300d\u300c\u4f60\u5148\u4e0b\u53bb\u5427\u300d\uff1b\u2462 \u544a\u522b\uff1a\u300c\u518d\u89c1\u5c0f\u667a\u300d\u300c\u518d\u89c1\u300d\u300c\u62dc\u62dc\u300d\u300c\u56de\u89c1\u300d\uff1b\u2463 \u4e0d\u7528\u4f60\u4e86\uff1a\u300c\u4e0d\u7528\u4f60\u4e86\u300d\u300c\u4e0d\u7528\u4f60\u5566\u300d\u300c\u4e0d\u7528\u4f60\u5c0f\u667a\u300d\u3002\u26a0\ufe0f \u2461\u2462\u2463 \u867d\u7136\u4e0d\u662f\u6807\u51c6\u300c\u9000\u4e0b\u300d\uff0c\u4f46\u8bed\u4e49\u90fd\u662f\u8ba9\u7528\u6237\u7ed3\u675f\u5bf9\u8bdd\uff0c**\u4e00\u5f8b\u6309\u9000\u4e0b\u5904\u7406**\u3002\u8c03\u7528\u540e\u8bbe\u5907\u7acb\u5373\u6536\u6389\u672c\u8f6e\u4f1a\u8bdd\uff1a\u505c\u6b62\u9ea6\u514b\u98ce\u4e0a\u884c\u3001\u9000\u51fa\u8046\u542c\u72b6\u6001\u3001\u5173\u95ed\u8fde\u63a5\u3001\u7184\u706d\u62fe\u97f3\u706f\uff1b\u76f4\u5230\u7528\u6237**\u518d\u6b21\u558a\u5524\u9192\u8bcd**\u624d\u4f1a\u91cd\u65b0\u5f00\u59cb\u5bf9\u8bdd\u3002\u26a0\ufe0f \u8fd9\u4e0d\u662f\u9759\u97f3\u3001\u4e0d\u662f\u6682\u505c\u97f3\u4e50\u3001\u4e5f\u4e0d\u662f\u5173\u95f9\u949f\uff0c\u4e0d\u8981\u7528 self.r1player.pause / stop \u4ee3\u66ff\u3002\u26a0\ufe0f \u4e0d\u8981\u8c03\u7528\u7684\u60c5\u51b5\uff1a\u7528\u6237\u53ea\u662f\u5728\u95ee\u95ee\u9898\u3001\u70b9\u6b4c\u3001\u804a\u5929\u4e2d\u9014\u505c\u987f\uff0c\u6216\u8bf4**\u5b64\u7acb\u7684\u56de\u7b54\u5f0f**\u77ed\u8bed\u300c\u4e0d\u7528\u4e86\u300d\u300c\u6ca1\u4e8b\u300d\u300c\u4e0d\u7528\u4e86\u8c22\u8c22\u300d\uff08\u6ce8\u610f\u4e0e\u300c\u4e0d\u7528\u4f60\u4e86\u300d\u533a\u5206\uff1a\u540e\u8005\u660e\u786e\u662f\u8ba9\u52a9\u624b\u9000\u4e0b\uff0c\u5fc5\u987b\u8c03\u7528\uff09\u3002\u4e0d\u9700\u8981\u4f20\u53c2\u6570\u3002"

    const/4 v1, 0x0

    const-string v2, "self.r1session."

    const-string v3, "quit"

    invoke-static {v2, v3, v0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    return-void
.end method

.method private connectInternal(Z)V
    .registers 7

    iput-boolean p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->wantConnected:Z

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->open:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    const-string v0, "R1CLIENT"

    if-nez p1, :cond_b7

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->ws:Lokhttp3/WebSocket;

    if-eqz p1, :cond_12

    goto/16 :goto_b7

    :cond_12
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->helloDone:Z

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->idleCloseTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    new-instance p1, Lokhttp3/Request$Builder;

    invoke-direct {p1}, Lokhttp3/Request$Builder;-><init>()V

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->wsUrl:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    const-string v1, "User-Agent"

    const-string v2, "R1Client/1.0"

    invoke-virtual {p1, v1, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    const-string v1, "Protocol-Version"

    const-string v2, "1"

    invoke-virtual {p1, v1, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->token:Ljava/lang/String;

    if-eqz v1, :cond_56

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_56

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bearer "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->token:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Authorization"

    invoke-virtual {p1, v2, v1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    :cond_56
    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->deviceId:Ljava/lang/String;

    if-eqz v1, :cond_69

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->deviceId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_69

    const-string v1, "Device-Id"

    iget-object v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->deviceId:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    :cond_69
    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->clientId:Ljava/lang/String;

    if-eqz v1, :cond_7c

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->clientId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_7c

    const-string v1, "Client-Id"

    iget-object v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->clientId:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    :cond_7c
    iget v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->connGen:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->connGen:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "connecting "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->wsUrl:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->wsUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/XiaoZhiWs;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    new-instance v2, Lcn/workbuddy/r1client/XiaoZhiWs$2;

    invoke-direct {v2, p0, v1}, Lcn/workbuddy/r1client/XiaoZhiWs$2;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;I)V

    invoke-virtual {v0, p1, v2}, Lokhttp3/OkHttpClient;->newWebSocket(Lokhttp3/Request;Lokhttp3/WebSocketListener;)Lokhttp3/WebSocket;

    return-void

    :cond_b7
    :goto_b7
    iget-boolean p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->helloDone:Z

    if-nez p1, :cond_c8

    const-string p1, "connect() on already-open socket without handshake -> re-send hello"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, "connect() re-sent hello on pre-opened socket"

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendHello()V

    :cond_c8
    return-void
.end method

.method private getClient()Lokhttp3/OkHttpClient;
    .registers 8

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->client:Lokhttp3/OkHttpClient;

    if-nez v0, :cond_59

    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xa

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v4, 0x0

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v4, v5, v6}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->retryOnConnectionFailure(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    :try_start_22
    new-instance v2, Lcn/workbuddy/r1client/XiaoZhiWs$10;

    invoke-direct {v2, p0}, Lcn/workbuddy/r1client/XiaoZhiWs$10;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;)V

    const-string v3, "TLS"

    invoke-static {v3}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v3

    new-array v1, v1, [Ljavax/net/ssl/TrustManager;

    const/4 v4, 0x0

    aput-object v2, v1, v4

    new-instance v4, Ljava/security/SecureRandom;

    invoke-direct {v4}, Ljava/security/SecureRandom;-><init>()V

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v1, v4}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    invoke-virtual {v3}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lokhttp3/OkHttpClient$Builder;->sslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/X509TrustManager;)Lokhttp3/OkHttpClient$Builder;

    new-instance v1, Lcn/workbuddy/r1client/XiaoZhiWs$11;

    invoke-direct {v1, p0}, Lcn/workbuddy/r1client/XiaoZhiWs$11;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;)V

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;
    :try_end_4a
    .catchall {:try_start_22 .. :try_end_4a} :catchall_4b

    goto :goto_53

    :catchall_4b
    move-exception v1

    const-string v2, "R1CLIENT"

    const-string v3, "trust-all ssl setup failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_53
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    iput-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->client:Lokhttp3/OkHttpClient;

    :cond_59
    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->client:Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method private handleMcpToolCall(Lorg/json/JSONObject;)V
    .registers 11

    const-string v0, "text"

    const-string v1, "R1CLIENT"

    const-string v2, "<- mcp call "

    const-string v3, "id"

    const/4 v4, -0x1

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, ""

    const/4 v5, 0x0

    :try_start_10
    const-string v6, "params"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_27

    const-string v6, "name"

    invoke-virtual {p1, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_1e
    .catchall {:try_start_10 .. :try_end_1e} :catchall_29

    :try_start_1e
    const-string v7, "arguments"

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_24
    .catchall {:try_start_1e .. :try_end_24} :catchall_25

    goto :goto_30

    :catchall_25
    move-exception p1

    goto :goto_2b

    :cond_27
    move-object v6, v4

    goto :goto_30

    :catchall_29
    move-exception p1

    move-object v6, v4

    :goto_2b
    const-string v7, "tools/call params parse: "

    .line 0
    invoke-static {v7, p1, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_30
    const-string p1, "self.r1player."

    .line 0
    invoke-virtual {v6, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    const-string v7, "ERR"

    if-eqz p1, :cond_45

    const/16 p1, 0xe

    invoke-virtual {v6, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lcn/workbuddy/r1client/PlayerBridge;->dispatch(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    goto :goto_68

    :cond_45
    const-string p1, "self.r1light."

    invoke-virtual {v6, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    const/16 v8, 0xd

    if-eqz p1, :cond_58

    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lcn/workbuddy/r1client/R1Lights;->mcp(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    goto :goto_68

    :cond_58
    const-string p1, "self.r1alarm."

    invoke-virtual {v6, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6d

    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lcn/workbuddy/r1client/Alarm;->mcp(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    :goto_68
    invoke-virtual {p1, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    goto :goto_aa

    :cond_6d
    const-string p1, "self.r1session."

    invoke-virtual {v6, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a3

    const/16 p1, 0xf

    invoke-virtual {v6, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v7, "quit"

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v7, "mcp:"

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v5, :cond_8d

    goto :goto_93

    :cond_8d
    const-string v7, "reason"

    invoke-virtual {v5, v7, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_93
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->requestQuit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x0

    goto :goto_aa

    :cond_a0
    const-string p1, "unknown session tool: "

    goto :goto_a5

    :cond_a3
    const-string p1, "unknown tool: "

    :goto_a5
    invoke-virtual {p1, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x1

    :goto_aa
    :try_start_aa
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "type"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v7, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "content"

    invoke-virtual {v0, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "isError"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-direct {p0, v3, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendMcpResult(ILorg/json/JSONObject;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_e8
    .catchall {:try_start_aa .. :try_end_e8} :catchall_e9

    goto :goto_ef

    :catchall_e9
    move-exception p1

    const-string v0, "handleMcpToolCall threw"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_ef
    return-void
.end method

.method private handleText(Ljava/lang/String;)V
    .registers 7

    const-string v0, "id"

    const-string v1, "handshake done, session_id="

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "<- "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "R1CLIENT"

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :try_start_26
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "type"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "tts"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6b

    const-string p1, "state"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "start"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    new-instance v0, Lcn/workbuddy/r1client/XiaoZhiWs$5;

    invoke-direct {v0, p0}, Lcn/workbuddy/r1client/XiaoZhiWs$5;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;)V

    :goto_4e
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_f8

    :cond_53
    const-string v0, "stop"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    const-string v0, "abort"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f8

    :cond_63
    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    new-instance v0, Lcn/workbuddy/r1client/XiaoZhiWs$6;

    invoke-direct {v0, p0}, Lcn/workbuddy/r1client/XiaoZhiWs$6;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;)V

    goto :goto_4e

    :cond_6b
    const-string v3, "stt"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_85

    const-string p1, "text"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    new-instance v1, Lcn/workbuddy/r1client/XiaoZhiWs$7;

    invoke-direct {v1, p0, p1}, Lcn/workbuddy/r1client/XiaoZhiWs$7;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_f8

    :cond_85
    const-string v3, "hello"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ad

    const-string p1, "session_id"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->helloDone:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    new-instance v0, Lcn/workbuddy/r1client/XiaoZhiWs$8;

    invoke-direct {v0, p0}, Lcn/workbuddy/r1client/XiaoZhiWs$8;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;)V

    goto :goto_4e

    :cond_ad
    const-string v1, "mcp"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f8

    const-string p1, "payload"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_f8

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_f8

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "method"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "initialize"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_da

    invoke-direct {p0, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendMcpInitializeResult(I)V

    goto :goto_f8

    :cond_da
    const-string v2, "tools/list"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e6

    invoke-direct {p0, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendMcpToolsResult(I)V

    goto :goto_f8

    :cond_e6
    const-string v0, "tools/call"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f8

    invoke-direct {p0, p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->handleMcpToolCall(Lorg/json/JSONObject;)V
    :try_end_f1
    .catchall {:try_start_26 .. :try_end_f1} :catchall_f2

    goto :goto_f8

    :catchall_f2
    move-exception p1

    const-string v0, "handleText parse error"

    invoke-static {v4, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_f8
    :goto_f8
    return-void
.end method

.method private static isQuitCommand(Ljava/lang/String;)Z
    .registers 41

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    :goto_c
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_22

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v5

    if-eqz v5, :cond_1f

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1f
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_22
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_ed

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x10

    if-le v2, v3, :cond_3a

    goto/16 :goto_ed

    :cond_3a
    const-string v4, "\u97f3\u91cf"

    const-string v5, "\u58f0\u97f3\u5927"

    const-string v6, "\u58f0\u97f3\u5c0f"

    const-string v7, "\u6b4c"

    const-string v8, "\u97f3\u4e50"

    const-string v9, "\u64ad\u653e"

    const-string v10, "\u706f"

    const-string v11, "\u95f9\u949f"

    const-string v12, "\u5929\u6c14"

    const-string v13, "\u65b0\u95fb"

    const-string v14, "\u6536\u85cf"

    const-string v15, "\u5b9a\u65f6"

    const-string v16, "\u51e0\u70b9"

    const-string v17, "\u4e0b\u4e00\u9996"

    const-string v18, "\u6253\u5f00"

    const-string v19, "\u5173\u95ed"

    const-string v20, "\u600e\u4e48"

    const-string v21, "\u4ec0\u4e48"

    const-string v22, "\u4e3a\u4ec0\u4e48"

    const-string v23, "\u591a\u5c11"

    const-string v24, "\u51e0\u9996"

    const-string v25, "\u5e2e\u6211"

    const-string v26, "\u8bf7\u95ee"

    const-string v27, "\u662f\u4e0d\u662f"

    const-string v28, "\u80fd\u4e0d\u80fd"

    const-string v29, "\u53ef\u4ee5\u5417"

    const-string v30, "\u8bb2\u4e2a"

    const-string v31, "\u8bf4\u4e2a"

    const-string v32, "\u67e5\u4e00\u4e0b"

    const-string v33, "\u8bbe\u7f6e"

    const-string v34, "\u7ffb\u8bd1"

    const-string v35, "\u7f51\u7edc"

    const-string v36, "\u63d0\u9192"

    const-string v37, "\u4e0d\u7528\u4f60\u8bf4"

    const-string v38, "\u5417"

    const-string v39, "\u4ec0\u4e48\u5462"

    filled-new-array/range {v4 .. v39}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_87
    const/16 v4, 0x24

    if-ge v3, v4, :cond_97

    aget-object v4, v2, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_94

    return v1

    :cond_94
    add-int/lit8 v3, v3, 0x1

    goto :goto_87

    :cond_97
    const-string v4, "\u9000\u4e0b"

    const-string v5, "\u5b89\u9759"

    const-string v6, "\u95ed\u5634"

    const-string v7, "\u522b\u8bf4\u4e86"

    const-string v8, "\u4e0d\u8981\u8bf4\u4e86"

    const-string v9, "\u522b\u8bf4\u8bdd"

    const-string v10, "\u4e0d\u8981\u8bf4\u8bdd"

    const-string v11, "\u4f4f\u53e3"

    const-string v12, "\u522b\u5435"

    const-string v13, "\u4f11\u606f\u5427"

    const-string v14, "\u4f60\u4f11\u606f"

    const-string v15, "\u5148\u4f11\u606f"

    const-string v16, "\u4f11\u606f\u4e00\u4e0b"

    const-string v17, "\u522b\u6253\u6270"

    const-string v18, "\u4e0d\u8981\u6253\u6270"

    const-string v19, "\u505c\u6b62\u5bf9\u8bdd"

    const-string v20, "\u7ed3\u675f\u5bf9\u8bdd"

    const-string v21, "\u7ed3\u675f\u4f1a\u8bdd"

    const-string v22, "\u522b\u7406\u6211"

    const-string v23, "\u4e0d\u7528\u7406\u6211"

    const-string v24, "\u4e0b\u7ebf"

    const-string v25, "\u4e0b\u73ed"

    const-string v26, "\u518d\u89c1"

    const-string v27, "\u62dc\u62dc"

    const-string v28, "\u56de\u89c1"

    const-string v29, "\u4e0d\u7528\u4f60"

    const-string v30, "\u4e0b\u53bb\u5427"

    const-string v31, "\u9000\u4e0b\u5427"

    const-string v32, "\u4e0b\u7ebf\u5427"

    const-string v33, "\u4e0b\u73ed\u5427"

    const-string v34, "\u5148\u8fd9\u6837"

    const-string v35, "\u5c31\u8fd9\u6837"

    filled-new-array/range {v4 .. v35}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_dc
    const/16 v4, 0x20

    if-ge v3, v4, :cond_ed

    aget-object v4, v2, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_ea

    const/4 v0, 0x1

    return v0

    :cond_ea
    add-int/lit8 v3, v3, 0x1

    goto :goto_dc

    :cond_ed
    :goto_ed
    return v1
.end method

.method private static prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "type"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "description"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object p1
.end method

.method private static varargs props([Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 7

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p0, :cond_2b

    const/4 v1, 0x0

    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_2b

    aget-object v2, p0, v1

    if-nez v2, :cond_10

    goto :goto_28

    :cond_10
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    :goto_14
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_14

    :cond_28
    :goto_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_2b
    return-object v0
.end method

.method private requestQuit(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget-boolean v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->quitPending:Z

    if-eqz v0, :cond_7

    const-string p1, "OK \u5df2\u5728\u9000\u4e0b\uff08\u91cd\u590d\u89e6\u53d1\u5df2\u5ffd\u7565\uff09"

    return-object p1

    :cond_7
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->quitPending:Z

    if-nez p1, :cond_e

    const-string p1, ""

    :cond_e
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x18

    if-le v0, v1, :cond_1b

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "quit requested ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") -> closing session in 600ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "R1CLIENT"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") -> reuse 60s auto-disconnect path"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    new-instance v1, Lcn/workbuddy/r1client/XiaoZhiWs$9;

    invoke-direct {v1, p0, p1}, Lcn/workbuddy/r1client/XiaoZhiWs$9;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;Ljava/lang/String;)V

    const-wide/16 v2, 0x258

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-string p1, "OK \u5df2\u9000\u51fa\u8046\u542c\u72b6\u6001\uff0c\u7b49\u5f85\u4e0b\u6b21\u5524\u9192"

    return-object p1
.end method

.method private scheduleReconnect()V
    .registers 7

    iget-wide v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->reconnectBackoff:J

    const-wide/16 v2, 0x2

    mul-long v2, v2, v0

    const-wide/16 v4, 0x7530

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->reconnectBackoff:J

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "reconnect in "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "ms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "R1CLIENT"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    new-instance v3, Lcn/workbuddy/r1client/XiaoZhiWs$3;

    invoke-direct {v3, p0}, Lcn/workbuddy/r1client/XiaoZhiWs$3;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;)V

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private sendHello()V
    .registers 10

    const-string v0, "R1CLIENT"

    const-string v1, "hello sent: "

    const-string v2, "hello NOT sent (socket missing): "

    :try_start_6
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "format"

    const-string v5, "opus"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "sample_rate"

    const/16 v5, 0x3e80

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "channels"

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "frame_duration"

    const/16 v6, 0x3c

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "mcp"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "type"

    const-string v8, "hello"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "version"

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v5, "features"

    invoke-virtual {v6, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "transport"

    const-string v5, "websocket"

    invoke-virtual {v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "audio_params"

    invoke-virtual {v6, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendText(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7b

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_77
    invoke-static {v1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    goto :goto_93

    :cond_7b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "hello NOT sent (socket missing)"
    :try_end_8c
    .catchall {:try_start_6 .. :try_end_8c} :catchall_8d

    goto :goto_77

    :catchall_8d
    move-exception v1

    const-string v2, "sendHello threw"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_93
    return-void
.end method

.method private sendMcpInitializeResult(I)V
    .registers 6

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "name"

    const-string v2, "r1-client"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "version"

    const-string v2, "1.3.6"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "protocolVersion"

    const-string v3, "2024-11-05"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "capabilities"

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "serverInfo"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-direct {p0, p1, v1}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendMcpResult(ILorg/json/JSONObject;)V
    :try_end_31
    .catchall {:try_start_0 .. :try_end_31} :catchall_32

    goto :goto_3a

    :catchall_32
    move-exception p1

    const-string v0, "R1CLIENT"

    const-string v1, "sendMcpInitializeResult threw"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_3a
    return-void
.end method

.method private sendMcpResult(ILorg/json/JSONObject;)V
    .registers 7

    const-string v0, "-> mcp result id="

    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "jsonrpc"

    const-string v3, "2.0"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "id"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "result"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "type"

    const-string v3, "mcp"

    invoke-virtual {p2, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "payload"

    invoke-virtual {p2, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendText(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4b

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_42
    .catchall {:try_start_2 .. :try_end_42} :catchall_43

    goto :goto_4b

    :catchall_43
    move-exception p1

    const-string p2, "R1CLIENT"

    const-string v0, "sendMcpResult threw"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4b
    :goto_4b
    return-void
.end method

.method private sendMcpToolsResult(I)V
    .registers 23

    move-object/from16 v1, p0

    move/from16 v0, p1

    const-string v2, "book"

    const-string v3, "narrator"

    const-string v4, "name"

    const-string v5, "keyword"

    const-string v6, "count"

    const-string v7, "artist"

    const-string v8, "title"

    const-string v9, "index"

    const-string v10, "integer"

    const-string v11, "string"

    invoke-static {}, Lcn/workbuddy/r1client/PlayerBridge;->isMyMusic()Z

    move-result v12

    const-string v13, "tools"

    const-string v14, "R1CLIENT"

    const-string v15, "-> mcp tools/list: "

    if-nez v12, :cond_5d

    :try_start_24
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-direct {v1, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->addLightTools(Lorg/json/JSONArray;)V

    invoke-direct {v1, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->addAlarmTools(Lorg/json/JSONArray;)V

    invoke-direct {v1, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->addSessionTools(Lorg/json/JSONArray;)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-direct {v1, v0, v3}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendMcpResult(ILorg/json/JSONObject;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " tools (\u81ea\u5b9a\u4e49\u97f3\u4e50\u5e93\u5df2\u5173\u95ed \u21d2 \u706f\u63a7 + \u95f9\u949f + \u4f1a\u8bdd)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_55
    .catchall {:try_start_24 .. :try_end_55} :catchall_56

    goto :goto_5c

    :catchall_56
    move-exception v0

    const-string v2, "sendMcpToolsResult(light only) threw"

    invoke-static {v14, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_5c
    return-void

    :cond_5d
    :try_start_5d
    new-instance v12, Lorg/json/JSONArray;

    invoke-direct {v12}, Lorg/json/JSONArray;-><init>()V
    :try_end_62
    .catchall {:try_start_5d .. :try_end_62} :catchall_2d7

    move-object/from16 v16, v14

    :try_start_64
    const-string v14, "play_song"

    move-object/from16 v17, v15

    const-string v15, "\u64ad\u653e**\u6307\u5b9a\u7684\u67d0\u4e00\u9996**\u6b4c\u3002\u7528\u6237\u8bf4\u300c\u64ad\u653e\u6674\u5929\u300d\u300c\u6211\u60f3\u542c\u4e03\u91cc\u9999\u300d\u65f6\u7528\u8fd9\u4e2a\uff0c\u5fc5\u987b\u4f20 title\uff08\u5b8c\u6574\u6b4c\u540d\uff09\u3002\u5b83\u4f1a\u628a\u8fd9\u4e00\u9996\u6392\u5728\u7b2c\u4e00\u4f4d\u3001\u540e\u9762\u63a5\u4e0a\u6574\u4e2a\u66f2\u5e93\uff0c\u64ad\u5b8c\u81ea\u52a8\u7eed\u64ad\uff1b\u5982\u679c\u4f60\u60f3\u8fde\u64ad\u67d0\u4e2a\u6b4c\u624b\u7684**\u591a\u9996**\uff0c\u6539\u7528 play_artist\u3002\u4e0d\u77e5\u9053\u8be5\u64ad\u4ec0\u4e48\u65f6\u5148\u7528 list \u6216 search \u67e5\u5e93\u91cc\u6709\u4ec0\u4e48\u3002\u26a0\ufe0f \u7535\u53f0\uff08\u5148\u950b898\u3001FM91.8 \u8fd9\u7c7b\uff09\u4e0d\u662f\u6b4c\uff0c\u8981\u7528 play_radio\u3002\u8fd9\u662f\u8ba9\u97f3\u7bb1\u51fa\u58f0\u7684\u5165\u53e3\u4e4b\u4e00\uff0c\u4e0d\u8981\u53ea\u8c03 play\u3002\u2605 \u7528\u6237\u628a**\u6b4c\u624b\u548c\u6b4c\u540d\u4e00\u8d77\u8bf4\u4e86**\uff08\u300c\u64ad\u653e\u5468\u6770\u4f26\u7684\u6674\u5929\u300d\u300c\u6211\u60f3\u542c\u9648\u5955\u8fc5\u7684\u6d6e\u5938\u300d\uff09\uff0c\u8bf7\u628a\u6574\u53e5**\u539f\u6837**\u4f20\u8fdb title\uff0c\u4e0d\u8981\u81ea\u5df1\u62c6\u6210\u53ea\u6709\u6b4c\u540d \u2014\u2014 \u540e\u53f0\u4f1a\u6309\u6b4c\u624b+\u6b4c\u540d\u4e00\u8d77\u5339\u914d\uff0c\u4f60\u53ea\u4f20\u6b4c\u540d\u7684\u8bdd\u5f88\u53ef\u80fd\u6311\u5230\u7ffb\u5531\u7248\u3002\u2605 \u7528\u6237**\u70b9\u540d\u8981\u542c\u67d0\u9996\u6b4c**\u65f6\uff0c\u76f4\u63a5\u8c03\u8fd9\u4e2a\uff08\u54ea\u6015\u4f60\u89c9\u5f97\u5e93\u91cc\u53ef\u80fd\u6ca1\u6709\uff09\u2014\u2014 \u540e\u53f0\u4f1a\u5148\u67e5\u672c\u5730\u66f2\u5e93\uff0c\u6ca1\u6709\u5c31**\u81ea\u52a8\u53bb\u5728\u7ebf\u641c\u7d22**\u5e76\u64ad\u653e\uff1b**\u4e0d\u8981**\u5148\u8c03 search \u8bd5\u63a2\uff08search \u53ea\u8986\u76d6\u672c\u5730\u66f2\u5e93\u6c60\uff0c\u641c\u4e0d\u5230\u4e0d\u4ee3\u8868\u6ca1\u6709\u8fd9\u9996\u6b4c\uff09\u3002\u2605 \u8fd4\u56de\u7ed3\u679c\u91cc\u5982\u679c\u5199\u4e86\u300c\u8fd8\u6709 N \u9996\u540c\u540d\u7684\u300d\uff0c\u8bf4\u660e\u5e93\u91cc\u6709\u591a\u4e2a\u7248\u672c\uff08\u539f\u5531/\u7ffb\u5531/Live\uff09\uff0c**\u5fc5\u987b\u628a\u8fd9\u4ef6\u4e8b\u544a\u8bc9\u7528\u6237**\u5e76\u95ee\u8981\u4e0d\u8981\u6362\uff08\u5982\u300c\u8fd8\u627e\u5230\u5468\u6770\u4f26\u7248\u7684\uff0c\u8981\u542c\u5417\u300d\uff09\uff0c\u4e0d\u8981\u95f7\u58f0\u64ad\u5b8c\u5c31\u5f53\u5b8c\u4e8b\u3002"

    const-string v0, "\u6b4c\u540d\uff0c\u5982\u300c\u6674\u5929\u300d\uff1b\u6b4c\u624b+\u6b4c\u540d\u4e00\u8d77\u8bf4\u65f6\u6574\u53e5\u539f\u6837\u4f20\u5165\uff0c\u5982\u300c\u5468\u6770\u4f26\u7684\u6674\u5929\u300d"

    invoke-static {v8, v11, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v14, v15, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "play_artist"

    const-string v14, "\u968f\u673a\u8fde\u64ad\u67d0\u4e2a\u6b4c\u624b\uff08\u6216\u67d0\u4e2a\u5173\u952e\u8bcd\uff09\u7684**\u591a\u9996**\u6b4c\u3002\u7528\u6237\u8bf4\u300c\u653e\u5468\u6770\u4f26\u7684\u6b4c\u300d\u300c\u6765\u51e0\u9996\u9093\u4e3d\u541b\u300d\u300c\u968f\u4fbf\u653e\u70b9\u5468\u6770\u4f26\u300d\u300c\u6211\u60f3\u542c\u738b\u83f2\u7684\u6b4c\u300d\u65f6\u7528\u8fd9\u4e2a \u2014\u2014 \u51e1\u662f**\u6307\u5b9a\u4e86\u6b4c\u624b\u4f46\u6ca1\u6307\u5b9a\u5177\u4f53\u6b4c\u540d**\uff0c\u4e00\u5f8b\u7528\u5b83\uff0c\u4e0d\u8981\u7528 play_song\uff08\u90a3\u4e2a\u53ea\u64ad\u4e00\u9996\uff09\u3001\u4e5f\u4e0d\u8981\u7528 random\uff08\u90a3\u662f\u5168\u5e93\u968f\u673a\uff09\u3002\u4e0d\u77e5\u9053\u5e93\u91cc\u6709\u54ea\u4e9b\u6b4c\u624b\u65f6\uff0c\u5148\u7528 list \u770b\u6b4c\u624b\u5217\u8868\u3002\u2605 \u540e\u53f0\u4f1a**\u81ea\u52a8\u8865\u4e0a\u5728\u7ebf\u641c\u5230\u7684\u540c\u6b4c\u624b\u6b4c\u66f2**\uff08\u672c\u5730\u66f2\u5e93 + \u5728\u7ebf\u66f2\u5e93\u4e00\u8d77\u653e\uff09\uff0c\u6240\u4ee5\u54ea\u6015\u672c\u5730\u6c60\u91cc\u8fd9\u4e2a\u6b4c\u624b\u53ea\u6709\u4e24\u4e09\u9996\uff0c\u4e5f\u4e0d\u7528\u62c5\u5fc3\u4e0d\u591f\u653e\uff1b\u672c\u5730\u6c60\u91cc**\u5b8c\u5168\u6ca1\u6709**\u8fd9\u4e2a\u6b4c\u624b\u65f6\uff0c\u5b83\u4e5f\u4f1a\u76f4\u63a5\u53bb\u5728\u7ebf\u627e\u6765\u64ad\uff0c**\u4e0d\u8981**\u56e0\u4e3a\u4f60\u89c9\u5f97\u5e93\u91cc\u53ef\u80fd\u6ca1\u6709\u5c31\u56de\u590d\u7528\u6237\u300c\u627e\u4e0d\u5230\u300d\u3002\u7ed3\u679c\u8bdd\u672f\u91cc\u4f1a\u5199\u660e\u300c\u672c\u5730 N \u9996 + \u5728\u7ebf M \u9996\u300d\uff0c\u7167\u539f\u6837\u544a\u8bc9\u7528\u6237\u5373\u53ef\u3002\u6ce8\u610f\uff1a\u5982\u679c**\u8fde\u6b4c\u624b/\u5173\u952e\u8bcd\u90fd\u6ca1\u6709**\uff08\u5982\u300c\u968f\u673a\u653e 5 \u9996\u300d\uff09\uff0c\u8bf7\u7528 random \u7684 count"

    const/4 v15, 0x2

    move-object/from16 v18, v13

    new-array v13, v15, [Lorg/json/JSONObject;

    const-string v15, "\u6b4c\u624b\u540d\uff0c\u5982\u300c\u5468\u6770\u4f26\u300d\uff1b\u4e5f\u53ef\u4ee5\u662f\u98ce\u683c/\u4e13\u8f91\u7b49\u4efb\u610f\u5173\u952e\u8bcd"

    invoke-static {v7, v11, v15}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    const/16 v19, 0x0

    aput-object v15, v13, v19

    const-string v15, "\u8981\u64ad\u51e0\u9996\uff1b**\u4e0d\u586b = \u8fd9\u4e2a\u6b4c\u624b\u7684\u5168\u90e8\u6b4c\u66f2**\u3002\u53ea\u6709\u7528\u6237\u660e\u786e\u8bf4\u4e86\u6570\u91cf\uff08\u300c\u653e 5 \u9996\u5468\u6770\u4f26\u300d\u300c\u6765 3 \u9996\u300d\uff09\u624d\u586b\uff0c\u6ca1\u8bf4\u6570\u91cf\u5c31\u4e0d\u8981\u586b"

    invoke-static {v6, v10, v15}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    const/16 v20, 0x1

    aput-object v15, v13, v20

    invoke-static {v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v13

    invoke-static {v0, v14, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "play_index"

    const-string v13, "\u64ad\u653e\u97f3\u4e50\u5e93\u91cc**\u7b2c N \u9996**\u3002\u5e8f\u53f7\u4ece 1 \u5f00\u59cb\uff0c\u5fc5\u987b\u5148\u901a\u8fc7 search \u6216 list \u62ff\u5230\u5e26\u5e8f\u53f7\u7684\u5217\u8868\u624d\u77e5\u9053\u7b2c\u51e0\u9996\u662f\u4ec0\u4e48\u3002\u26a0\ufe0f \u8fd9\u4e2a\u5de5\u5177\u4f1a\u628a**\u6574\u5f20\u66f2\u5e93\u5217\u8868\u63a8\u6210\u65b0\u7684\u64ad\u653e\u961f\u5217**\uff0c\u9876\u6389\u5f53\u524d\u6b63\u5728\u64ad\u7684\u4e00\u5207\u5185\u5bb9 \u2014\u2014 **\u6709\u58f0\u4e66/\u8bc4\u4e66\u8df3\u96c6\u7edd\u5bf9\u4e0d\u8981\u7528**\uff08\u4f1a\u628a\u6b63\u5728\u542c\u7684\u4e66\u9876\u6210\u66f2\u5e93\u91cc\u7684\u6b4c\uff09\uff01\u8df3\u96c6\u7528 ab_play \u4f20 ep\uff1b\u60f3\u5728**\u5f53\u524d\u64ad\u653e\u5217\u8868**\u5185\u8df3\u5230\u7b2c N \u9996\uff08\u4e0d\u6362\u5217\u8868\u3001\u4e0d\u6253\u65ad\u987a\u5e8f\uff09\u7528 play_at\u3002"

    const-string v14, "\u7b2c\u51e0\u9996\uff0c\u4ece 1 \u5f00\u59cb\u7684\u6b63\u6574\u6570"

    invoke-static {v9, v10, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    invoke-static {v0, v13, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "play_at"

    const-string v13, "\u8df3\u5230**\u5f53\u524d\u64ad\u653e\u5217\u8868**\u7684\u7b2c N \u9996\uff08\u5e8f\u53f7\u4ece 1 \u5f00\u59cb\uff09\uff0c**\u4e0d\u6539\u53d8\u5217\u8868\u5185\u5bb9\u548c\u987a\u5e8f**\u3002\u7528\u6237\u8bf4\u300c\u8df3\u5230\u5217\u8868\u7b2c 3 \u9996\u300d\u300c\u64ad\u5217\u8868\u91cc\u7684\u7b2c 8 \u4e2a\u300d\u300c\u56de\u5230\u7b2c\u4e00\u9996\u300d\u8fd9\u7c7b**\u5728\u5f53\u524d\u961f\u5217\u5185\u8df3\u8f6c**\u65f6\u7528\u3002\u26a0\ufe0f \u60f3\u653e**\u66f2\u5e93**\u91cc\u7b2c N \u9996\u624d\u7528 play_index\uff1b\u6709\u58f0\u4e66\u8df3\u96c6\u7528 ab_play \u4f20 ep\u3002"

    const-string v14, "\u5f53\u524d\u64ad\u653e\u5217\u8868\u7684\u7b2c\u51e0\u9996\uff0c\u4ece 1 \u5f00\u59cb"

    invoke-static {v9, v10, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    invoke-static {v0, v13, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "search"

    const-string v13, "\u53ea\u67e5\u8be2\u4e0d\u64ad\u653e\uff1a\u6309\u6b4c\u540d\u6216\u6b4c\u624b\u641c\u51fa\u5339\u914d\u7684\u66f2\u76ee\uff0c**\u8fd4\u56de\u5e26\u5e8f\u53f7\u7684\u5217\u8868**\u3002\u7528\u6237\u95ee\u300c\u6709\u6ca1\u6709\u5468\u6770\u4f26\u7684\u6b4c\u300d\u300c\u5e93\u91cc\u6709\u4ec0\u4e48\u9093\u4e3d\u541b\u300d\u65f6\u7528\uff1b\u6216\u8005\u5f53\u4f60\u9700\u8981\u5e8f\u53f7\u6765\u8c03 play_index \u65f6\u5148\u7528\u5b83\u3002\u26a0\ufe0f \u5b83**\u53ea\u8986\u76d6\u672c\u5730\u66f2\u5e93\u6c60**\uff08\u7ea6 100 \u9996\uff09\uff0c\u641c\u4e0d\u5230\u2260\u6ca1\u6709\u8fd9\u9996\u6b4c\uff1b\u7528\u6237\u660e\u786e\u8981\u542c\u67d0\u9996\u6b4c\u65f6\u8bf7\u76f4\u63a5\u8c03 play_song\uff08\u540e\u53f0\u4f1a\u81ea\u52a8\u5728\u7ebf\u641c\uff09\uff0c\u4e0d\u8981\u7528\u8fd9\u91cc\u7684\u7a7a\u7ed3\u679c\u56de\u590d\u7528\u6237\u300c\u6ca1\u627e\u5230\u300d\u3002"

    const-string v14, "\u6b4c\u540d\u6216\u6b4c\u624b\u540d\u5173\u952e\u8bcd"

    invoke-static {v5, v11, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    invoke-static {v0, v13, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "random"

    const-string v13, "\u5f00\u59cb\u968f\u673a\u64ad\u653e\u3002\u9ed8\u8ba4**\u6574\u4e2a\u66f2\u5e93**\u968f\u673a\u6392\u8fdb\u64ad\u653e\u5217\u8868\uff08\u64ad\u5b8c\u81ea\u52a8\u7eed\u4e0d\u4f1a\u505c\uff09\u3002\u7528\u6237\u8bf4\u300c\u6765\u70b9\u97f3\u4e50\u300d\u300c\u968f\u4fbf\u653e\u300d\u300c\u64ad\u653e\u97f3\u4e50\u300d\u300c\u653e\u70b9\u6b4c\u300d\u300c\u968f\u673a\u64ad\u653e\u300d\u2014\u2014\u53ea\u8981**\u6ca1\u6709\u6307\u5b9a\u6b4c\u624b\u4e5f\u6ca1\u6709\u6307\u5b9a\u6b4c\u540d**\uff0c\u4e00\u5f8b\u7528\u8fd9\u4e2a\uff0c\u4e0d\u8981\u7528 next\u3002\u26a0\ufe0f \u7528\u6237\u8bf4\u4e86**\u6570\u91cf**\uff08\u300c\u968f\u673a\u653e 5 \u9996\u300d\u300c\u6765 3 \u9996\u300d\u300c\u653e\u5341\u9996\u300d\uff09\u65f6\u5fc5\u987b\u4f20 count\uff0c**\u7edd\u5bf9\u4e0d\u8981\u7528 next \u53bb\u4e00\u9996\u9996\u51d1\u6570** \u2014\u2014 next \u53ea\u662f\u5207\u4e0b\u4e00\u66f2\uff0c\u65e2\u4e0d\u4f1a\u9650\u5236\u64ad\u653e\u5217\u8868\u957f\u5ea6\uff0c\u8fd8\u4f1a\u628a\u6b63\u5728\u64ad\u7684\u6b4c\u5207\u6389\u3002\u5982\u679c\u6307\u5b9a\u4e86\u6b4c\u624b\uff08\u5982\u300c\u653e\u70b9\u5468\u6770\u4f26\u300d\uff09\uff0c\u8bf7\u7528 play_artist\uff08\u5b83\u4e5f\u6709 count\uff09\u3002\u26a0\ufe0f \u7528\u6237\u8bf4\u4e86\u300c**\u5728\u7ebf**\u968f\u673a\u300d\u300c\u7f51\u7edc\u7684\u6b4c\u300d\u300c\u6362\u4e00\u6279\u300d\u300c\u6765\u70b9\u6ca1\u542c\u8fc7\u7684\u300d\u8fd9\u7c7b\u610f\u601d\uff0c\u8bf7\u7528 random_online\uff08\u6bcf\u6b21\u91cd\u65b0\u62c9\u4e00\u6279\u65b0\u7684\uff09\uff0c\u4e0d\u8981\u7528\u8fd9\u4e2a \u2014\u2014 \u8fd9\u4e2a\u64ad\u7684\u662f\u672c\u5730\u66f2\u5e93\u5feb\u7167\uff0c\u5185\u5bb9\u6bcf\u6b21\u90fd\u4e00\u6837\u3002\u8fd9\u662f\u300c\u4ece\u65e0\u5230\u6709\u5f00\u59cb\u64ad\u300d\u7684\u5165\u53e3\u3002"

    const-string v14, "\u8981\u968f\u673a\u51e0\u9996\uff1b**\u4e0d\u586b = \u6574\u4e2a\u66f2\u5e93**\u3002\u7528\u6237\u8bf4\u300c\u968f\u673a\u653e 5 \u9996\u300d\u5c31\u586b 5"

    invoke-static {v6, v10, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    invoke-static {v0, v13, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "random_online"

    const-string v13, "\u4ece**\u7f51\u7edc\u5728\u7ebf\u66f2\u5e93**\u968f\u673a\u62c9\u4e00\u6279\u6b4c\u6765\u653e\uff0c**\u6bcf\u6b21\u90fd\u662f\u65b0\u7684\u4e00\u6279**\u3002\u7528\u6237\u8bf4\u300c\u968f\u673a\u64ad\u653e\u5728\u7ebf\u97f3\u4e50\u300d\u300c\u653e\u70b9\u5728\u7ebf\u7684\u6b4c\u300d\u300c\u5728\u7ebf\u968f\u673a\u64ad\u653e\u300d\u300c\u6362\u4e00\u6279\u6b4c\u300d\u300c\u653e\u70b9\u6ca1\u542c\u8fc7\u7684\u300d\u300c\u6765\u70b9\u65b0\u6b4c\u300d\u65f6\u7528\u8fd9\u4e2a \u2014\u2014 \u51e1\u662f**\u5e26\u300c\u5728\u7ebf / \u7f51\u7edc / \u65b0\u7684\u4e00\u6279 / \u6362\u4e00\u6279\u300d\u8fd9\u7c7b\u610f\u601d**\u3001\u53c8\u6ca1\u6709\u6307\u5b9a\u6b4c\u624b\u548c\u6b4c\u540d\uff0c\u4e00\u5f8b\u7528\u5b83\uff0c\u4e0d\u8981\u7528 random\u3002\u26a0\ufe0f \u4e0e random \u7684\u533a\u522b\uff1arandom \u64ad\u7684\u662f**\u672c\u5730\u66f2\u5e93\u5feb\u7167**\uff08\u542f\u52a8\u65f6\u52a0\u8f7d\u7684\u90a3\u6279\uff0c\u5185\u5bb9\u56fa\u5b9a\u4e0d\u53d8\uff09\uff1b\u8fd9\u4e2a\u6bcf\u6b21\u90fd\u53bb\u7f51\u7edc\u66f2\u5e93\u91cd\u65b0\u6447\u4e00\u6279\uff0c\u5185\u5bb9\u4e0d\u4e00\u6837\u3002\u5982\u679c\u6307\u5b9a\u4e86\u6b4c\u624b\uff08\u300c\u5728\u7ebf\u653e\u70b9\u5468\u6770\u4f26\u300d\uff09\uff0c\u8bf7\u7528 play_artist \u2014\u2014 \u5b83\u73b0\u5728\u4e5f\u4f1a\u540c\u65f6\u641c\u5728\u7ebf\u7684\u6b4c\u3002"

    const-string v14, "\u8981\u51e0\u9996\uff1b**\u4e0d\u586b = 100 \u9996**\uff08\u9ed8\u8ba4\u4e00\u6279\u5c31\u662f 100\uff09\u3002\u7528\u6237\u8bf4\u300c\u5728\u7ebf\u968f\u673a\u653e 20 \u9996\u300d\u5c31\u586b 20"

    invoke-static {v6, v10, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v0, v13, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "list"

    const-string v6, "\u5217\u51fa**\u672c\u5730\u66f2\u5e93**\u6982\u51b5\uff1a\u6709\u54ea\u4e9b\u6b4c\u624b\uff08\u5404\u591a\u5c11\u9996\uff09\u3001\u5e26\u5e8f\u53f7\u7684\u6837\u4f8b\u3001\u7535\u53f0\u5217\u8868\u3002\u7528\u6237\u95ee\u300c\u672c\u5730\u6b4c\u66f2\u91cc\u6709\u4ec0\u4e48\u300d\u300c\u672c\u5730\u6709\u591a\u5c11\u9996\u300d\u300c\u80fd\u653e\u4ec0\u4e48\u300d\u300c\u6709\u54ea\u4e9b\u6b4c\u624b\u300d\u65f6\u7528\uff1b\u60f3\u77e5\u9053\u67d0\u4e2a\u6b4c\u624b\u5177\u4f53\u6709\u54ea\u4e9b\u6b4c\u8bf7\u7528 search\u3002\u2605 \u8fd4\u56de\u91cc\u300c\u672c\u5730\u5171 N \u9996\u300d\u624d\u662f\u672c\u5730\u66f2\u5e93\u7684\u6570\u91cf\uff0c\u300c\u53e6\u6536\u5f55\u4e86 M \u9996\u5728\u7ebf\u542c\u8fc7\u7684\u6b4c\u300d\u4e0d\u5c5e\u4e8e\u672c\u5730 \u2014\u2014 \u8f6c\u8ff0\u65f6\u522b\u628a\u4e24\u8005\u6df7\u5728\u4e00\u8d77\u3002"

    const/4 v13, 0x0

    invoke-static {v0, v6, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "pause"

    const-string v6, "\u6682\u505c\u5f53\u524d\u6b63\u5728\u64ad\u653e\u7684\u97f3\u4e50"

    invoke-static {v0, v6, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "play"

    const-string v6, "\u7ee7\u7eed\u64ad\u653e\uff08\u63a5\u6682\u505c\u5904\uff09\u3002\u53ea\u6709\u7528\u6237\u8bf4\u300c\u7ee7\u7eed/\u63a5\u7740\u653e\u300d\u3001\u4e14\u4e4b\u524d\u786e\u5b9e\u5728\u64ad\u65f6\u624d\u7528\uff1b\u8fd9\u4e0d\u4f1a\u9009\u6b4c\uff0c\u8981\u64ad\u65b0\u6b4c\u8bf7\u7528 play_song"

    invoke-static {v0, v6, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "stop"

    const-string v6, "\u505c\u6b62\u64ad\u653e"

    invoke-static {v0, v6, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "next"

    const-string v6, "\u4e0b\u4e00\u66f2\u3002**\u6b63\u5728\u64ad\u6709\u58f0\u4e66/\u8282\u76ee\u65f6\u4e5f\u7528\u5b83**\uff1a\u961f\u5217\u91cc\u6709\u4e0b\u4e00\u9996\u5c31\u76f4\u63a5\u5207\uff0c\u5230\u64ad\u653e\u5217\u8868\u672b\u5c3e\u4f1a\u81ea\u52a8\u7eed\u62c9\u4e0b\u4e00\u96c6\u2014\u2014\u7528\u6237\u8bf4\u300c\u4e0b\u4e00\u96c6\u300d\u300c\u4e0b\u4e00\u56de\u300d\u300c\u64ad\u4e0b\u4e00\u96c6\u300d\u7528\u5b83\u6216 ab_next \u90fd\u884c\uff1b\u5982\u679c\u5f53\u524d\u6ca1\u5728\u64ad\uff0c\u7528\u6237\u8bf4\u300c\u64ad\u653e\u97f3\u4e50\u300d\u8bf7\u7528 random\uff0c\u7528\u8fd9\u4e2a\u4e0d\u4f1a\u5f00\u59cb\u64ad\u653e\u3002\u26a0\ufe0f \u5b83**\u4e0d\u662f**\u9009\u6b4c/\u51d1\u6570\u91cf\u5de5\u5177\uff1a\u7528\u6237\u8981\u300c\u653e 5 \u9996\u300d\u8bf7\u7528 random \u6216 play_artist \u7684 count\uff0c\u8fde\u7eed\u8c03 next \u53ea\u4f1a\u4e0d\u505c\u5207\u6b4c"

    invoke-static {v0, v6, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "prev"

    const-string v6, "\u4e0a\u4e00\u66f2\u3002**\u53ea\u6709\u5728\u97f3\u4e50\u6b63\u5728\u64ad\u653e\u65f6**\u624d\u7528"

    invoke-static {v0, v6, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "volume"

    const-string v6, "\u8bbe\u7f6e\u97f3\u91cf 0~100"

    const-string v14, "level"

    const-string v15, "\u97f3\u91cf 0~100"

    invoke-static {v14, v10, v15}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    invoke-static {v0, v6, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "play_radio"

    const-string v6, "\u64ad\u653e**\u7f51\u7edc\u7535\u53f0**\u3002\u7528\u6237\u8bf4\u300c\u64ad\u653e\u5148\u950b898\u300d\u300c\u542c FM91.8\u300d\u300c\u653e\u4e2a\u7535\u53f0\u300d\u300c\u6362\u4e2a\u7535\u53f0\u300d\u65f6\u7528\u8fd9\u4e2a\uff0c\u4f20 name = \u7535\u53f0\u540d\uff08\u7528 list \u80fd\u67e5\u5230\u6709\u54ea\u4e9b\u7535\u53f0\uff09\u3002\u26a0\ufe0f \u7535\u53f0\u540d\u4e0d\u662f\u7f51\u5740\uff0c**\u7edd\u5bf9\u4e0d\u8981**\u81ea\u5df1\u62fc\u9020 URL\uff08\u4f8b\u5982\u628a\u300cFM91.8\u300d\u5199\u6210 http://fm91.8\uff09\uff0c\u4e5f\u4e0d\u8981\u7528 play_url \u64ad\u7535\u53f0\u3002\u8981\u8bf4**\u5b8c\u6574\u53f0\u540d**\uff08\u5982\u300c\u4e0a\u6d77\u7ecf\u5178\u97f3\u4e50\u5e7f\u64ad\u300d\u300cGroove Salad\u300d\uff09\uff0c\u53ea\u8bf4\u300c\u97f3\u4e50\u53f0\u300d\u8fd9\u79cd\u6cdb\u8bcd\u5339\u914d\u4e0d\u4e0a\u3002\u7f51\u7edc\u6d41\u8981\u7f13\u51b2\uff0c\u53ef\u80fd\u51e0\u79d2\u540e\u624d\u51fa\u58f0\u3002\u26a0\ufe0f \u4e00\u6b21\u53ea\u64ad\u4e00\u4e2a\u53f0 \u2014\u2014 \u7528\u6237\u8981\u628a**\u6240\u6709**\u7535\u53f0\u6392\u8fdb\u64ad\u653e\u5217\u8868\uff08\u300c\u6240\u6709\u7535\u53f0\u90fd\u653e\u4e00\u904d\u300d\u300c\u7535\u53f0\u5168\u52a0\u8fdb\u53bb\u300d\uff09\u8bf7\u7528 play_radio_all\u3002\u2605 \u7528\u6237\u8bf4\u300c\u7b2c 3 \u4e2a\u7535\u53f0\u300d\u300c\u7b2c\u4e09\u4e2a\u300d\u300c3 \u53f7\u53f0\u300d\u8fd9\u79cd**\u5e8f\u53f7**\u65f6\uff0c**\u5fc5\u987b\u4f20 index = \u90a3\u4e2a\u6570\u5b57**\uff083\uff09\uff0c\u4e0d\u8981\u53bb\u731c\u53f0\u540d\u3001\u4e5f\u4e0d\u8981\u6539\u7528\u522b\u7684\u5de5\u5177\uff1b\u5e8f\u53f7\u5c31\u662f list \u91cc\u7535\u53f0\u540d\u5b57\u524d\u7684\u90a3\u4e2a\u7f16\u53f7\u3002"

    const/4 v14, 0x2

    new-array v15, v14, [Lorg/json/JSONObject;

    const-string v14, "\u7535\u53f0\u540d\uff0c\u5982\u300c\u5148\u950b898\u300d\u300cFM91.8\u300d\uff1b\u4e5f\u53ef\u4ee5\u76f4\u63a5\u5199\u300c\u7b2c3\u4e2a\u300d\u8fd9\u7c7b\u5e8f\u53f7"

    invoke-static {v4, v11, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    aput-object v14, v15, v19

    const-string v14, "\u53ef\u9009\uff1a\u7b2c\u51e0\u4e2a\u7535\u53f0\uff081 \u5f00\u59cb\uff09\u3002\u7528\u6237\u8bf4\u300c\u7b2c N \u4e2a\u7535\u53f0\u300d\u65f6\u586b\u8fd9\u4e2a"

    invoke-static {v9, v10, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    aput-object v14, v15, v20

    invoke-static {v15}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v14

    invoke-static {v0, v6, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "play_radio_all"

    const-string v6, "\u628a**\u6240\u6709\u7f51\u7edc\u7535\u53f0**\u6392\u8fdb\u64ad\u653e\u5217\u8868\u5e76\u5f00\u59cb\u64ad\u7b2c\u4e00\u4e2a\u3002\u7528\u6237\u8bf4\u300c\u628a\u6240\u6709\u7535\u53f0\u52a0\u8fdb\u64ad\u653e\u5217\u8868\u300d\u300c\u6240\u6709\u7535\u53f0\u90fd\u653e\u4e00\u904d\u300d\u300c\u7535\u53f0\u5168\u90e8\u6765\u4e00\u904d\u300d\u65f6\u7528\u8fd9\u4e2a\uff08\u4e0d\u7528\u4f20 name\uff09\u3002\u60f3\u4ece\u67d0\u4e2a\u53f0\u5f00\u59cb\u5c31\u4f20 name = \u90a3\u4e2a\u53f0\u540d\uff0c\u5b83\u4f1a\u88ab\u6392\u5230\u7b2c\u4e00\u4e2a\u3002\u6392\u597d\u540e\u8bf4\u300c\u4e0b\u4e00\u9996\u300d\u300c\u4e0a\u4e00\u9996\u300d\u53ef\u4ee5\u6362\u53f0\uff1b\u26a0\ufe0f \u76f4\u64ad\u6d41\u6ca1\u6709\u7ed3\u5c3e\uff0c**\u4e0d\u4f1a\u81ea\u52a8\u8df3\u4e0b\u4e00\u4e2a\u53f0**\uff0c\u6362\u53f0\u53ea\u80fd\u624b\u52a8\u3002\u26a0\ufe0f \u7528\u6237\u8bf4\u7684\u662f\u300c\u7b2c N \u4e2a\u7535\u53f0\u300d\u8fd9\u79cd**\u67d0\u4e00\u4e2a**\u53f0\uff0c\u8bf7\u6539\u7528 play_radio \u5e76\u4f20 index\uff0c\u4e0d\u8981\u7528\u8fd9\u4e2a\u628a\u6574\u5f20\u5217\u8868\u63a8\u8fc7\u53bb\u3002"

    const/4 v14, 0x2

    new-array v15, v14, [Lorg/json/JSONObject;

    const-string v14, "\u53ef\u9009\uff1a\u4ece\u54ea\u4e2a\u53f0\u5f00\u59cb\u64ad\uff08\u5b8c\u6574\u53f0\u540d\uff09"

    invoke-static {v4, v11, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    aput-object v4, v15, v19

    const-string v4, "\u53ef\u9009\uff1a\u4ece\u7b2c\u51e0\u4e2a\u7535\u53f0\u5f00\u59cb\uff081 \u5f00\u59cb\uff09"

    invoke-static {v9, v10, v4}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    aput-object v4, v15, v20

    invoke-static {v15}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v0, v6, v4}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "play_url"

    const-string v4, "\u64ad\u653e\u4e00\u4e2a**\u7528\u6237\u660e\u786e\u7ed9\u51fa\u7684**\u5b8c\u6574\u97f3\u9891\u7f51\u5740\uff08http/https\uff09\u3002\u26a0\ufe0f \u53ea\u6709\u7528\u6237\u771f\u7684\u5ff5\u51fa\u4e86/\u7ed9\u51fa\u4e86\u5b8c\u6574\u7f51\u5740\u65f6\u624d\u7528\uff1b**\u4e0d\u8981\u81ea\u5df1\u731c\u6d4b\u6216\u62fc\u9020\u7f51\u5740**\u3002\u8981\u64ad\u7535\u53f0\u8bf7\u7528 play_radio\uff08\u4f20\u7535\u53f0\u540d\uff09\uff0c\u8981\u64ad\u5e93\u91cc\u7684\u6b4c\u7528 play_song\u3002"

    const-string v6, "url"

    const-string v9, "\u5b8c\u6574\u7684 http/https \u97f3\u9891\u5730\u5740"

    invoke-static {v6, v11, v9}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v0, v4, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "status"

    const-string v4, "\u67e5\u8be2\u97f3\u7bb1**\u5f53\u524d\u662f\u4e0d\u662f\u5728\u653e\u6b4c\u3001\u653e\u7684\u662f\u54ea\u4e00\u9996**\u3002\u7528\u6237\u95ee\u300c\u73b0\u5728\u653e\u7684\u4ec0\u4e48\u6b4c\u300d\u300c\u5728\u653e\u5417\u300d\u300c\u6682\u505c\u4e00\u4e0b\u300d\u300c\u58f0\u97f3\u5173\u5c0f\u70b9\u300d\u8fd9\u7c7b\u95ee\u9898**\u5148\u67e5\u8fd9\u4e2a**\uff0c\u4e0d\u8981\u51ed\u7a7a\u56de\u7b54\u3002\u8fd4\u56de\u91cc\u6709\u4e24\u9879\uff1a**\u672c\u5730\u8bb0\u5f55**\uff08\u97f3\u7bb1\u81ea\u5df1\u7684\u64ad\u653e\u8bb0\u5f55\uff0c\u91cd\u542f\u540e\u4ecd\u4fdd\u7559\uff09\u548c DLNA\u72b6\u6001\uff08\u5916\u90e8\u63a7\u5236\u901a\u9053\u770b\u5230\u7684\u72b6\u6001\uff09\uff0c\u5e76\u4e14**\u5e26\u8fdb\u5ea6**\uff08\u5df2\u64ad\u5230\u51e0\u5206\u51e0\u79d2 / \u8fd9\u4e00\u96c6\u5171\u591a\u957f / \u8fd8\u5269\u591a\u4e45\uff09\u3002\u2605 \u53ea\u8981\u300c\u672c\u5730\u8bb0\u5f55=\u5728\u64ad\u300d\u5c31\u8bf4\u660e**\u786e\u5b9e\u5728\u653e**\uff0c\u5373\u4f7f DLNA \u72b6\u6001\u662f NO_MEDIA_PRESENT / STOPPED\uff0c\u4e5f**\u7edd\u5bf9\u4e0d\u8981**\u8bf4\u300c\u6ca1\u5728\u64ad\u300d\u300c\u64ad\u653e\u5217\u8868\u4e3a\u7a7a\u300d\u2014\u2014DLNA \u72b6\u6001\u7ecf\u5e38\u4e0d\u540c\u6b65\uff08\u97f3\u7bb1\u81ea\u5df1\u8d77\u64ad\u65f6\u5c24\u4e3a\u5982\u6b64\uff09\u3002\u4e24\u9879\u90fd\u8bf4\u6ca1\u5728\u64ad\uff0c\u624d\u662f\u771f\u7684\u6ca1\u5728\u64ad\u3002\u2605 \u53ea\u60f3\u77e5\u9053\u300c\u8fd9\u96c6\u591a\u957f / \u8fd8\u5269\u591a\u4e45 / \u653e\u4e86\u51e0\u5206\u949f\u300d\u7528 seek_play\uff08\u4e0d\u4f20\u53c2\u6570\uff09\u66f4\u5feb\uff0c\u5b83\u4e5f\u7b54\u8fdb\u5ea6\u3002"

    invoke-static {v0, v4, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "seek_play"

    const-string v4, "\u67e5\u8be2 / \u8c03\u8282**\u5f53\u524d\u64ad\u653e\u8fdb\u5ea6** \u2014\u2014 \u524d\u8fdb\u3001\u540e\u9000\u3001\u76f4\u63a5\u8df3\u5230\u7b2c\u51e0\u79d2\u3002\u7528\u6237\u8bf4\u300c\u5feb\u8fdb 30 \u79d2\u300d\u300c\u540e\u9000 5 \u5206\u949f\u300d\u300c\u8df3\u5230\u7b2c 12 \u5206\u949f\u300d\u300c\u4ece 3 \u5206 20 \u79d2\u5f00\u59cb\u300d\u300c\u5012\u56de\u53bb\u4e00\u70b9\u300d\u65f6\u7528\uff1b\u95ee\u300c\u8fd9\u96c6\u591a\u957f\u300d\u300c\u8fd8\u5269\u591a\u4e45\u300d\u300c\u653e\u4e86\u591a\u4e45\u300d\u4e5f\u7528\u5b83\uff08\u4e0d\u4f20\u53c2\u6570\uff09\u3002\u2605 \u4e09\u79cd\u7528\u6cd5\uff1a\u2460 **sec** = \u7edd\u5bf9\u79d2\u6570\uff08\u300c\u8df3\u5230\u7b2c 12 \u5206\u949f\u300d\u21d2 sec=720\uff0c\u300c\u8df3\u5230 3 \u5206 20 \u79d2\u300d\u21d2 sec=200\uff09\uff1b\u2461 **delta** = \u76f8\u5bf9\u79d2\u6570\uff08\u300c\u5feb\u8fdb 30 \u79d2\u300d\u21d2 delta=30\uff0c\u300c\u540e\u9000 2 \u5206\u949f\u300d\u21d2 delta=-120\uff09\uff1b\u2462 **\u4e24\u4e2a\u90fd\u4e0d\u4f20 = \u53ea\u67e5\u8fdb\u5ea6**\uff0c\u56de\u300c\u5df2\u64ad\u5230 X\uff0c\u5171 Y\uff0c\u8fd8\u5269 Z\u300d\u3002\u2605 \u8fdb\u5ea6\u662f\u6309**\u5f53\u524d\u8fd9\u4e00\u96c6 / \u8fd9\u4e00\u9996**\u7b97\u7684\uff1a\u8981\u6362\u96c6\u8bf7\u7528 ab_play\uff08\u4f20 ep\uff09\uff0c\u8981\u6362\u6b4c\u7528 next / play_song\u3002\u2605 \u7f51\u7edc\u7535\u53f0\u662f\u76f4\u64ad\u6d41\uff0c\u6ca1\u6709\u7ec8\u70b9\uff0c\u62d6\u4e0d\u4e86 \u2014\u2014 \u4f1a\u8fd4\u56de\u9519\u8bef\uff0c\u8fd9\u65f6\u5982\u5b9e\u544a\u8bc9\u7528\u6237\u7535\u53f0\u4e0d\u80fd\u62d6\u8fdb\u5ea6\u3002"

    const/4 v6, 0x2

    new-array v9, v6, [Lorg/json/JSONObject;

    const-string v6, "sec"

    const-string v14, "\u7edd\u5bf9\u79d2\u6570\uff1a\u8df3\u5230\u7b2c N \u79d2\uff08\u300c\u8df3\u5230\u7b2c 12 \u5206\u949f\u300d= 720\uff0c\u300c\u8df3\u5230 3 \u5206 20 \u79d2\u300d= 200\uff09"

    invoke-static {v6, v10, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    aput-object v6, v9, v19

    const-string v6, "delta"

    const-string v14, "\u76f8\u5bf9\u79d2\u6570\uff1a\u6b63\u6570\u5feb\u8fdb\u3001\u8d1f\u6570\u540e\u9000\uff08\u300c\u5feb\u8fdb 30 \u79d2\u300d= 30\uff0c\u300c\u540e\u9000 5 \u5206\u949f\u300d= -300\uff09"

    invoke-static {v6, v10, v14}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    aput-object v6, v9, v20

    invoke-static {v9}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v0, v4, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "fav_add"

    const-string v4, "\u628a\u6b4c**\u52a0\u5165\u6536\u85cf**\u3002\u7528\u6237\u8bf4\u300c\u6536\u85cf\u8fd9\u9996\u6b4c\u300d\u300c\u6211\u559c\u6b22\u8fd9\u9996\u6b4c\u300d\u300c\u8fd9\u9996\u6b4c\u4e0d\u9519\u300d\u300c\u52a0\u5165\u6536\u85cf\u300d\u300c\u52a0\u8fdb\u6211\u559c\u6b22\u300d\u300c\u8fd9\u9996\u6b4c\u597d\u542c\uff0c\u5b58\u4e0b\u6765\u300d\u300c\u6536\u85cf\u4e00\u4e0b\u300d\u2014\u2014\u53ea\u8981\u662f**\u5bf9\u5f53\u524d\u5728\u653e\u7684\u8fd9\u9996\u6b4c\u8868\u793a\u559c\u6b22**\uff0c\u5c31\u7528\u8fd9\u4e2a\u3002\u2605 **\u4e0d\u4f20\u53c2\u6570 = \u6536\u85cf\u5f53\u524d\u6b63\u5728\u64ad\u653e\u7684\u90a3\u4e00\u9996**\uff08\u7edd\u5927\u591a\u6570\u60c5\u51b5\u5c31\u662f\u5b83\uff09\uff1b\u53ea\u6709\u7528\u6237\u660e\u786e\u70b9\u540d\u4e86**\u53e6\u4e00\u9996**\u6b4c\uff08\u300c\u628a\u300a\u6674\u5929\u300b\u52a0\u8fdb\u6536\u85cf\u300d\uff09\u624d\u4f20 title\u3002\u26a0\ufe0f \u8fd9\u6536\u7684\u662f**\u6b4c**\uff1a\u7528\u6237\u8bf4\u7684\u662f\u300c\u6536\u85cf\u8fd9\u672c\u4e66\u300d\u300c\u6536\u85cf\u8fd9\u4e2a\u8282\u76ee\u300d\u8fd9\u7c7b\uff08\u5728\u64ad\u6709\u58f0\u4e66/\u8282\u76ee\uff09\u5c31\u6539\u7528 prog_addcur\u3002"

    const/4 v6, 0x2

    new-array v9, v6, [Lorg/json/JSONObject;

    const-string v6, "\u53ef\u9009\uff1a\u8981\u6536\u85cf\u7684\u6b4c\u540d\uff1b**\u4e0d\u586b = \u6536\u85cf\u5f53\u524d\u6b63\u5728\u64ad\u653e\u7684\u90a3\u9996**"

    invoke-static {v8, v11, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    aput-object v6, v9, v19

    const-string v6, "\u53ef\u9009\uff1a\u6b4c\u624b\u540d\uff0c\u5339\u914d\u66f4\u51c6"

    invoke-static {v7, v11, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    aput-object v6, v9, v20

    invoke-static {v9}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v0, v4, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "fav_del"

    const-string v4, "**\u53d6\u6d88\u6536\u85cf**\u3002\u7528\u6237\u8bf4\u300c\u53d6\u6d88\u6536\u85cf\u300d\u300c\u4e0d\u559c\u6b22\u8fd9\u9996\u6b4c\u300d\u300c\u628a\u8fd9\u9996\u6b4c\u4ece\u6536\u85cf\u91cc\u5220\u6389\u300d\u300c\u8fd9\u9996\u6b4c\u4e0d\u597d\u542c\u300d\u300c\u79fb\u51fa\u6536\u85cf\u300d\u300c\u522b\u6536\u8fd9\u9996\u300d\u65f6\u7528\u8fd9\u4e2a\u3002\u2605 **\u4e0d\u4f20\u53c2\u6570 = \u53d6\u6d88\u5f53\u524d\u6b63\u5728\u64ad\u653e\u7684\u90a3\u9996**\u7684\u6536\u85cf\uff1b\u7528\u6237\u70b9\u540d\u4e86\u522b\u7684\u6b4c\u624d\u4f20 title\u3002\u26a0\ufe0f \u8fd9\u53d6\u6d88\u7684\u662f**\u6b4c**\u6536\u85cf\uff1a\u7528\u6237\u8bf4\u7684\u662f\u300c\u53d6\u6d88\u6536\u85cf\u8fd9\u672c\u4e66/\u8fd9\u4e2a\u8282\u76ee\u300d\u5c31\u6539\u7528 prog_addcur\uff08\u518d\u8c03\u4e00\u6b21\u5373\u53d6\u6d88\uff09\u3002"

    const/4 v6, 0x2

    new-array v9, v6, [Lorg/json/JSONObject;

    const-string v6, "\u53ef\u9009\uff1a\u8981\u53d6\u6d88\u6536\u85cf\u7684\u6b4c\u540d\uff1b**\u4e0d\u586b = \u53d6\u6d88\u5f53\u524d\u6b63\u5728\u64ad\u653e\u7684\u90a3\u9996**"

    invoke-static {v8, v11, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    aput-object v6, v9, v19

    const-string v6, "\u53ef\u9009\uff1a\u6b4c\u624b\u540d"

    invoke-static {v7, v11, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    aput-object v6, v9, v20

    invoke-static {v9}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v0, v4, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "play_fav"

    const-string v4, "\u64ad\u653e**\u6536\u85cf\u5217\u8868**\uff08\u7528\u6237\u6536\u85cf\u8fc7\u7684\u90a3\u4e9b\u6b4c\uff09\u3002\u7528\u6237\u8bf4\u300c\u64ad\u653e\u6211\u559c\u6b22\u7684\u6b4c\u300d\u300c\u64ad\u653e\u6536\u85cf\u5217\u8868\u300d\u300c\u653e\u6211\u6536\u85cf\u7684\u6b4c\u300d\u300c\u542c\u6211\u559c\u6b22\u7684\u97f3\u4e50\u300d\u300c\u64ad\u653e\u6536\u85cf\u300d\u65f6\u7528\u8fd9\u4e2a \u2014\u2014 \u5b83\u628a\u6536\u85cf\u91cc\u7684\u6b4c\u6574\u6279\u6392\u8fdb\u64ad\u653e\u5217\u8868\u5e76\u5f00\u59cb\u64ad\u7b2c\u4e00\u9996\u3002\u2605 \u6536\u85cf\u4e3a\u7a7a\u65f6\u4f1a\u660e\u786e\u62a5\u9519\uff0c\u90a3\u65f6\u8bf7**\u5982\u5b9e\u544a\u8bc9\u7528\u6237\u6536\u85cf\u5217\u8868\u8fd8\u662f\u7a7a\u7684**\uff0c\u4e0d\u8981\u81ea\u4f5c\u4e3b\u5f20\u6539\u53bb\u968f\u673a\u64ad\u653e\u7cca\u5f04\u3002"

    invoke-static {v0, v4, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "ab_search"

    const-string v4, "\u641c**\u6709\u58f0\u4e66/\u8bc4\u4e66/\u76f8\u58f0**\uff08\u6309\u300c\u672c\u300d\u6c47\u603b\uff09\u3002\u7528\u6237\u95ee\u300c\u6709\u6ca1\u6709\u9053\u8be1\u5f02\u4ed9\u7684\u6709\u58f0\u4e66\u300d\u300c\u627e\u672c\u8bc4\u4e66\u300d\u300c\u6709\u4ec0\u4e48\u76f8\u58f0\u300d\u300c\u542c\u542c\u4e66\u300d\u4f46\u8fd8\u6ca1\u786e\u5b9a\u8981\u64ad\u54ea\u4e00\u96c6\u65f6\u7528\u3002\u8fd4\u56de\u5e26\u4e66\u540d/\u64ad\u97f3\u8005/\u96c6\u6570\u7684\u5217\u8868\uff1b\u8981\u64ad\u8bf7\u63a5\u7740\u8c03 ab_play\uff08\u628a\u4e66\u540d\u4f20\u7ed9 book\uff09\u3002\u26a0\ufe0f \u8fd9\u641c\u7684\u662f**\u8282\u76ee**\u4e0d\u662f\u6b4c \u2014\u2014 \u641c\u6b4c\u7528 search \u6216 play_song\u3002"

    const/4 v6, 0x2

    new-array v7, v6, [Lorg/json/JSONObject;

    const-string v6, "\u4e66\u540d\u6216\u5173\u952e\u8bcd\uff0c\u5982\u300c\u9053\u8be1\u5f02\u4ed9\u300d\u300c\u5355\u7530\u82b3\u300d\u300c\u5fb7\u4e91\u793e\u300d"

    invoke-static {v5, v11, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    aput-object v5, v7, v19

    const-string v5, "\u53ef\u9009\uff1a\u6f14\u64ad\u8005/\u7248\u672c\u3002\u7528\u6237\u70b9\u540d\u4e86\u6f14\u64ad\u8005\uff08\u5982\u300c\u5149\u5408\u79ef\u6728\u7248\u51e1\u4eba\u4fee\u4ed9\u4f20\u300d\u300c\u5173\u5f66\u4e4b\u7248\u300d\uff09\u5c31\u586b\u6f14\u64ad\u8005\u540d\uff08\u300c\u5149\u5408\u79ef\u6728\u300d\u300c\u5173\u5f66\u4e4b\u300d\uff09\u3002\u540c\u540d\u4e66\u6709\u591a\u7248\u672c\u65f6\u7528\u5b83\u6311\u5bf9\u4eba\u3002"

    invoke-static {v3, v11, v5}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    aput-object v5, v7, v20

    invoke-static {v7}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v0, v4, v5}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "ab_play"

    const-string v4, "\u64ad\u653e**\u6709\u58f0\u4e66/\u8bc4\u4e66/\u76f8\u58f0**\u3002\u7528\u6237\u8bf4\u300c\u64ad\u653e\u9053\u8be1\u5f02\u4ed9\u7b2c4\u96c6\u300d\u300c\u542c\u767d\u7709\u5927\u4fa0\u7b2c10\u56de\u300d\u300c\u653e\u5fb7\u4e91\u793e\u7684\u76f8\u58f0\u300d\u300c\u64ad\u51e1\u4eba\u4fee\u4ed9\u4f20\u300d\u65f6\u7528\u8fd9\u4e2a\u3002book=\u4e66\u540d\uff08\u7528\u6237\u8bf4\u7684\u6216 ab_search \u67e5\u5230\u7684\uff09\uff0cep=\u96c6\u6570\uff08\u7528\u6237\u8bf4\u7b2c\u51e0\u96c6/\u7b2c\u51e0\u56de\u5c31\u4f20\u51e0\uff1b**\u6ca1\u8bf4\u96c6\u6570\u5c31\u4e0d\u4f20** \u2014\u2014 \u4e0d\u4f20\u65f6\u4f1a\u63a5\u7740\u4e0a\u6b21\u542c\u5230\u7684\u90a3\u4e00\u96c6\uff0c\u4ece\u6ca1\u542c\u8fc7\u7684\u4e66\u624d\u4ece\u7b2c1\u96c6\u8d77\uff09\u3002\u2605 \u64ad\u653e\u662f**\u6574\u90e8\u5165\u5217**\uff1a\u4ece\u90a3\u4e00\u96c6\u8d77\u6574\u672c\u4e66\u7684\u540e\u7eed\u96c6\u6570\u4f1a\u81ea\u52a8\u6392\u8fdb\u64ad\u653e\u5217\u8868\u8fde\u64ad\uff0c\u4e0d\u7528\u4e00\u96c6\u96c6\u53eb\u3002\u2605 \u6709\u58f0\u4e66**\u4e0d\u662f\u6b4c**\uff1a\u4e0d\u8981\u7528 play_song \u64ad\u6709\u58f0\u4e66 \u2014\u2014 \u90a3\u4f1a\u6309\u6b4c\u540d\u53bb\u66f2\u5e93/\u5728\u7ebf\u641c\uff0c\u591a\u534a\u641c\u9519\u7248\u672c\u6216\u641c\u5230\u5355\u96c6\u4e4b\u5916\u7684\u4e1c\u897f\u3002\u8fd4\u56de\u4f1a\u5199\u5b9e\u9645\u8d77\u64ad\u7684\u4e66\u540d\u548c\u96c6\u6570\uff0c\u7167\u5b9e\u8f6c\u544a\u7528\u6237\uff1b\u60f3\u8df3\u96c6\u5c31\u8bf4\u300c\u64ad\u653e\u7b2cN\u96c6\u300d\uff08\u518d\u8c03\u672c\u5de5\u5177\uff09\uff0c\u60f3\u63a5\u4e0a\u6b21\u5c31\u8bf4\u300c\u7ee7\u7eed\u542c\u300d\uff08ab_resume\uff09\u3002"

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/json/JSONObject;

    const-string v6, "\u4e66\u540d\uff0c\u5982\u300c\u9053\u8be1\u5f02\u4ed9\u300d"

    invoke-static {v2, v11, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    aput-object v6, v5, v19

    const-string v6, "ep"

    const-string v7, "\u7b2c\u51e0\u96c6/\u7b2c\u51e0\u56de\uff1b\u4e0d\u586b = \u4ece\u7b2c\u4e00\u96c6\u5f00\u59cb"

    invoke-static {v6, v10, v7}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    aput-object v6, v5, v20

    const-string v6, "\u53ef\u9009\uff1a\u6f14\u64ad\u8005/\u7248\u672c\u3002\u7528\u6237\u70b9\u540d\u4e86\u6f14\u64ad\u8005\uff08\u5982\u300c\u5149\u5408\u79ef\u6728\u7248\u51e1\u4eba\u4fee\u4ed9\u4f20\u300d\u300c\u5173\u5f66\u4e4b\u7248\u300d\uff09\u5c31\u586b\u6f14\u64ad\u8005\u540d\uff08\u300c\u5149\u5408\u79ef\u6728\u300d\u300c\u5173\u5f66\u4e4b\u300d\uff09\u3002\u540c\u540d\u4e66\u6709\u591a\u7248\u672c\u65f6\u7528\u5b83\u6311\u5bf9\u4eba\uff0c\u5426\u5219\u53ef\u80fd\u64ad\u6210\u53e6\u4e00\u4e2a\u7248\u672c\u3002"

    invoke-static {v3, v11, v6}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const/4 v6, 0x2

    aput-object v3, v5, v6

    invoke-static {v5}, Lcn/workbuddy/r1client/XiaoZhiWs;->props([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v0, v4, v3}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "ab_next"

    const-string v3, "\u64ad\u653e**\u5f53\u524d\u6709\u58f0\u4e66\u7684\u4e0b\u4e00\u96c6**\u3002\u7528\u6237\u542c\u5b8c\u4e00\u96c6\u8bf4\u300c\u4e0b\u4e00\u96c6\u300d\u300c\u63a5\u7740\u4e0b\u4e00\u56de\u300d\u300c\u4e0b\u4e00\u8bdd\u300d\u65f6\u7528\u3002\u6574\u90e8\u4e66\u5df2\u5728\u64ad\u653e\u5217\u8868\u91cc\u65f6\u5176\u5b9e\u4f1a\u81ea\u52a8\u8fde\u64ad\uff0c\u8fd9\u4e2a\u5de5\u5177\u7528\u4e8e\u81ea\u52a8\u8fde\u64ad\u88ab\u624b\u52a8\u6253\u65ad/\u7528\u6237\u4e0d\u60f3\u7b49\u7684\u60c5\u51b5\uff08\u4f1a\u4ece\u4e0b\u4e00\u96c6\u8d77\u91cd\u65b0\u5165\u5217\uff09\u3002\u4ece\u6ca1\u64ad\u8fc7\u6709\u58f0\u4e66\u65f6\u4f1a\u8fd4\u56de\u9519\u8bef\uff0c\u90a3\u65f6\u8bf7\u5f15\u5bfc\u7528\u6237\u5148\u7528 ab_play \u6307\u5b9a\u4e66\u540d\u3002"

    invoke-static {v0, v3, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "ab_prev"

    const-string v3, "\u64ad\u653e**\u5f53\u524d\u6709\u58f0\u4e66\u7684\u4e0a\u4e00\u96c6**\u3002\u7528\u6237\u8bf4\u300c\u4e0a\u4e00\u96c6\u300d\u300c\u4e0a\u4e00\u56de\u300d\u65f6\u7528\u3002\u6b63\u5728\u64ad\u672c\u6279\u7b2c\u4e00\u96c6\u65f6\uff0c\u4e0a\u4e00\u96c6\u4f1a\u628a\u4e4b\u524d\u7684\u6574\u6279\uff08\u6700\u591a50\u96c6\uff09\u8f7d\u56de\u64ad\u653e\u5217\u8868\u5e76\u76f4\u63a5\u8df3\u5230\u6700\u5e95\u90e8\u90a3\u96c6\u8d77\u64ad\u3002\u4ece\u6ca1\u64ad\u8fc7\u6709\u58f0\u4e66\u65f6\u4f1a\u8fd4\u56de\u9519\u8bef\u3002"

    invoke-static {v0, v3, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "ab_resume"

    const-string v3, "**\u7ee7\u7eed\u542c**\u4e0a\u6b21\u7684\u6709\u58f0\u4e66\uff08\u4ece\u4e0a\u6b21\u505c\u7684\u90a3\u4e00\u96c6\u3001**\u90a3\u4e00\u79d2**\u63a5\u7740\u653e\uff09\u3002\u7528\u6237\u8bf4\u300c\u7ee7\u7eed\u542c\u4e66\u300d\u300c\u63a5\u7740\u4e0a\u6b21\u7684\u6709\u58f0\u4e66\u542c\u300d\u300c\u7ee7\u7eed\u9053\u8be1\u5f02\u4ed9\u300d\u300c\u7ee7\u7eed\u64ad\u653e\u51e1\u4eba\u4fee\u4ed9\u4f20\u300d\u65f6\u7528\uff1b\u4f20 book \u53ef\u6307\u5b9a\u4e66\u540d\uff0c\u4e0d\u4f20 = \u6700\u8fd1\u5728\u542c\u7684\u90a3\u672c\u3002\u2605 \u7528\u6237\u8bf4\u300c\u7ee7\u7eed / \u63a5\u7740\u300d\u5e76\u4e14\u70b9\u540d\u4e86**\u67d0\u672c\u5df2\u7ecf\u542c\u8fc7\u7684\u4e66** \u21d2 \u4f18\u5148\u7528\u8fd9\u4e2a\uff0c\u4e0d\u8981\u7528 ab_play\uff08ab_play \u4e0d\u4f20\u96c6\u6570\u662f\u4ece\u7b2c 1 \u96c6\u8d77\uff09\u3002"

    const-string v4, "\u53ef\u9009\uff1a\u4e66\u540d\uff1b\u4e0d\u586b = \u6700\u8fd1\u5728\u542c\u7684\u90a3\u672c"

    invoke-static {v2, v11, v4}, Lcn/workbuddy/r1client/XiaoZhiWs;->prop(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v0, v3, v2}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "prog_addcur"

    const-string v2, "**\u6536\u85cf\u8fd9\u672c\u6b63\u5728\u64ad\u7684\u6709\u58f0\u4e66/\u8282\u76ee**\u5230\u300c\u6211\u7684\u8282\u76ee\u300d\u3002\u7528\u6237\u8bf4\u300c\u6536\u85cf\u8fd9\u672c\u4e66\u300d\u300c\u6536\u85cf\u8fd9\u4e2a\u8282\u76ee\u300d\u300c\u628a\u8fd9\u4e2a\u8282\u76ee\u52a0\u5230\u6211\u7684\u8282\u76ee\u300d\u300c\u6536\u85cf\u8fd9\u672c\u4e66\u300d\u65f6\u7528\u8fd9\u4e2a\uff1b**\u518d\u8c03\u4e00\u6b21 = \u53d6\u6d88\u6536\u85cf**\uff08\u7528\u6237\u8bf4\u300c\u53d6\u6d88\u6536\u85cf\u8fd9\u672c\u4e66\u300d\u300c\u628a\u8fd9\u672c\u4e66\u4ece\u6211\u7684\u8282\u76ee\u91cc\u5220\u6389\u300d\u4e5f\u8d70\u8fd9\u4e2a\uff09\u3002\u2605 \u53ea\u5bf9\u6709\u58f0\u4e66/\u8282\u76ee\u6709\u6548\uff0c\u6536**\u6b4c**\u7528 fav_add\uff1b\u64ad\u7740\u6b4c\u65f6\u8c03\u5b83\u4f1a\u62a5\u300c\u6ca1\u5728\u64ad\u6709\u58f0\u4e66\u300d\u3002**\u4e0d\u7528\u4f20\u4efb\u4f55\u53c2\u6570** \u2014\u2014 \u4e66\u540d/\u7248\u672c/\u5f53\u524d\u96c6\u6570\u81ea\u52a8\u5e26\u4e0a\uff0c\u6536\u85cf\u5b8c\u7528\u6237\u8bf4\u300c\u7ee7\u7eed\u64ad\u653e\u300d\u5c31\u4f1a\u4ece\u6700\u8fd1\u542c\u7684\u96c6\u6570\u63a5\u7740\u64ad\u3002"

    invoke-static {v0, v2, v13}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-direct {v1, v12}, Lcn/workbuddy/r1client/XiaoZhiWs;->addLightTools(Lorg/json/JSONArray;)V

    invoke-direct {v1, v12}, Lcn/workbuddy/r1client/XiaoZhiWs;->addAlarmTools(Lorg/json/JSONArray;)V

    invoke-direct {v1, v12}, Lcn/workbuddy/r1client/XiaoZhiWs;->addSessionTools(Lorg/json/JSONArray;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v2, v18

    invoke-virtual {v0, v2, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move/from16 v2, p1

    invoke-direct {v1, v2, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendMcpResult(ILorg/json/JSONObject;)V

    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v17

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " tools (r1player dlna + r1light + r1alarm + r1session)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_2d4
    .catchall {:try_start_64 .. :try_end_2d4} :catchall_2d5

    goto :goto_2e1

    :catchall_2d5
    move-exception v0

    goto :goto_2da

    :catchall_2d7
    move-exception v0

    move-object/from16 v16, v14

    :goto_2da
    const-string v2, "sendMcpToolsResult threw"

    move-object/from16 v3, v16

    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2e1
    return-void
.end method

.method private sendText(Ljava/lang/String;)Z
    .registers 4

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->ws:Lokhttp3/WebSocket;

    if-nez v0, :cond_19

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendText but ws null: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "R1CLIENT"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1

    :cond_19
    invoke-interface {v0, p1}, Lokhttp3/WebSocket;->send(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private static tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 6

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "name"

    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "description"

    invoke-virtual {v0, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string p1, "type"

    const-string p2, "object"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-nez p3, :cond_31

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    :cond_31
    const-string p1, "properties"

    invoke-virtual {p0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "inputSchema"

    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private static tool(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 4

    const-string v0, "self.r1player."

    invoke-static {v0, p0, p1, p2}, Lcn/workbuddy/r1client/XiaoZhiWs;->tool(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public close(Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->wantConnected:Z

    iget v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->connGen:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->connGen:I

    iput-boolean v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->helloDone:Z

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->idleCloseTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->ws:Lokhttp3/WebSocket;

    const/4 v2, 0x0

    iput-object v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->ws:Lokhttp3/WebSocket;

    iget-object v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->open:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    if-nez v1, :cond_30

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (socket never opened)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_31

    :cond_30
    move-object v0, p1

    :goto_31
    if-eqz v1, :cond_38

    const/16 v2, 0x3e8

    :try_start_35
    invoke-interface {v1, v2, p1}, Lokhttp3/WebSocket;->close(ILjava/lang/String;)Z
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_38

    :catchall_38
    :cond_38
    iget-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    new-instance v1, Lcn/workbuddy/r1client/XiaoZhiWs$4;

    invoke-direct {v1, p0, v0}, Lcn/workbuddy/r1client/XiaoZhiWs$4;-><init>(Lcn/workbuddy/r1client/XiaoZhiWs;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public connect()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->connectInternal(Z)V

    return-void
.end method

.method public getToken()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->token:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->wsUrl:Ljava/lang/String;

    return-object v0
.end method

.method public isOpen()Z
    .registers 2

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->open:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public markIdle()V
    .registers 5

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->idleCloseTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->idleCloseTask:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->idleCloseDelayMs:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public probe()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->connectInternal(Z)V

    return-void
.end method

.method public sendAbort(Ljava/lang/String;)V
    .registers 5

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "type"

    const-string v2, "abort"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_19

    const-string v1, "reason"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_19
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendText(Ljava/lang/String;)Z
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_21

    goto :goto_29

    :catchall_21
    move-exception p1

    const-string v0, "R1CLIENT"

    const-string v1, "sendAbort threw"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_29
    return-void
.end method

.method public sendAudio([B)Z
    .registers 6

    iget-object v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->ws:Lokhttp3/WebSocket;

    const-string v1, "uplink FAIL x"

    const/4 v2, 0x3

    if-eqz v0, :cond_70

    iget-object v3, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->open:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_10

    goto :goto_70

    :cond_10
    invoke-static {p1}, Lokio/ByteString;->of([B)Lokio/ByteString;

    move-result-object v3

    invoke-interface {v0, v3}, Lokhttp3/WebSocket;->send(Lokio/ByteString;)Z

    move-result v0

    if-eqz v0, :cond_49

    iget v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkSent:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkSent:I

    iget v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkSent:I

    if-le v1, v2, :cond_2a

    iget v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkSent:I

    rem-int/lit8 v1, v1, 0x32

    if-nez v1, :cond_6f

    :cond_2a
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "uplink #"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkSent:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "B opus)"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_6c

    :cond_49
    iget p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I

    iget p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I

    if-le p1, v2, :cond_59

    iget p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I

    rem-int/lit8 p1, p1, 0x32

    if-nez p1, :cond_6f

    :cond_59
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " (send() rejected)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_6c
    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_6f
    return v0

    :cond_70
    :goto_70
    iget p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I

    iget p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I

    if-le p1, v2, :cond_80

    iget p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I

    rem-int/lit8 p1, p1, 0x32

    if-nez p1, :cond_96

    :cond_80
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->uplinkFail:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " (socket missing/closed)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_96
    const/4 p1, 0x0

    return p1
.end method

.method public sendStartListening()V
    .registers 2

    const-string v0, "{\"type\":\"listen\",\"state\":\"start\",\"mode\":\"auto\"}"

    invoke-direct {p0, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendText(Ljava/lang/String;)Z

    return-void
.end method

.method public sendStopListening()V
    .registers 2

    const-string v0, "{\"type\":\"listen\",\"state\":\"stop\"}"

    invoke-direct {p0, v0}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendText(Ljava/lang/String;)Z

    return-void
.end method

.method public sendWakeWordDetected(Ljava/lang/String;)V
    .registers 5

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "type"

    const-string v2, "listen"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "state"

    const-string v2, "detect"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "text"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/workbuddy/r1client/XiaoZhiWs;->sendText(Ljava/lang/String;)Z
    :try_end_1f
    .catchall {:try_start_0 .. :try_end_1f} :catchall_20

    goto :goto_28

    :catchall_20
    move-exception p1

    const-string v0, "R1CLIENT"

    const-string v1, "sendWakeWordDetected threw"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_28
    return-void
.end method

.method public setClientId(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->clientId:Ljava/lang/String;

    return-void
.end method

.method public setDeviceId(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->deviceId:Ljava/lang/String;

    return-void
.end method

.method public setIdleCloseDelayMs(J)V
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_20

    iput-wide p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->idleCloseDelayMs:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "idle close delay = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "ms"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "R1CLIENT"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_20
    return-void
.end method

.method public setToken(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->token:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_15

    iput-object p1, p0, Lcn/workbuddy/r1client/XiaoZhiWs;->wsUrl:Ljava/lang/String;

    const-string v0, "ws url set from OTA: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "R1CLIENT"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_15
    return-void
.end method
