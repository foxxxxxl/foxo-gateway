.class public Lcom/nbasdws/zjsj/PetGeom;
.super Ljava/lang/Object;
.source "PetGeom.java"


# static fields
.field private static final BOX_TTL_MS:J = 0x9c4L

.field private static volatile appCtx:Landroid/content/Context;

.field private static volatile defSize:I

.field private static volatile height:I

.field private static volatile lastBox:J

.field private static volatile lastWinX:I

.field private static volatile lastWinY:I

.field private static volatile left:I

.field private static volatile parX:I

.field private static volatile parY:I

.field private static volatile realH:I

.field private static volatile shiftX:I

.field private static volatile shiftY:I

.field private static volatile swallow:Z

.field private static volatile top:I

.field private static volatile wantX:I

.field private static volatile wantY:I

.field private static volatile width:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 104
    const/high16 v0, -0x80000000

    sput v0, Lcom/nbasdws/zjsj/PetGeom;->parX:I

    .line 105
    sput v0, Lcom/nbasdws/zjsj/PetGeom;->parY:I

    .line 306
    const/4 v1, 0x0

    sput v1, Lcom/nbasdws/zjsj/PetGeom;->defSize:I

    .line 318
    sput v0, Lcom/nbasdws/zjsj/PetGeom;->lastWinX:I

    sput v0, Lcom/nbasdws/zjsj/PetGeom;->lastWinY:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()I
    .registers 1

    .line 15
    sget v0, Lcom/nbasdws/zjsj/PetGeom;->parX:I

    return v0
.end method

.method static synthetic access$100()I
    .registers 1

    .line 15
    sget v0, Lcom/nbasdws/zjsj/PetGeom;->parY:I

    return v0
.end method

