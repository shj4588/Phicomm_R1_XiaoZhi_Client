.class Lcn/workbuddy/r1client/Alarm$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field final synthetic val$now:J


# direct methods
.method constructor <init>(J)V
    .registers 3

    iput-wide p1, p0, Lcn/workbuddy/r1client/Alarm$8;->val$now:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/json/JSONObject;

    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p0, p1, p2}, Lcn/workbuddy/r1client/Alarm$8;->compare(Lorg/json/JSONObject;Lorg/json/JSONObject;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .registers 12

    const-string v0, "enabled"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v3, -0x1

    if-eq v2, v0, :cond_12

    if-eqz v2, :cond_11

    const/4 v1, -0x1

    :cond_11
    return v1

    :cond_12
    iget-wide v4, p0, Lcn/workbuddy/r1client/Alarm$8;->val$now:J

    invoke-static {p1, v4, v5}, Lcn/workbuddy/r1client/Alarm;->nextTs(Lorg/json/JSONObject;J)J

    move-result-wide v4

    iget-wide v6, p0, Lcn/workbuddy/r1client/Alarm$8;->val$now:J

    invoke-static {p2, v6, v7}, Lcn/workbuddy/r1client/Alarm;->nextTs(Lorg/json/JSONObject;J)J

    move-result-wide p1

    const/4 v0, 0x0

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-gtz v2, :cond_2a

    cmp-long v8, p1, v6

    if-gtz v8, :cond_2a

    return v0

    :cond_2a
    if-gtz v2, :cond_2d

    return v1

    :cond_2d
    cmp-long v2, p1, v6

    if-gtz v2, :cond_32

    return v3

    :cond_32
    cmp-long v2, v4, p1

    if-gez v2, :cond_38

    const/4 v1, -0x1

    goto :goto_3c

    :cond_38
    if-lez v2, :cond_3b

    goto :goto_3c

    :cond_3b
    const/4 v1, 0x0

    :goto_3c
    return v1
.end method
