.class public final Lcn/workbuddy/r1client/OtaClient;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final KEY_ACTIVATION:Ljava/lang/String; = "activation_code"

.field private static final KEY_CLIENT_ID:Ljava/lang/String; = "client_id"

.field private static final KEY_DEVICE_ID:Ljava/lang/String; = "device_id"

.field private static final KEY_OTA_URL:Ljava/lang/String; = "ota_url"

.field private static final KEY_TOKEN:Ljava/lang/String; = "token"

.field private static final KEY_WS_URL:Ljava/lang/String; = "ws_url"

.field private static final OTA_URL:Ljava/lang/String; = "https://api.tenclass.net/xiaozhi/ota/"

.field public static final PREF:Ljava/lang/String; = "r1client"

.field private static final TAG:Ljava/lang/String; = "R1CLIENT"

.field private static final TRUST_ALL:Ljavax/net/ssl/X509TrustManager;


# instance fields
.field private final cb:Lcn/workbuddy/r1client/OtaClient$Callback;

.field private final ctx:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcn/workbuddy/r1client/OtaClient$3;

    invoke-direct {v0}, Lcn/workbuddy/r1client/OtaClient$3;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/OtaClient;->TRUST_ALL:Ljavax/net/ssl/X509TrustManager;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcn/workbuddy/r1client/OtaClient$Callback;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcn/workbuddy/r1client/OtaClient;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcn/workbuddy/r1client/OtaClient;->cb:Lcn/workbuddy/r1client/OtaClient$Callback;

    return-void
.end method

.method static synthetic access$000(Lcn/workbuddy/r1client/OtaClient;)Z
    .registers 1

    invoke-direct {p0}, Lcn/workbuddy/r1client/OtaClient;->doFetch()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcn/workbuddy/r1client/OtaClient;)Lcn/workbuddy/r1client/OtaClient$Callback;
    .registers 1

    iget-object p0, p0, Lcn/workbuddy/r1client/OtaClient;->cb:Lcn/workbuddy/r1client/OtaClient$Callback;

    return-object p0
.end method