.method public static bounds(III)[I
    .registers 10

    .line 271
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->rect()[I

    move-result-object v0

    .line 272
    const/4 v1, 0x4

    new-array v1, v1, [I

    .line 273
    const/4 v2, 0x1

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v0, :cond_30

    aget v6, v0, v4

    if-lez v6, :cond_30

    aget v6, v0, v3

    if-lez v6, :cond_30

    .line 274
    aget p2, v0, v5

    neg-int p2, p2

    aput p2, v1, v5

    .line 275
    aget p2, v0, v5

    sub-int/2addr p0, p2

    aget p2, v0, v4

    sub-int/2addr p0, p2

    aput p0, v1, v2

    .line 276
    aget p0, v0, v2

    neg-int p0, p0

    aput p0, v1, v4

    .line 277
    aget p0, v0, v2

    sub-int/2addr p1, p0

    aget p0, v0, v3

    sub-int/2addr p1, p0

    aput p1, v1, v3

    goto :goto_42

    .line 279
    :cond_30
    aput v5, v1, v5

    .line 280
    sub-int/2addr p0, p2

    invoke-static {v5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    aput p0, v1, v2

    .line 281
    aput v5, v1, v4

    .line 282
    sub-int/2addr p1, p2

    invoke-static {v5, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    aput p0, v1, v3

    .line 284
    :goto_42
    aget p0, v1, v2

    aget p1, v1, v5

    if-ge p0, p1, :cond_4c

    aget p0, v1, v5

    aput p0, v1, v2

    .line 285
    :cond_4c
    aget p0, v1, v3

    aget p1, v1, v4

    if-ge p0, p1, :cond_56

    aget p0, v1, v4

    aput p0, v1, v3

    .line 286
    :cond_56
    return-object v1
.end method

.method public static bounds4(IIIII[I)[I
    .registers 14

    .line 342
    invoke-static {p2, p3, p4}, Lcom/nbasdws/zjsj/PetGeom;->range(III)[I

    move-result-object p2

    .line 343
    nop

    .line 344
    const/4 p3, 0x0

    aget v0, p2, p3

    if-ge p0, v0, :cond_d

    aget v0, p2, p3

    goto :goto_e

    .line 345
    :cond_d
    move v0, p0

    :goto_e
    const/4 v1, 0x1

    aget v2, p2, v1

    if-le v0, v2, :cond_15

    aget v0, p2, v1

    .line 346
    :cond_15
    const/4 v2, 0x2

    aget v3, p2, v2

    if-ge p1, v3, :cond_1d

    aget v3, p2, v2

    goto :goto_1e

    .line 347
    :cond_1d
    move v3, p1

    :goto_1e
    const/4 v4, 0x3

    aget v5, p2, v4

    if-le v3, v5, :cond_25

    aget v3, p2, v4

    .line 349
    :cond_25
    sput v0, Lcom/nbasdws/zjsj/PetGeom;->lastWinX:I

    .line 350
    sput v3, Lcom/nbasdws/zjsj/PetGeom;->lastWinY:I

    .line 351
    sput v0, Lcom/nbasdws/zjsj/PetGeom;->wantX:I

    .line 352
    sput v3, Lcom/nbasdws/zjsj/PetGeom;->wantY:I

    .line 354
    sput p3, Lcom/nbasdws/zjsj/PetGeom;->shiftX:I

    .line 355
    sput p3, Lcom/nbasdws/zjsj/PetGeom;->shiftY:I

    .line 356
    const-string v5, "FOXOSH"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "want="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ","

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " win="

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ","

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " range="

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p0, p2, p3

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ".."

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p0, p2, v1

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ","

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p0, p2, v2

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ".."

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p0, p2, v4

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " box="

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 358
    if-nez p5, :cond_8a

    const-string p0, "null"

    goto :goto_b6

    :cond_8a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    aget p1, p5, p3

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p1, p5, v1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p1, p5, v2

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p1, p5, v4

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_b6
    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " size="

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 356
    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    const/4 p0, 0x4

    new-array p0, p0, [I

    aput v0, p0, p3

    aput v3, p0, v1

    aput p3, p0, v2

    aput p3, p0, v4

    return-object p0
.end method

.method public static calibrateSoon(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    .registers 4

    .line 133
    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/nbasdws/zjsj/PetGeom$1;

    invoke-direct {v1, p0, p1}, Lcom/nbasdws/zjsj/PetGeom$1;-><init>(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    const-wide/16 p0, 0x384

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_13} :catch_14

    .line 141
    goto :goto_15

    .line 140
    :catch_14
    move-exception p0

    .line 142
    :goto_15
    return-void
.end method

.method private static density()F
    .registers 3

    .line 212
    :try_start_0
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 213
    if-eqz v0, :cond_14

    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_14

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_13} :catch_15

    return v0

    .line 215
    :cond_14
    goto :goto_16

    .line 214
    :catch_15
    move-exception v0

    .line 216
    :goto_16
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public static inside(FF)Z
    .registers 8

    .line 257
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->rect()[I

    move-result-object v0

    .line 258
    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 259
    :cond_8
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->density()F

    move-result v3

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 260
    const/4 v3, 0x0

    aget v4, v0, v3

    sub-int/2addr v4, v2

    int-to-float v4, v4

    cmpl-float v4, p0, v4

    if-ltz v4, :cond_3d

    aget v4, v0, v3

    const/4 v5, 0x2

    aget v5, v0, v5

    add-int/2addr v4, v5

    add-int/2addr v4, v2

    int-to-float v4, v4

    cmpg-float p0, p0, v4

    if-gtz p0, :cond_3d

    aget p0, v0, v1

    sub-int/2addr p0, v2

    int-to-float p0, p0

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_3d

    aget p0, v0, v1

    const/4 v4, 0x3

    aget v0, v0, v4

    add-int/2addr p0, v0

    add-int/2addr p0, v2

    int-to-float p0, p0

    cmpg-float p0, p1, p0

    if-gtz p0, :cond_3d

    goto :goto_3e

    :cond_3d
    move v1, v3

    :goto_3e
    return v1
.end method

.method public static insideShifted(FF)Z
    .registers 3

    .line 253
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->shiftX()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p0, v0

    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->shiftY()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p1, v0

    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/PetGeom;->inside(FF)Z

    move-result p0

    return p0
.end method

.method public static log2(Ljava/lang/String;I)V
    .registers 2

    .line 365
    return-void
.end method

.method public static logT(Ljava/lang/Throwable;)V
    .registers 2

    .line 370
    :try_start_0
    const-string v0, "FOXOCHAT"

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_9} :catch_a

    .line 372
    goto :goto_b

    .line 371
    :catch_a
    move-exception p0

    .line 373
    :goto_b
    return-void
.end method

.method public static lp(Ljava/lang/Object;)V
    .registers 1

    .line 44
    return-void
.end method

.method public static mark(Z)V
    .registers 1

    .line 293
    sput-boolean p0, Lcom/nbasdws/zjsj/PetGeom;->swallow:Z

    .line 294
    return-void
.end method

.method private static pads(I[I)[I
    .registers 13

    .line 173
    const/4 v0, 0x5

    const/4 v1, 0x6

    const/4 v2, 0x4

    const/4 v3, 0x1

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-eqz p1, :cond_3e

    array-length v7, p1

    if-lt v7, v2, :cond_3e

    aget v7, p1, v5

    if-lez v7, :cond_3e

    aget v7, p1, v4

    if-lez v7, :cond_3e

    .line 174
    aget v7, p1, v6

    .line 175
    aget v8, p1, v3

    .line 176
    aget v9, p1, v6

    sub-int v9, p0, v9

    aget v10, p1, v5

    sub-int/2addr v9, v10

    .line 177
    aget v10, p1, v3

    sub-int/2addr p0, v10

    aget v10, p1, v4

    sub-int/2addr p0, v10

    .line 178
    if-gez v9, :cond_28

    .line 179
    move v9, v6

    :cond_28
    if-gez p0, :cond_2b

    .line 180
    move p0, v6

    :cond_2b
    new-array v1, v1, [I

    aput v7, v1, v6

    aput v8, v1, v3

    aput v9, v1, v5

    aput p0, v1, v4

    aget p0, p1, v5

    aput p0, v1, v2

    aget p0, p1, v4

    aput p0, v1, v0

    return-object v1

    .line 182
    :cond_3e
    int-to-float p0, p0

    const p1, 0x3e8f5c29    # 0.28f

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 183
    const v7, 0x3e7ae148    # 0.245f

    mul-float/2addr v7, p0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 184
    new-array v1, v1, [I

    aput p1, v1, v6

    aput v7, v1, v3

    aput p1, v1, v5

    aput v7, v1, v4

    const p1, 0x3ed70a3d    # 0.42f

    mul-float/2addr p1, p0

    .line 185
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    aput p1, v1, v2

    const p1, 0x3f028f5c    # 0.51f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    aput p0, v1, v0

    .line 184
    return-object v1
.end method

.method public static parentH()I
    .registers 2

    .line 164
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->screenH()I

    move-result v0

    .line 165
    const-string v1, "navigation_bar_height"

    invoke-static {v1}, Lcom/nbasdws/zjsj/PetGeom;->sysDimen(Ljava/lang/String;)I

    move-result v1

    .line 166
    if-gtz v0, :cond_e

    const/4 v0, 0x0

    return v0

    .line 167
    :cond_e
    sub-int v1, v0, v1

    .line 168
    if-lez v1, :cond_13

    move v0, v1

    :cond_13
    return v0
.end method

.method public static parentLeft()I
    .registers 2

    .line 157
    sget v0, Lcom/nbasdws/zjsj/PetGeom;->parX:I

    .line 158
    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_f

    const/16 v1, -0x190

    if-le v0, v1, :cond_f

    const/16 v1, 0x190

    if-ge v0, v1, :cond_f

    return v0

    .line 159
    :cond_f
    const/4 v0, 0x0

    return v0
.end method

.method public static parentTop()I
    .registers 2

    .line 146
    sget v0, Lcom/nbasdws/zjsj/PetGeom;->parY:I

    .line 147
    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_f

    const/16 v1, -0xc8

    if-le v0, v1, :cond_f

    const/16 v1, 0x190

    if-ge v0, v1, :cond_f

    return v0

    .line 148
    :cond_f
    const-string v0, "status_bar_height"

    invoke-static {v0}, Lcom/nbasdws/zjsj/PetGeom;->sysDimen(Ljava/lang/String;)I

    move-result v0

    .line 149
    if-gtz v0, :cond_19

    const/4 v0, 0x0

    return v0

    .line 150
    :cond_19
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->screenH()I

    move-result v1

    .line 151
    if-lez v1, :cond_24

    div-int/lit8 v1, v1, 0x4

    if-le v0, v1, :cond_24

    .line 152
    move v0, v1

    :cond_24
    return v0
.end method

.method public static range(III)[I
    .registers 10

    .line 194
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->rect()[I

    move-result-object v0

    invoke-static {p2, v0}, Lcom/nbasdws/zjsj/PetGeom;->pads(I[I)[I

    move-result-object p2

    .line 195
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->parentTop()I

    move-result v0

    .line 196
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->parentLeft()I

    move-result v1

    .line 199
    neg-int v2, v1

    const/4 v3, 0x0

    aget v4, p2, v3

    sub-int/2addr v2, v4

    .line 200
    sub-int/2addr p0, v1

    aget v1, p2, v3

    sub-int/2addr p0, v1

    const/4 v1, 0x4

    aget v4, p2, v1

    sub-int/2addr p0, v4

    .line 202
    neg-int v4, v0

    const/4 v5, 0x1

    aget v6, p2, v5

    sub-int/2addr v4, v6

    .line 204
    sub-int/2addr p1, v0

    aget v0, p2, v5

    sub-int/2addr p1, v0

    const/4 v0, 0x5

    aget p2, p2, v0

    sub-int/2addr p1, p2

    .line 205
    if-ge p0, v2, :cond_2d

    .line 206
    move p0, v2

    :cond_2d
    if-ge p1, v4, :cond_30

    .line 207
    move p1, v4

    :cond_30
    new-array p2, v1, [I

    aput v2, p2, v3

    aput p0, p2, v5

    const/4 p0, 0x2

    aput v4, p2, p0

    const/4 p0, 0x3

    aput p1, p2, p0

    return-object p2
.end method

.method public static rect()[I
    .registers 15

    .line 221
    sget v0, Lcom/nbasdws/zjsj/PetGeom;->width:I

    .line 222
    sget v1, Lcom/nbasdws/zjsj/PetGeom;->height:I

    .line 223
    const v2, 0x3ea8f5c3    # 0.33f

    const v3, 0x3edc28f6    # 0.43f

    const v4, 0x3ed70a3d    # 0.42f

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x4

    const/4 v10, 0x2

    if-lez v0, :cond_79

    if-gtz v1, :cond_18

    goto :goto_79

    .line 232
    :cond_18
    sget-wide v11, Lcom/nbasdws/zjsj/PetGeom;->lastBox:J

    .line 233
    const-wide/16 v13, 0x0

    cmp-long v13, v11, v13

    if-eqz v13, :cond_57

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    sub-long/2addr v13, v11

    const-wide/16 v11, 0x9c4

    cmp-long v11, v13, v11

    if-lez v11, :cond_2c

    goto :goto_57

    .line 242
    :cond_2c
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->density()F

    move-result v2

    .line 243
    new-array v3, v9, [I

    .line 244
    sget v4, Lcom/nbasdws/zjsj/PetGeom;->left:I

    int-to-float v4, v4

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    aput v4, v3, v8

    .line 245
    sget v4, Lcom/nbasdws/zjsj/PetGeom;->top:I

    int-to-float v4, v4

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    aput v4, v3, v7

    .line 246
    int-to-float v0, v0

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    aput v0, v3, v10

    .line 247
    int-to-float v0, v1

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    aput v0, v3, v6

    .line 248
    return-object v3

    .line 234
    :cond_57
    :goto_57
    sget v0, Lcom/nbasdws/zjsj/PetGeom;->defSize:I

    .line 235
    if-gtz v0, :cond_5c

    return-object v5

    .line 236
    :cond_5c
    int-to-float v1, v0

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 237
    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 238
    sub-int/2addr v0, v4

    div-int/2addr v0, v10

    .line 239
    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 240
    new-array v2, v9, [I

    aput v0, v2, v8

    aput v1, v2, v7

    aput v4, v2, v10

    aput v3, v2, v6

    return-object v2

    .line 224
    :cond_79
    :goto_79
    sget v0, Lcom/nbasdws/zjsj/PetGeom;->defSize:I

    .line 225
    if-gtz v0, :cond_7e

    return-object v5

    .line 226
    :cond_7e
    int-to-float v1, v0

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 227
    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 228
    sub-int/2addr v0, v4

    div-int/2addr v0, v10

    .line 229
    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 230
    new-array v2, v9, [I

    aput v0, v2, v8

    aput v1, v2, v7

    aput v4, v2, v10

    aput v3, v2, v6

    return-object v2
.end method

.method private static refreshReal()V
    .registers 4

    .line 68
    nop

    .line 70
    const/4 v0, 0x0

    :try_start_2
    sget-object v1, Lcom/nbasdws/zjsj/PetGeom;->appCtx:Landroid/content/Context;

    .line 71
    if-eqz v1, :cond_24

    .line 72
    const-string v2, "window"

    .line 73
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 74
    if-eqz v1, :cond_24

    .line 75
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 76
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_19} :catch_25

    .line 78
    :try_start_19
    invoke-virtual {v1, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_1c} :catch_1d

    .line 81
    goto :goto_21

    .line 79
    :catch_1d
    move-exception v3

    .line 80
    :try_start_1e
    invoke-virtual {v1, v2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 82
    :goto_21
    iget v1, v2, Landroid/util/DisplayMetrics;->heightPixels:I
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_23} :catch_25

    .line 86
    move v0, v1

    :cond_24
    goto :goto_26

    .line 85
    :catch_25
    move-exception v1

    .line 87
    :goto_26
    if-gtz v0, :cond_36

    .line 89
    :try_start_28
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_32} :catch_35

    .line 91
    nop

    .line 93
    move v0, v1

    goto :goto_36

    .line 90
    :catch_35
    move-exception v1

    .line 93
    :cond_36
    :goto_36
    sput v0, Lcom/nbasdws/zjsj/PetGeom;->realH:I

    .line 94
    return-void
.end method

.method public static screenH()I
    .registers 1

    .line 98
    sget v0, Lcom/nbasdws/zjsj/PetGeom;->realH:I

    .line 99
    if-lez v0, :cond_5

    goto :goto_f

    :cond_5
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 99
    :goto_f
    return v0
.end method

.method public static setCtx(Landroid/content/Context;)V
    .registers 1

    .line 62
    sput-object p0, Lcom/nbasdws/zjsj/PetGeom;->appCtx:Landroid/content/Context;

    .line 63
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->refreshReal()V

    .line 64
    return-void
.end method

.method public static setShift(II)V
    .registers 2

    .line 312
    sput p0, Lcom/nbasdws/zjsj/PetGeom;->shiftX:I

    .line 313
    sput p1, Lcom/nbasdws/zjsj/PetGeom;->shiftY:I

    .line 314
    return-void
.end method

.method public static setSize(I)V
    .registers 1

    .line 323
    sput p0, Lcom/nbasdws/zjsj/PetGeom;->defSize:I

    .line 324
    return-void
.end method

.method public static shiftX()I
    .registers 1

    .line 327
    sget v0, Lcom/nbasdws/zjsj/PetGeom;->shiftX:I

    return v0
.end method

.method public static shiftY()I
    .registers 1

    .line 331
    sget v0, Lcom/nbasdws/zjsj/PetGeom;->shiftY:I

    return v0
.end method

.method public static st(Z)V
    .registers 1

    .line 41
    return-void
.end method

.method public static swallowing()Z
    .registers 1

    .line 297
    sget-boolean v0, Lcom/nbasdws/zjsj/PetGeom;->swallow:Z

    return v0
.end method

.method public static syncAnchor(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    .registers 4

    .line 116
    if-eqz p0, :cond_33

    if-nez p1, :cond_5

    goto :goto_33

    .line 118
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 119
    :cond_c
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 120
    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 121
    const/4 p0, 0x0

    aget p0, v0, p0

    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    sub-int/2addr p0, v1

    .line 122
    const/4 v1, 0x1

    aget v0, v0, v1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int/2addr v0, p1

    .line 123
    const/16 p1, -0x190

    const/16 v1, 0x190

    if-le p0, p1, :cond_28

    if-ge p0, v1, :cond_28

    sput p0, Lcom/nbasdws/zjsj/PetGeom;->parX:I

    .line 124
    :cond_28
    const/16 p0, -0x3c

    if-le v0, p0, :cond_30

    if-ge v0, v1, :cond_30

    sput v0, Lcom/nbasdws/zjsj/PetGeom;->parY:I
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_30} :catch_31

    .line 126
    :cond_30
    goto :goto_32

    .line 125
    :catch_31
    move-exception p0

    .line 127
    :goto_32
    return-void

    .line 116
    :cond_33
    :goto_33
    return-void
.end method

.method private static sysDimen(Ljava/lang/String;)I
    .registers 4

    .line 49
    :try_start_0
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    .line 50
    const-string v1, "dimen"

    const-string v2, "android"

    invoke-virtual {v0, p0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 51
    if-lez p0, :cond_13

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_12} :catch_14

    return p0

    .line 53
    :cond_13
    goto :goto_15

    .line 52
    :catch_14
    move-exception p0

    .line 54
    :goto_15
    const/4 p0, 0x0

    return p0
.end method

.method public static up()V
    .registers 0

    .line 38
    return-void
.end method


# virtual methods
.method public box(IIII)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 29
    if-lez p3, :cond_14

    if-gtz p4, :cond_5

    goto :goto_14

    .line 30
    :cond_5
    sput p1, Lcom/nbasdws/zjsj/PetGeom;->left:I

    .line 31
    sput p2, Lcom/nbasdws/zjsj/PetGeom;->top:I

    .line 32
    sput p3, Lcom/nbasdws/zjsj/PetGeom;->width:I

    .line 33
    sput p4, Lcom/nbasdws/zjsj/PetGeom;->height:I

    .line 34
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    sput-wide p1, Lcom/nbasdws/zjsj/PetGeom;->lastBox:J

    .line 35
    return-void

    .line 29
    :cond_14
    :goto_14
    return-void
.end method
