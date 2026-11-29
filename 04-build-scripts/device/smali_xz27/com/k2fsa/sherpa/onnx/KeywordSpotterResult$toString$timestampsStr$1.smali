.class final Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult$toString$timestampsStr$1;
.super Lkotlin/jvm/internal/Lambda;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# static fields
.field public static final INSTANCE:Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult$toString$timestampsStr$1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult$toString$timestampsStr$1;

    invoke-direct {v0}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult$toString$timestampsStr$1;-><init>()V

    sput-object v0, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult$toString$timestampsStr$1;->INSTANCE:Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult$toString$timestampsStr$1;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lkotlin/jvm/internal/Lambda;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(F)Ljava/lang/CharSequence;
    .registers 5

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%.2f"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "format(this, *args)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/k2fsa/sherpa/onnx/KeywordSpotterResult$toString$timestampsStr$1;->invoke(F)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method
