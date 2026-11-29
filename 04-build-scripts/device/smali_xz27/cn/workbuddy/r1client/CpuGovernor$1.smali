.class Lcn/workbuddy/r1client/CpuGovernor$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcn/workbuddy/r1client/CpuGovernor$TI;Lcn/workbuddy/r1client/CpuGovernor$TI;)I
    .registers 6

    iget-wide v0, p1, Lcn/workbuddy/r1client/CpuGovernor$TI;->cpu:J

    iget-wide p1, p2, Lcn/workbuddy/r1client/CpuGovernor$TI;->cpu:J

    cmp-long v2, v0, p1

    if-gez v2, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    cmp-long v2, v0, p1

    if-lez v2, :cond_10

    const/4 p1, -0x1

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lcn/workbuddy/r1client/CpuGovernor$TI;

    check-cast p2, Lcn/workbuddy/r1client/CpuGovernor$TI;

    invoke-virtual {p0, p1, p2}, Lcn/workbuddy/r1client/CpuGovernor$1;->compare(Lcn/workbuddy/r1client/CpuGovernor$TI;Lcn/workbuddy/r1client/CpuGovernor$TI;)I

    move-result p1

    return p1
.end method
