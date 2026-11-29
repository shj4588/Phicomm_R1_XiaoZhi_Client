.class public final Lcn/workbuddy/r1client/CpuGovernor$TI;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final cpu:J

.field public final name:Ljava/lang/String;

.field public final nice:I

.field public final prio:I

.field public final tid:I


# direct methods
.method constructor <init>(ILjava/lang/String;IIJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcn/workbuddy/r1client/CpuGovernor$TI;->tid:I

    iput-object p2, p0, Lcn/workbuddy/r1client/CpuGovernor$TI;->name:Ljava/lang/String;

    iput p3, p0, Lcn/workbuddy/r1client/CpuGovernor$TI;->prio:I

    iput p4, p0, Lcn/workbuddy/r1client/CpuGovernor$TI;->nice:I

    iput-wide p5, p0, Lcn/workbuddy/r1client/CpuGovernor$TI;->cpu:J

    return-void
.end method
