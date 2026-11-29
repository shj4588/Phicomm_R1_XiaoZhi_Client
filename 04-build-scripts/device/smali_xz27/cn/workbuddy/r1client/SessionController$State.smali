.class public final enum Lcn/workbuddy/r1client/SessionController$State;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field private static final synthetic $VALUES:[Lcn/workbuddy/r1client/SessionController$State;

.field public static final enum CONNECTING:Lcn/workbuddy/r1client/SessionController$State;

.field public static final enum IDLE:Lcn/workbuddy/r1client/SessionController$State;

.field public static final enum LISTENING:Lcn/workbuddy/r1client/SessionController$State;

.field public static final enum TTS_PLAYING:Lcn/workbuddy/r1client/SessionController$State;


# direct methods
.method private static synthetic $values()[Lcn/workbuddy/r1client/SessionController$State;
    .registers 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcn/workbuddy/r1client/SessionController$State;

    const/4 v1, 0x0

    sget-object v2, Lcn/workbuddy/r1client/SessionController$State;->IDLE:Lcn/workbuddy/r1client/SessionController$State;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcn/workbuddy/r1client/SessionController$State;->CONNECTING:Lcn/workbuddy/r1client/SessionController$State;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcn/workbuddy/r1client/SessionController$State;->TTS_PLAYING:Lcn/workbuddy/r1client/SessionController$State;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcn/workbuddy/r1client/SessionController$State;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/workbuddy/r1client/SessionController$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/workbuddy/r1client/SessionController$State;->IDLE:Lcn/workbuddy/r1client/SessionController$State;

    new-instance v0, Lcn/workbuddy/r1client/SessionController$State;

    const-string v1, "CONNECTING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcn/workbuddy/r1client/SessionController$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/workbuddy/r1client/SessionController$State;->CONNECTING:Lcn/workbuddy/r1client/SessionController$State;

    new-instance v0, Lcn/workbuddy/r1client/SessionController$State;

    const-string v1, "LISTENING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcn/workbuddy/r1client/SessionController$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/workbuddy/r1client/SessionController$State;->LISTENING:Lcn/workbuddy/r1client/SessionController$State;

    new-instance v0, Lcn/workbuddy/r1client/SessionController$State;

    const-string v1, "TTS_PLAYING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcn/workbuddy/r1client/SessionController$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/workbuddy/r1client/SessionController$State;->TTS_PLAYING:Lcn/workbuddy/r1client/SessionController$State;

    invoke-static {}, Lcn/workbuddy/r1client/SessionController$State;->$values()[Lcn/workbuddy/r1client/SessionController$State;

    move-result-object v0

    sput-object v0, Lcn/workbuddy/r1client/SessionController$State;->$VALUES:[Lcn/workbuddy/r1client/SessionController$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/workbuddy/r1client/SessionController$State;
    .registers 2

    const-class v0, Lcn/workbuddy/r1client/SessionController$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/workbuddy/r1client/SessionController$State;

    return-object p0
.end method

.method public static values()[Lcn/workbuddy/r1client/SessionController$State;
    .registers 1

    sget-object v0, Lcn/workbuddy/r1client/SessionController$State;->$VALUES:[Lcn/workbuddy/r1client/SessionController$State;

    invoke-virtual {v0}, [Lcn/workbuddy/r1client/SessionController$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/workbuddy/r1client/SessionController$State;

    return-object v0
.end method
