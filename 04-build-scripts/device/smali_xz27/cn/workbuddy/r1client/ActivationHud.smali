.class public final Lcn/workbuddy/r1client/ActivationHud;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final KEY_ACTIVATION:Ljava/lang/String; = "activation_code"

.field private static final TAG:Ljava/lang/String; = "R1CLIENT"

.field private static app:Landroid/content/Context;

.field private static attached:Z

.field private static codeView:Landroid/widget/TextView;

.field private static final hideRun:Ljava/lang/Runnable;

.field private static hintView:Landroid/widget/TextView;

.field private static listener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private static root:Landroid/view/View;

.field private static sp:Landroid/content/SharedPreferences;

.field private static statusView:Landroid/widget/TextView;

.field private static final ui:Landroid/os/Handler;

.field private static wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcn/workbuddy/r1client/ActivationHud;->ui:Landroid/os/Handler;

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/ActivationHud;->attached:Z

    new-instance v0, Lcn/workbuddy/r1client/ActivationHud$4;

    invoke-direct {v0}, Lcn/workbuddy/r1client/ActivationHud$4;-><init>()V

    sput-object v0, Lcn/workbuddy/r1client/ActivationHud;->hideRun:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    invoke-static {}, Lcn/workbuddy/r1client/ActivationHud;->apply()V

    return-void
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/ActivationHud;->ui:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200()V
    .registers 0

    invoke-static {}, Lcn/workbuddy/r1client/ActivationHud;->hide()V

    return-void
.end method

.method private static apply()V
    .registers 6

    const-string v0, "?"

    :try_start_2
    const-string v1, "dbg_code"

    invoke-static {v1}, Lcn/workbuddy/r1client/ActivationHud;->readFlag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcn/workbuddy/r1client/ActivationHud;->sp:Landroid/content/SharedPreferences;

    const-string v3, "activation_code"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcn/workbuddy/r1client/ActivationHud;->sp:Landroid/content/SharedPreferences;

    const-string v4, "device_id"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcn/workbuddy/r1client/ActivationHud;->sp:Landroid/content/SharedPreferences;

    const-string v5, "client_id"

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_2a

    goto :goto_2b

    :cond_2a
    move-object v1, v2

    :goto_2b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_86

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_4c

    goto :goto_86

    :cond_4c
    invoke-static {}, Lcn/workbuddy/r1client/ActivationHud;->ensureView()V

    sget-boolean v2, Lcn/workbuddy/r1client/ActivationHud;->attached:Z

    if-nez v2, :cond_61

    sget-object v2, Lcn/workbuddy/r1client/ActivationHud;->wm:Landroid/view/WindowManager;

    sget-object v3, Lcn/workbuddy/r1client/ActivationHud;->root:Landroid/view/View;

    invoke-static {}, Lcn/workbuddy/r1client/ActivationHud;->params()Landroid/view/WindowManager$LayoutParams;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x1

    sput-boolean v2, Lcn/workbuddy/r1client/ActivationHud;->attached:Z

    :cond_61
    sget-object v2, Lcn/workbuddy/r1client/ActivationHud;->statusView:Landroid/widget/TextView;

    const-string v3, "\u9700\u8981\u6fc0\u6d3b - \u6253\u5f00 https://xiaozhi.me \u6dfb\u52a0\u8bbe\u5907"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v2, Lcn/workbuddy/r1client/ActivationHud;->statusView:Landroid/widget/TextView;

    const v3, -0x773f30

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v2, Lcn/workbuddy/r1client/ActivationHud;->codeView:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->codeView:Landroid/widget/TextView;

    const/16 v2, -0x279a

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->hintView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_92

    :cond_86
    :goto_86
    invoke-static {v0}, Lcn/workbuddy/r1client/ActivationHud;->showBound(Ljava/lang/String;)V
    :try_end_89
    .catchall {:try_start_2 .. :try_end_89} :catchall_8a

    return-void

    :catchall_8a
    move-exception v0

    const-string v1, "activation hud apply: "

    const-string v2, "R1CLIENT"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_92
    return-void
.end method

