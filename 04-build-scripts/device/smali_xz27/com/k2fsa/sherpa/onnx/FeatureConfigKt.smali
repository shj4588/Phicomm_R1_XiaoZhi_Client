.class public final Lcom/k2fsa/sherpa/onnx/FeatureConfigKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final getFeatureConfig(II)Lcom/k2fsa/sherpa/onnx/FeatureConfig;
    .registers 9

    new-instance v6, Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, v6

    move v1, p0

    move v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/k2fsa/sherpa/onnx/FeatureConfig;-><init>(IIFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v6
.end method
