.class public final Lcom/k2fsa/sherpa/onnx/VadKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final getVadModelConfig(I)Lcom/k2fsa/sherpa/onnx/VadModelConfig;
    .registers 23

    move/from16 v0, p0

    if-eqz v0, :cond_2e

    const/4 v1, 0x1

    if-eq v0, v1, :cond_9

    const/4 v0, 0x0

    return-object v0

    :cond_9
    new-instance v0, Lcom/k2fsa/sherpa/onnx/VadModelConfig;

    const/4 v2, 0x0

    new-instance v12, Lcom/k2fsa/sherpa/onnx/TenVadModelConfig;

    const-string v4, "ten-vad.onnx"

    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v6, 0x3e800000    # 0.25f

    const/high16 v7, 0x3e800000    # 0.25f

    const/16 v8, 0x100

    const/4 v9, 0x0

    const/16 v10, 0x20

    const/4 v11, 0x0

    move-object v3, v12

    invoke-direct/range {v3 .. v11}, Lcom/k2fsa/sherpa/onnx/TenVadModelConfig;-><init>(Ljava/lang/String;FFFIFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v4, 0x3e80

    const/4 v5, 0x1

    const-string v6, "cpu"

    const/4 v7, 0x0

    const/16 v8, 0x21

    const/4 v9, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lcom/k2fsa/sherpa/onnx/VadModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;Lcom/k2fsa/sherpa/onnx/TenVadModelConfig;IILjava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :cond_2e
    new-instance v0, Lcom/k2fsa/sherpa/onnx/VadModelConfig;

    new-instance v14, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;

    const-string v2, "silero_vad.onnx"

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3e800000    # 0.25f

    const/high16 v5, 0x3e800000    # 0.25f

    const/16 v6, 0x200

    const/4 v7, 0x0

    const/16 v8, 0x20

    const/4 v9, 0x0

    move-object v1, v14

    invoke-direct/range {v1 .. v9}, Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;-><init>(Ljava/lang/String;FFFIFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v15, 0x0

    const/16 v16, 0x3e80

    const/16 v17, 0x1

    const-string v18, "cpu"

    const/16 v19, 0x0

    const/16 v20, 0x22

    const/16 v21, 0x0

    move-object v13, v0

    invoke-direct/range {v13 .. v21}, Lcom/k2fsa/sherpa/onnx/VadModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/SileroVadModelConfig;Lcom/k2fsa/sherpa/onnx/TenVadModelConfig;IILjava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method