.method private buildBody(Ljava/lang/String;)Ljava/lang/String;
    .registers 18

    const-string v0, "app"

    const-string v1, "version"

    const-string v2, "model"

    const-string v3, "size"

    const-string v4, "address"

    const-string v5, "subtype"

    const-string v6, "type"

    const-string v7, "label"

    :try_start_10
    invoke-virtual/range {p0 .. p0}, Lcn/workbuddy/r1client/OtaClient;->getClientId()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const/16 v10, 0x9

    invoke-virtual {v9, v2, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v10, "cores"

    const/4 v11, 0x2

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v10, "revision"

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v10, "features"

    const/16 v12, 0x12

    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    const-string v12, "name"

    const-string v13, "xiaozhi-esp32"

    invoke-virtual {v10, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v12, "2.4.2"

    invoke-virtual {v10, v1, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v12, "compile_time"

    const-string v13, "2025-09-01T12:00:00Z"

    invoke-virtual {v10, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v12, "idf_version"

    const-string v13, "v5.4.1"

    invoke-virtual {v10, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v12, "elf_sha256"

    const-string v13, "ababababababababababababababababababababababababababababababababab"

    invoke-virtual {v10, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    const-string v13, "nvs"

    invoke-virtual {v12, v7, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v13, 0x1

    invoke-virtual {v12, v6, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v12, v5, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const v14, 0x9000

    invoke-virtual {v12, v4, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/16 v14, 0x6000

    invoke-virtual {v12, v3, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    const-string v15, "otadata"

    invoke-virtual {v14, v7, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v14, v6, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/4 v15, 0x0

    invoke-virtual {v14, v5, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const v11, 0xe000

    invoke-virtual {v14, v4, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/16 v11, 0x2000

    invoke-virtual {v14, v3, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v11, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v11, v6, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v11, v5, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/high16 v15, 0x10000

    invoke-virtual {v11, v4, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/high16 v15, 0x640000

    invoke-virtual {v11, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v15, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v15, v6, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v15, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/high16 v2, 0x650000

    invoke-virtual {v15, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/high16 v2, 0x9d0000

    invoke-virtual {v15, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v2, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v2, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v2, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v2, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "bread-compact-wifi"

    invoke-virtual {v0, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const/4 v5, 0x2

    invoke-virtual {v4, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "language"

    const-string v5, "zh-CN"

    invoke-virtual {v4, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "flash_size"

    const/high16 v5, 0x800000

    invoke-virtual {v4, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "minimum_free_heap_size"

    const v5, 0x7ed5fc

    invoke-virtual {v4, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "mac_address"

    move-object/from16 v5, p1

    invoke-virtual {v4, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "uuid"

    invoke-virtual {v4, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "chip_model_name"

    const-string v5, "esp32s3"

    invoke-virtual {v4, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "chip_info"

    invoke-virtual {v4, v1, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "application"

    invoke-virtual {v4, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "partition_table"

    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "ota"

    invoke-virtual {v4, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "board"

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_130
    .catchall {:try_start_10 .. :try_end_130} :catchall_131

    return-object v0

    :catchall_131
    const-string v0, "{\"version\":2}"

    return-object v0
.end method

.method private deviceId()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcn/workbuddy/r1client/OtaClient;->ctx:Landroid/content/Context;

    const-string v1, "r1client"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "device_id"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_19

    return-object v1

    :cond_19
    invoke-static {}, Lcn/workbuddy/r1client/OtaClient;->hardwareMac()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_26

    invoke-direct {p0}, Lcn/workbuddy/r1client/OtaClient;->macFromAndroidId()Ljava/lang/String;

    move-result-object v1

    const-string v3, "android_id"

    goto :goto_28

    :cond_26
    const-string v3, "hw-nic"

    :goto_28
    if-nez v1, :cond_30

    invoke-static {}, Lcn/workbuddy/r1client/OtaClient;->macRandom()Ljava/lang/String;

    move-result-object v1

    const-string v3, "random"

    :cond_30
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "device identity: mac="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " src="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "R1CLIENT"

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 0
    invoke-static {v0, v4, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 0
    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    return-object v1
.end method

.method private doFetch()Z
    .registers 28

    move-object/from16 v1, p0

    const-string v0, "OTA "

    const-string v2, "OTA ws url: "

    const-string v3, "no token in OTA resp (code="

    const-string v4, "=== \u9700\u8981\u6fc0\u6d3b === \u8bf7\u767b\u5f55 https://xiaozhi.me \u63a7\u5236\u53f0\uff0c\u6dfb\u52a0\u8bbe\u5907\u5e76\u8f93\u5165\u6fc0\u6d3b\u7801: "

    const-string v5, "OTA fail: no token in resp (code="

    const-string v6, "OTA resp body: "

    const-string v7, "OTA resp header token: "

    const-string v8, "OTA resp code="

    iget-object v9, v1, Lcn/workbuddy/r1client/OtaClient;->ctx:Landroid/content/Context;

    const-string v10, "r1client"

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    const-string v10, "token"

    const/4 v12, 0x0

    invoke-interface {v9, v10, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "ota_url"

    invoke-interface {v9, v14, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v11, "ws_url"

    move-object/from16 v17, v3

    invoke-interface {v9, v11, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v12, v1, Lcn/workbuddy/r1client/OtaClient;->ctx:Landroid/content/Context;

    invoke-static {v12}, Lcn/workbuddy/r1client/OtaClient;->otaUrlOf(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v18, v5

    const-string v5, "test-token"

    move-object/from16 v19, v0

    if-eqz v13, :cond_47

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_47

    const/16 v20, 0x1

    goto :goto_49

    :cond_47
    const/16 v20, 0x0

    :goto_49
    if-eqz v20, :cond_50

    const-string v21, "OTA cache holds placeholder test-token -> force full POST"

    invoke-static/range {v21 .. v21}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_50
    const-string v0, ")"

    move-object/from16 v22, v4

    const-string v4, "R1CLIENT"

    if-nez v20, :cond_99

    if-eqz v13, :cond_99

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v20

    if-lez v20, :cond_99

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_99

    if-eqz v3, :cond_99

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v20

    if-lez v20, :cond_99

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "OTA: reuse cached token+ws (server="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "OTA cache hit: ws="

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v0, v1, Lcn/workbuddy/r1client/OtaClient;->cb:Lcn/workbuddy/r1client/OtaClient$Callback;

    if-eqz v0, :cond_97

    invoke-interface {v0, v13}, Lcn/workbuddy/r1client/OtaClient$Callback;->onToken(Ljava/lang/String;)V

    iget-object v0, v1, Lcn/workbuddy/r1client/OtaClient;->cb:Lcn/workbuddy/r1client/OtaClient$Callback;

    invoke-interface {v0, v3}, Lcn/workbuddy/r1client/OtaClient$Callback;->onWsUrl(Ljava/lang/String;)V

    :cond_97
    const/4 v0, 0x1

    return v0

    :cond_99
    move-object/from16 v20, v0

    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v23, v10

    const-string v10, "OTA cache miss (token="

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v13, :cond_a9

    const-string v10, "null"

    goto :goto_ab

    :cond_a9
    const-string v10, "yes"

    :goto_ab
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " urlMatch="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, " ws="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ") -> full POST"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const-string v0, "client_id"

    const/4 v3, 0x0

    invoke-interface {v9, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_ea

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v0, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_ea
    invoke-direct/range {p0 .. p0}, Lcn/workbuddy/r1client/OtaClient;->deviceId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcn/workbuddy/r1client/OtaClient;->buildBody(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v13, "OTA POST "

    invoke-virtual {v13, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v4, v15}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v24, v5

    const-string v5, "OTA req body: "

    invoke-direct {v15, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v13, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :try_start_115
    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, v12}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    check-cast v5, Ljava/net/HttpURLConnection;
    :try_end_120
    .catchall {:try_start_115 .. :try_end_120} :catchall_367

    :try_start_120
    instance-of v13, v5, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_122
    .catchall {:try_start_120 .. :try_end_122} :catchall_364

    if-eqz v13, :cond_156

    :try_start_124
    const-string v13, "TLS"

    invoke-static {v13}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v13
    :try_end_12a
    .catchall {:try_start_124 .. :try_end_12a} :catchall_156

    move-object/from16 v25, v2

    const/4 v15, 0x1

    :try_start_12d
    new-array v2, v15, [Ljavax/net/ssl/TrustManager;

    sget-object v15, Lcn/workbuddy/r1client/OtaClient;->TRUST_ALL:Ljavax/net/ssl/X509TrustManager;

    const/16 v16, 0x0

    aput-object v15, v2, v16

    new-instance v15, Ljava/security/SecureRandom;

    invoke-direct {v15}, Ljava/security/SecureRandom;-><init>()V
    :try_end_13a
    .catchall {:try_start_12d .. :try_end_13a} :catchall_158

    move-object/from16 v26, v12

    const/4 v12, 0x0

    :try_start_13d
    invoke-virtual {v13, v12, v2, v15}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    move-object v2, v5

    check-cast v2, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v13}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    move-object v2, v5

    check-cast v2, Ljavax/net/ssl/HttpsURLConnection;

    new-instance v12, Lcn/workbuddy/r1client/OtaClient$2;

    invoke-direct {v12, v1}, Lcn/workbuddy/r1client/OtaClient$2;-><init>(Lcn/workbuddy/r1client/OtaClient;)V

    invoke-virtual {v2, v12}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    :try_end_155
    .catchall {:try_start_13d .. :try_end_155} :catchall_15a

    goto :goto_15a

    :catchall_156
    :cond_156
    move-object/from16 v25, v2

    :catchall_158
    move-object/from16 v26, v12

    :catchall_15a
    :goto_15a
    :try_start_15a
    const-string v2, "POST"

    invoke-virtual {v5, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v2, 0x2710

    invoke-virtual {v5, v2}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual {v5, v2}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const/4 v2, 0x1

    invoke-virtual {v5, v2}, Ljava/net/URLConnection;->setDoOutput(Z)V

    const-string v2, "Content-Type"

    const-string v12, "application/json"

    invoke-virtual {v5, v2, v12}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Device-Id"

    invoke-virtual {v5, v2, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Client-Id"

    invoke-virtual {v5, v2, v10}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Activation-Version"

    const-string v12, "1"

    invoke-virtual {v5, v2, v12}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "User-Agent"

    const-string v12, "bread-compact-wifi/2.4.2"

    invoke-virtual {v5, v2, v12}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Accept-Language"

    const-string v12, "zh-CN"

    invoke-virtual {v5, v2, v12}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    const-string v12, "UTF-8"

    invoke-virtual {v3, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    const-string v3, "Authorization"

    invoke-virtual {v5, v3}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1d1

    const-string v3, "X-Token"

    invoke-virtual {v5, v3}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_1d1
    if-eqz v3, :cond_1da

    invoke-virtual {v7, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1da
    const/16 v7, 0xc8

    if-lt v2, v7, :cond_1e7

    const/16 v7, 0x12c

    if-ge v2, v7, :cond_1e7

    invoke-virtual {v5}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    goto :goto_1eb

    :cond_1e7
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v7

    :goto_1eb
    invoke-static {v7}, Lcn/workbuddy/r1client/OtaClient;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v12, 0x1f4

    if-le v6, v12, :cond_222

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v13, 0x0

    invoke-virtual {v7, v13, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "...(trunc)"

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_223

    :cond_222
    move-object v6, v7

    :goto_223
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    invoke-static {v7}, Lcn/workbuddy/r1client/OtaClient;->extractToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_231
    .catchall {:try_start_15a .. :try_end_231} :catchall_364

    const-string v8, ""

    if-nez v6, :cond_241

    if-eqz v3, :cond_241

    :try_start_237
    const-string v6, "Bearer "

    invoke-virtual {v3, v6, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    :cond_241
    invoke-static {v7}, Lcn/workbuddy/r1client/OtaClient;->extractWsUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_270

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    invoke-interface {v12, v11, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    move-object/from16 v12, v26

    invoke-interface {v11, v14, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences$Editor;->apply()V

    move-object/from16 v11, v25

    invoke-virtual {v11, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v4, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v11, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v11, v1, Lcn/workbuddy/r1client/OtaClient;->cb:Lcn/workbuddy/r1client/OtaClient$Callback;

    if-eqz v11, :cond_272

    invoke-interface {v11, v3}, Lcn/workbuddy/r1client/OtaClient$Callback;->onWsUrl(Ljava/lang/String;)V

    goto :goto_272

    :cond_270
    move-object/from16 v12, v26

    :cond_272
    :goto_272
    if-eqz v6, :cond_27e

    move-object/from16 v11, v24

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_27a
    .catchall {:try_start_237 .. :try_end_27a} :catchall_364

    if-eqz v11, :cond_27e

    const/4 v11, 0x1

    goto :goto_27f

    :cond_27e
    const/4 v11, 0x0

    :goto_27f
    const-string v13, "activation_code"

    if-eqz v6, :cond_2ac

    :try_start_283
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v15

    if-lez v15, :cond_2ac

    if-nez v11, :cond_2ac

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    move-object/from16 v2, v23

    invoke-interface {v0, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v14, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v13}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, v1, Lcn/workbuddy/r1client/OtaClient;->cb:Lcn/workbuddy/r1client/OtaClient$Callback;

    if-eqz v0, :cond_2a7

    invoke-interface {v0, v6}, Lcn/workbuddy/r1client/OtaClient$Callback;->onToken(Ljava/lang/String;)V
    :try_end_2a7
    .catchall {:try_start_283 .. :try_end_2a7} :catchall_364

    :cond_2a7
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 v0, 0x1

    return v0

    :cond_2ac
    :try_start_2ac
    invoke-static {v7}, Lcn/workbuddy/r1client/OtaClient;->extractActivationCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_309

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_309

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v13, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v22

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \uff08\u8bbe\u5907\u8eab\u4efd: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " / "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff09"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v19

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V
    :try_end_2fa
    .catchall {:try_start_2ac .. :try_end_2fa} :catchall_364

    :try_start_2fa
    invoke-static {}, Lcn/workbuddy/r1client/ActivationHud;->refresh()V
    :try_end_2fd
    .catchall {:try_start_2fa .. :try_end_2fd} :catchall_2fd

    :catchall_2fd
    :try_start_2fd
    iget-object v2, v1, Lcn/workbuddy/r1client/OtaClient;->cb:Lcn/workbuddy/r1client/OtaClient$Callback;

    if-eqz v2, :cond_304

    invoke-interface {v2, v0}, Lcn/workbuddy/r1client/OtaClient$Callback;->onFail(Ljava/lang/String;)V
    :try_end_304
    .catchall {:try_start_2fd .. :try_end_304} :catchall_364

    :cond_304
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 v0, 0x1

    return v0

    :cond_309
    if-eqz v3, :cond_331

    const/4 v2, 0x0

    :try_start_30c
    invoke-interface {v9, v13, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_322

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v13}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "OTA: no activation code from server -> device bound, clearing old code"

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    :cond_322
    iget-object v0, v1, Lcn/workbuddy/r1client/OtaClient;->cb:Lcn/workbuddy/r1client/OtaClient$Callback;

    if-eqz v0, :cond_32c

    if-eqz v6, :cond_329

    move-object v8, v6

    :cond_329
    invoke-interface {v0, v8}, Lcn/workbuddy/r1client/OtaClient$Callback;->onToken(Ljava/lang/String;)V
    :try_end_32c
    .catchall {:try_start_30c .. :try_end_32c} :catchall_364

    :cond_32c
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 v0, 0x1

    return v0

    :cond_331
    :try_start_331
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v18

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v3, v20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/workbuddy/r1client/SessionLog;->i(Ljava/lang/String;)V

    iget-object v0, v1, Lcn/workbuddy/r1client/OtaClient;->cb:Lcn/workbuddy/r1client/OtaClient$Callback;

    if-eqz v0, :cond_35f

    new-instance v4, Ljava/lang/StringBuilder;

    move-object/from16 v6, v17

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcn/workbuddy/r1client/OtaClient$Callback;->onFail(Ljava/lang/String;)V
    :try_end_35f
    .catchall {:try_start_331 .. :try_end_35f} :catchall_364

    :cond_35f
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 v0, 0x0

    return v0

    :catchall_364
    move-exception v0

    move-object v12, v5

    goto :goto_36a

    :catchall_367
    move-exception v0

    const/4 v2, 0x0

    move-object v12, v2

    :goto_36a
    if-eqz v12, :cond_36f

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_36f
    throw v0
.end method

.method private static extractActivationCode(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "activation"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_23

    const-string v2, "code"

    if-eqz p0, :cond_18

    :try_start_13
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_18
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_23

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_13 .. :try_end_22} :catchall_23

    return-object p0

    :catchall_23
    :cond_23
    return-object v0
.end method

.method private static extractToken(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "token"

    const/4 v1, 0x0

    if-nez p0, :cond_6

    return-object v1

    :cond_6
    :try_start_6
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_16
    const-string p0, "data"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_29

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_29

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_29
    const-string p0, "activation"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_3c

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3c
    const-string p0, "websocket"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_4f

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_4e
    .catchall {:try_start_6 .. :try_end_4e} :catchall_4f

    return-object p0

    :catchall_4f
    :cond_4f
    return-object v1
.end method

.method private static extractWsUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "websocket"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_28

    const-string v1, "url"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_28

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_28

    const-string v1, "ws"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_25
    .catchall {:try_start_4 .. :try_end_25} :catchall_28

    if-eqz v1, :cond_28

    return-object p0

    :catchall_28
    :cond_28
    return-object v0
.end method

.method private static formatMac([B)Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    const/4 v3, 0x6

    if-ge v2, v3, :cond_2a

    if-lez v2, :cond_11

    const/16 v3, 0x3a

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_11
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aget-byte v4, p0, v2

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    const-string v4, "%02x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_2a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hardwareMac()Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v1

    :cond_5
    :goto_5
    if-eqz v1, :cond_65

    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_65

    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/NetworkInterface;
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_5d

    :try_start_13
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v2}, Ljava/net/NetworkInterface;->isVirtual()Z

    move-result v3

    if-eqz v3, :cond_20

    goto :goto_5

    :cond_20
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getHardwareAddress()[B

    move-result-object v3
    :try_end_24
    .catchall {:try_start_13 .. :try_end_24} :catchall_5b

    if-eqz v3, :cond_5

    :try_start_26
    array-length v4, v3

    const/4 v5, 0x6

    if-ge v4, v5, :cond_2b

    goto :goto_5

    :cond_2b
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_2d
    array-length v6, v3

    if-ge v5, v6, :cond_38

    aget-byte v6, v3, v5

    if-eqz v6, :cond_35

    goto :goto_39

    :cond_35
    add-int/lit8 v5, v5, 0x1

    goto :goto_2d

    :cond_38
    const/4 v4, 0x1

    :goto_39
    if-eqz v4, :cond_3c

    goto :goto_5

    :cond_3c
    invoke-static {v3}, Lcn/workbuddy/r1client/OtaClient;->formatMac([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_57

    const-string v4, "wlan0"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_56

    const-string v4, "eth0"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_54
    .catchall {:try_start_26 .. :try_end_54} :catchall_5d

    if-eqz v2, :cond_57

    :cond_56
    return-object v3

    :cond_57
    if-nez v0, :cond_5

    move-object v0, v3

    goto :goto_5

    :catchall_5b
    nop

    goto :goto_5

    :catchall_5d
    move-exception v1

    const-string v2, "hardwareMac: "

    const-string v3, "R1CLIENT"

    .line 0
    invoke-static {v2, v1, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_65
    return-object v0
.end method

.method private macFromAndroidId()Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcn/workbuddy/r1client/OtaClient;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "android_id"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3a

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_16

    goto :goto_3a

    :cond_16
    const-string v2, "MD5"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1

    const/4 v2, 0x6

    new-array v3, v2, [B

    const/4 v4, 0x0

    invoke-static {v1, v4, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-byte v1, v3, v4

    and-int/lit16 v1, v1, 0xfc

    or-int/lit8 v1, v1, 0x2

    int-to-byte v1, v1

    aput-byte v1, v3, v4

    invoke-static {v3}, Lcn/workbuddy/r1client/OtaClient;->formatMac([B)Ljava/lang/String;

    move-result-object v0
    :try_end_3a
    .catchall {:try_start_1 .. :try_end_3a} :catchall_3b

    :cond_3a
    :goto_3a
    return-object v0

    :catchall_3b
    move-exception v1

    const-string v2, "macFromAndroidId: "

    const-string v3, "R1CLIENT"

    .line 0
    invoke-static {v2, v1, v3}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    return-object v0
.end method

.method private static macRandom()Ljava/lang/String;
    .registers 3

    const/4 v0, 0x6

    new-array v0, v0, [B

    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v1, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    const/4 v1, 0x0

    aget-byte v2, v0, v1

    and-int/lit16 v2, v2, 0xfc

    or-int/lit8 v2, v2, 0x2

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    invoke-static {v0}, Lcn/workbuddy/r1client/OtaClient;->formatMac([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static otaUrlOf(Landroid/content/Context;)Ljava/lang/String;
    .registers 6

    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "ota_url"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_5a

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-lez p0, :cond_5a

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x1000

    cmp-long p0, v1, v3

    if-gez p0, :cond_5a

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int p0, v1

    new-array p0, p0, [B

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_31
    .catchall {:try_start_0 .. :try_end_31} :catchall_52

    :try_start_31
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v0
    :try_end_35
    .catchall {:try_start_31 .. :try_end_35} :catchall_4d

    :try_start_35
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    if-lez v0, :cond_5a

    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3, v0, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_5a

    return-object p0

    :catchall_4d
    move-exception p0

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    throw p0
    :try_end_52
    .catchall {:try_start_35 .. :try_end_52} :catchall_52

    :catchall_52
    move-exception p0

    const-string v0, "ota_url read: "

    const-string v1, "R1CLIENT"

    .line 0
    invoke-static {v0, p0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_5a
    const-string p0, "https://api.tenclass.net/xiaozhi/ota/"

    return-object p0
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 6

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    :try_start_5
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x2000

    new-array v2, v2, [B

    :goto_e
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_19

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_e

    :cond_19
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    new-instance p0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {p0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_28

    return-object p0

    :catchall_28
    return-object v0
.end method


# virtual methods
.method public fetch()V
    .registers 4

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/workbuddy/r1client/OtaClient$1;

    invoke-direct {v1, p0}, Lcn/workbuddy/r1client/OtaClient$1;-><init>(Lcn/workbuddy/r1client/OtaClient;)V

    const-string v2, "R1Ota"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public getClientId()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcn/workbuddy/r1client/OtaClient;->ctx:Landroid/content/Context;

    const-string v1, "r1client"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "client_id"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2b

    :cond_18
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_2b
    return-object v1
.end method

.method public getDeviceId()Ljava/lang/String;
    .registers 2

    invoke-direct {p0}, Lcn/workbuddy/r1client/OtaClient;->deviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
