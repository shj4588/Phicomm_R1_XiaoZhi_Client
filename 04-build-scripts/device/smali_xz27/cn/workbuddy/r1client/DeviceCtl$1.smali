.class Lcn/workbuddy/r1client/DeviceCtl$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic val$is:Ljava/io/InputStream;

.field final synthetic val$sink:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Ljava/io/InputStream;Ljava/lang/StringBuilder;)V
    .registers 3

    iput-object p1, p0, Lcn/workbuddy/r1client/DeviceCtl$1;->val$is:Ljava/io/InputStream;

    iput-object p2, p0, Lcn/workbuddy/r1client/DeviceCtl$1;->val$sink:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const/16 v0, 0x1000

    :try_start_2
    new-array v0, v0, [B

    :cond_4
    :goto_4
    iget-object v1, p0, Lcn/workbuddy/r1client/DeviceCtl$1;->val$is:Ljava/io/InputStream;

    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_24

    iget-object v2, p0, Lcn/workbuddy/r1client/DeviceCtl$1;->val$sink:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/16 v3, 0xfa0

    if-ge v2, v3, :cond_4

    iget-object v2, p0, Lcn/workbuddy/r1client/DeviceCtl$1;->val$sink:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/String;

    const-string v4, "UTF-8"

    const/4 v5, 0x0

    invoke-direct {v3, v0, v5, v1, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_23
    .catchall {:try_start_2 .. :try_end_23} :catchall_24

    goto :goto_4

    :catchall_24
    :cond_24
    :try_start_24
    iget-object v0, p0, Lcn/workbuddy/r1client/DeviceCtl$1;->val$is:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_29
    .catchall {:try_start_24 .. :try_end_29} :catchall_29

    :catchall_29
    return-void
.end method
