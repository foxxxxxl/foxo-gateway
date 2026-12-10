.class public final Lcom/nbasdws/zjsj/PetFling;
.super Ljava/lang/Object;
.source "PetFling.java"


# static fields
.field private static final KICK:F = 2.0f

.field private static ready:Z

.field private static x:I

.field private static y:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    return-void
.end method

.method public static begin(Lcom/nbasdws/zjsj/PetBall;)V
    .registers 5

    .line 26
    invoke-virtual {p0}, Lcom/nbasdws/zjsj/PetBall;->winState()[I

    move-result-object v0

    .line 27
    const/4 v1, 0x3

    aget v1, v0, v1

    sput v1, Lcom/nbasdws/zjsj/PetFling;->x:I

    .line 28
    const/4 v1, 0x4

    aget v0, v0, v1

    sput v0, Lcom/nbasdws/zjsj/PetFling;->y:I

    .line 29
    invoke-virtual {p0}, Lcom/nbasdws/zjsj/PetBall;->vel()[F

    move-result-object v0

    .line 30
    const/4 v1, 0x0

    aget v1, v0, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    const/4 v3, 0x1

    aget v0, v0, v3

    mul-float/2addr v0, v2

    invoke-virtual {p0, v1, v0}, Lcom/nbasdws/zjsj/PetBall;->setVel(FF)V

    .line 31
    sput-boolean v3, Lcom/nbasdws/zjsj/PetFling;->ready:Z

    .line 32
    return-void
.end method

.method private static parentH()I
    .registers 1

    .line 18
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->parentH()I

    move-result v0

    return v0
.end method

.method public static tick(Lcom/nbasdws/zjsj/PetBall;)V
    .registers 10

    .line 36
    const/4 v0, 0x0

    if-eqz p0, :cond_8a

    invoke-virtual {p0}, Lcom/nbasdws/zjsj/PetBall;->isFlinging()Z

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_8a

    .line 40
    :cond_b
    sget-boolean v1, Lcom/nbasdws/zjsj/PetFling;->ready:Z

    if-nez v1, :cond_12

    invoke-static {p0}, Lcom/nbasdws/zjsj/PetFling;->begin(Lcom/nbasdws/zjsj/PetBall;)V

    .line 42
    :cond_12
    invoke-virtual {p0}, Lcom/nbasdws/zjsj/PetBall;->vel()[F

    move-result-object v1

    .line 43
    aget v2, v1, v0

    const v3, 0x3f79999a    # 0.975f

    mul-float/2addr v2, v3

    .line 44
    const/4 v4, 0x1

    aget v1, v1, v4

    mul-float/2addr v1, v3

    .line 46
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v5

    add-float/2addr v3, v5

    const/high16 v5, 0x3f000000    # 0.5f

    cmpg-float v3, v3, v5

    if-gez v3, :cond_39

    .line 47
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v1}, Lcom/nbasdws/zjsj/PetBall;->setVel(FF)V

    .line 48
    invoke-virtual {p0, v0}, Lcom/nbasdws/zjsj/PetBall;->setFling(Z)V

    .line 49
    sput-boolean v0, Lcom/nbasdws/zjsj/PetFling;->ready:Z

    .line 50
    return-void

    .line 53
    :cond_39
    sget v3, Lcom/nbasdws/zjsj/PetFling;->x:I

    float-to-int v5, v2

    add-int/2addr v3, v5

    .line 54
    sget v5, Lcom/nbasdws/zjsj/PetFling;->y:I

    float-to-int v6, v1

    add-int/2addr v5, v6

    .line 56
    invoke-virtual {p0}, Lcom/nbasdws/zjsj/PetBall;->winState()[I

    move-result-object v6

    .line 57
    aget v7, v6, v4

    invoke-static {}, Lcom/nbasdws/zjsj/PetFling;->parentH()I

    move-result v8

    aget v6, v6, v0

    invoke-static {v7, v8, v6}, Lcom/nbasdws/zjsj/PetGeom;->range(III)[I

    move-result-object v6

    .line 59
    aget v7, v6, v0

    const v8, 0x3f59999a    # 0.85f

    if-ge v3, v7, :cond_5e

    .line 60
    aget v3, v6, v0

    .line 61
    neg-float v0, v2

    mul-float v2, v0, v8

    goto :goto_67

    .line 62
    :cond_5e
    aget v0, v6, v4

    if-le v3, v0, :cond_67

    .line 63
    aget v3, v6, v4

    .line 64
    neg-float v0, v2

    mul-float v2, v0, v8

    .line 66
    :cond_67
    :goto_67
    const/4 v0, 0x2

    aget v4, v6, v0

    if-ge v5, v4, :cond_72

    .line 67
    aget v5, v6, v0

    .line 68
    neg-float v0, v1

    mul-float v1, v0, v8

    goto :goto_7c

    .line 69
    :cond_72
    const/4 v0, 0x3

    aget v4, v6, v0

    if-le v5, v4, :cond_7c

    .line 70
    aget v5, v6, v0

    .line 71
    neg-float v0, v1

    mul-float v1, v0, v8

    .line 74
    :cond_7c
    :goto_7c
    sput v3, Lcom/nbasdws/zjsj/PetFling;->x:I

    .line 75
    sput v5, Lcom/nbasdws/zjsj/PetFling;->y:I

    .line 76
    invoke-virtual {p0, v2, v1}, Lcom/nbasdws/zjsj/PetBall;->setVel(FF)V

    .line 77
    invoke-virtual {p0, v3, v5}, Lcom/nbasdws/zjsj/PetBall;->moveWant(II)V

    .line 78
    invoke-virtual {p0}, Lcom/nbasdws/zjsj/PetBall;->postFrame()V

    .line 79
    return-void

    .line 37
    :cond_8a
    :goto_8a
    sput-boolean v0, Lcom/nbasdws/zjsj/PetFling;->ready:Z

    .line 38
    return-void
.end method
