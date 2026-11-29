.class abstract Lkotlin/text/StringsKt__StringsKt;
.super Lkotlin/text/StringsKt__StringNumberConversionsKt;
.source "SourceFile"


# direct methods
.method static indexOf$StringsKt__StringsKt$default(Ljava/lang/CharSequence;IIZ)I
    .registers 14

    .line 0
    new-instance v0, Lkotlin/ranges/IntRange;

    const/4 v1, 0x0

    if-gez p1, :cond_6

    const/4 p1, 0x0

    :cond_6
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-le p2, v2, :cond_d

    move p2, v2

    :cond_d
    invoke-direct {v0, p1, p2}, Lkotlin/ranges/IntRange;-><init>(II)V

    instance-of p1, p0, Ljava/lang/String;

    const-string p2, ","

    const-string v8, "other"

    if-eqz p1, :cond_4d

    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result p1

    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v9

    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v0

    if-lez v0, :cond_28

    if-le p1, v9, :cond_2c

    :cond_28
    if-gez v0, :cond_b3

    if-gt v9, p1, :cond_b3

    :cond_2c
    :goto_2c
    move-object v5, p0

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v7

    .line 0
    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p3, :cond_3d

    invoke-virtual {p2, v1, v5, p1, v7}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v2

    goto :goto_45

    :cond_3d
    const/4 v4, 0x0

    move-object v2, p2

    move v3, p3

    move v6, p1

    invoke-virtual/range {v2 .. v7}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v2

    :goto_45
    if-eqz v2, :cond_49

    goto/16 :goto_b4

    :cond_49
    if-eq p1, v9, :cond_b3

    add-int/2addr p1, v0

    goto :goto_2c

    .line 0
    :cond_4d
    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result p1

    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v2

    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v0

    if-lez v0, :cond_5d

    if-le p1, v2, :cond_61

    :cond_5d
    if-gez v0, :cond_b3

    if-gt v2, p1, :cond_b3

    :cond_61
    :goto_61
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    .line 0
    invoke-static {p0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-ltz p1, :cond_ab

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    if-ltz v4, :cond_ab

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v4

    sub-int/2addr v4, v3

    if-le p1, v4, :cond_79

    goto :goto_ab

    :cond_79
    const/4 v4, 0x0

    :goto_7a
    const/4 v5, 0x1

    if-ge v4, v3, :cond_ac

    add-int v6, v1, v4

    invoke-virtual {p2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    add-int v7, p1, v4

    invoke-interface {p0, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    if-ne v6, v7, :cond_8c

    goto :goto_a5

    :cond_8c
    if-nez p3, :cond_8f

    goto :goto_a4

    .line 0
    :cond_8f
    invoke-static {v6}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v6

    invoke-static {v7}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v7

    if-eq v6, v7, :cond_a5

    invoke-static {v6}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v6

    invoke-static {v7}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v7

    if-ne v6, v7, :cond_a4

    goto :goto_a5

    :cond_a4
    :goto_a4
    const/4 v5, 0x0

    :cond_a5
    :goto_a5
    if-nez v5, :cond_a8

    goto :goto_ab

    :cond_a8
    add-int/lit8 v4, v4, 0x1

    goto :goto_7a

    :cond_ab
    :goto_ab
    const/4 v5, 0x0

    :cond_ac
    if-eqz v5, :cond_af

    goto :goto_b4

    :cond_af
    if-eq p1, v2, :cond_b3

    add-int/2addr p1, v0

    goto :goto_61

    :cond_b3
    const/4 p1, -0x1

    :goto_b4
    return p1
.end method
