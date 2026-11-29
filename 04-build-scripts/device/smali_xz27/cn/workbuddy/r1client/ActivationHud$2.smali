.class Lcn/workbuddy/r1client/ActivationHud$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 3

    const-string p1, "activation_code"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    # getter for: Lcn/workbuddy/r1client/ActivationHud;->ui:Landroid/os/Handler;
    invoke-static {}, Lcn/workbuddy/r1client/ActivationHud;->access$100()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcn/workbuddy/r1client/ActivationHud$2$1;

    invoke-direct {p2, p0}, Lcn/workbuddy/r1client/ActivationHud$2$1;-><init>(Lcn/workbuddy/r1client/ActivationHud$2;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_14
    return-void
.end method