.method private static dp(I)I
    .registers 2

    int-to-float p0, p0

    sget-object v0, Lcn/workbuddy/r1client/ActivationHud;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p0, p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method private static ensureView()V
    .registers 6

    sget-object v0, Lcn/workbuddy/r1client/ActivationHud;->root:Landroid/view/View;

    if-eqz v0, :cond_5

    return-void

    :cond_5
    sget-object v0, Lcn/workbuddy/r1client/ActivationHud;->app:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    sput-object v0, Lcn/workbuddy/r1client/ActivationHud;->wm:Landroid/view/WindowManager;

    new-instance v0, Landroid/widget/LinearLayout;

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->app:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v1, -0x11efe7e0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v1, 0x10

    invoke-static {v1}, Lcn/workbuddy/r1client/ActivationHud;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-static {v2}, Lcn/workbuddy/r1client/ActivationHud;->dp(I)I

    move-result v3

    invoke-static {v2}, Lcn/workbuddy/r1client/ActivationHud;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    new-instance v1, Landroid/widget/TextView;

    sget-object v2, Lcn/workbuddy/r1client/ActivationHud;->app:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcn/workbuddy/r1client/ActivationHud;->statusView:Landroid/widget/TextView;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->statusView:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->statusView:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/TextView;

    sget-object v3, Lcn/workbuddy/r1client/ActivationHud;->app:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcn/workbuddy/r1client/ActivationHud;->codeView:Landroid/widget/TextView;

    const/high16 v3, 0x42900000    # 72.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->codeView:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->codeView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    sget-object v3, Lcn/workbuddy/r1client/ActivationHud;->codeView:Landroid/widget/TextView;

    invoke-virtual {v0, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/TextView;

    sget-object v3, Lcn/workbuddy/r1client/ActivationHud;->app:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcn/workbuddy/r1client/ActivationHud;->hintView:Landroid/widget/TextView;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->hintView:Landroid/widget/TextView;

    const v3, -0x887767

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->hintView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->hintView:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sput-object v0, Lcn/workbuddy/r1client/ActivationHud;->root:Landroid/view/View;

    return-void
.end method

.method private static hide()V
    .registers 3

    :try_start_0
    sget-boolean v0, Lcn/workbuddy/r1client/ActivationHud;->attached:Z

    if-eqz v0, :cond_1b

    sget-object v0, Lcn/workbuddy/r1client/ActivationHud;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_1b

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->root:Landroid/view/View;

    if-eqz v1, :cond_1b

    invoke-interface {v0, v1}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    sput-boolean v0, Lcn/workbuddy/r1client/ActivationHud;->attached:Z
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    goto :goto_1b

    :catchall_13
    move-exception v0

    const-string v1, "activation hud hide: "

    const-string v2, "R1CLIENT"

    .line 0
    invoke-static {v1, v0, v2}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcn/workbuddy/r1client/ActivationHud;->app:Landroid/content/Context;

    const-string v0, "r1client"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sput-object p0, Lcn/workbuddy/r1client/ActivationHud;->sp:Landroid/content/SharedPreferences;

    sget-object p0, Lcn/workbuddy/r1client/ActivationHud;->ui:Landroid/os/Handler;

    new-instance v0, Lcn/workbuddy/r1client/ActivationHud$1;

    invoke-direct {v0}, Lcn/workbuddy/r1client/ActivationHud$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    new-instance p0, Lcn/workbuddy/r1client/ActivationHud$2;

    invoke-direct {p0}, Lcn/workbuddy/r1client/ActivationHud$2;-><init>()V

    sput-object p0, Lcn/workbuddy/r1client/ActivationHud;->listener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    sget-object v0, Lcn/workbuddy/r1client/ActivationHud;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method private static params()Landroid/view/WindowManager$LayoutParams;
    .registers 7

    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x7d5

    const/16 v4, 0x38

    const/4 v5, -0x3

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v0, 0x33

    iput v0, v6, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v0, 0x0

    iput v0, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v0, v6, Landroid/view/WindowManager$LayoutParams;->y:I

    return-object v6
.end method

.method private static readFlag(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcn/workbuddy/r1client/ActivationHud;->app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_13

    return-object v0

    :cond_13
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int p0, v2

    new-array p0, p0, [B

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v2, p0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x0

    if-lez v1, :cond_2c

    goto :goto_2d

    :cond_2c
    const/4 v1, 0x0

    :goto_2d
    const-string v4, "UTF-8"

    invoke-direct {v2, p0, v3, v1, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_36
    .catchall {:try_start_1 .. :try_end_36} :catchall_37

    return-object p0

    :catchall_37
    return-object v0
.end method

.method public static refresh()V
    .registers 2

    sget-object v0, Lcn/workbuddy/r1client/ActivationHud;->ui:Landroid/os/Handler;

    new-instance v1, Lcn/workbuddy/r1client/ActivationHud$3;

    invoke-direct {v1}, Lcn/workbuddy/r1client/ActivationHud$3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static showBound(Ljava/lang/String;)V
    .registers 5

    const-string v0, "\u558a\u201c\u5c0f\u667a\u5c0f\u667a\u201d\u5f00\u59cb\u5bf9\u8bdd  "

    :try_start_2
    sget-boolean v1, Lcn/workbuddy/r1client/ActivationHud;->attached:Z

    if-nez v1, :cond_7

    return-void

    :cond_7
    invoke-static {}, Lcn/workbuddy/r1client/ActivationHud;->ensureView()V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->statusView:Landroid/widget/TextView;

    const-string v2, "\u5df2\u6fc0\u6d3b - \u5c0f\u667a\u8fd0\u884c\u4e2d"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->statusView:Landroid/widget/TextView;

    const v2, -0x992278

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->codeView:Landroid/widget/TextView;

    const-string v3, "OK"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->codeView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Lcn/workbuddy/r1client/ActivationHud;->hintView:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object p0, Lcn/workbuddy/r1client/ActivationHud;->ui:Landroid/os/Handler;

    sget-object v0, Lcn/workbuddy/r1client/ActivationHud;->hideRun:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x1f40

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_42
    .catchall {:try_start_2 .. :try_end_42} :catchall_43

    goto :goto_4b

    :catchall_43
    move-exception p0

    const-string v0, "activation hud bound: "

    const-string v1, "R1CLIENT"

    .line 0
    invoke-static {v0, p0, v1}, Lcn/workbuddy/r1client/Alarm$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_4b
    return-void
.end method
