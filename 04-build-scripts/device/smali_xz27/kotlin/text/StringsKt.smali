.class public abstract Lkotlin/text/StringsKt;
.super Lkotlin/text/StringsKt___StringsKt;
.source "SourceFile"


# direct methods
.method public static contains$default(Ljava/lang/CharSequence;)Z
    .registers 3

    const-string v0, "<this>"

    .line 0
    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 0
    instance-of v0, p0, Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_13

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {p0, v1, v0, v1}, Lkotlin/text/StringsKt__StringsKt;->indexOf$StringsKt__StringsKt$default(Ljava/lang/CharSequence;IIZ)I

    move-result p0

    goto :goto_1b

    :cond_13
    check-cast p0, Ljava/lang/String;

    const-string v0, ","

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p0

    :goto_1b
    if-ltz p0, :cond_1e

    const/4 v1, 0x1

    :cond_1e
    return v1
.end method
