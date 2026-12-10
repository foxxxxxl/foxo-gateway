.class public final Lcom/nbasdws/zjsj/PetBall;
.super Ljava/lang/Object;
.source "PetBall.java"


# static fields
.field private static final INERTIA_KEEP:F = 0.975f

.field private static final MAX_SPEED:F = 26.0f

.field private static final REST_MIN:F = 0.12f

.field private static final SIZE_DP:I = 0x96


# instance fields
.field private final ctx:Landroid/content/Context;

.field private volatile dead:Z

.field private downAt:J

.field private downRawX:F

.field private downRawY:F

.field private downWinX:I

.field private downWinY:I

.field private dragged:Z

.field private final flingStep:Ljava/lang/Runnable;

.field private flinging:Z

.field private lastRawX:F

.field private lastRawY:F

.field private lastTime:J

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private final onTap:Ljava/lang/Runnable;

.field private root:Landroid/widget/FrameLayout;

.field private sizePx:I

.field private final touch:Landroid/view/View$OnTouchListener;

.field private final ui:Landroid/os/Handler;

.field private vx:F

.field private vy:F

.field private web:Landroid/webkit/WebView;

.field private winView:Landroid/view/View;

.field private wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .registers 5

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->ui:Landroid/os/Handler;

    .line 58
    new-instance v0, Lcom/nbasdws/zjsj/PetBall$1;

    invoke-direct {v0, p0}, Lcom/nbasdws/zjsj/PetBall$1;-><init>(Lcom/nbasdws/zjsj/PetBall;)V

    iput-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->flingStep:Ljava/lang/Runnable;

    .line 65
    new-instance v0, Lcom/nbasdws/zjsj/PetBall$2;

    invoke-direct {v0, p0}, Lcom/nbasdws/zjsj/PetBall$2;-><init>(Lcom/nbasdws/zjsj/PetBall;)V

    iput-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->touch:Landroid/view/View$OnTouchListener;

    .line 73
    iput-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->ctx:Landroid/content/Context;

    .line 74
    iput-object p2, p0, Lcom/nbasdws/zjsj/PetBall;->onTap:Ljava/lang/Runnable;

    .line 75
    const/high16 p1, 0x43160000    # 150.0f

    invoke-direct {p0, p1}, Lcom/nbasdws/zjsj/PetBall;->dp(F)I

    move-result p1

    iput p1, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    .line 76
    return-void
.end method

.method static synthetic access$000(Lcom/nbasdws/zjsj/PetBall;)V
    .registers 1

    .line 27
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetBall;->stepFling()V

    return-void
.end method

.method static synthetic access$100(Lcom/nbasdws/zjsj/PetBall;Landroid/view/MotionEvent;)Z
    .registers 2

    .line 27
    invoke-direct {p0, p1}, Lcom/nbasdws/zjsj/PetBall;->handleTouch(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/nbasdws/zjsj/PetBall;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .registers 2

    .line 27
    invoke-direct {p0, p1}, Lcom/nbasdws/zjsj/PetBall;->intercept(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/nbasdws/zjsj/PetBall;Ljava/lang/String;)V
    .registers 2

    .line 27
    invoke-direct {p0, p1}, Lcom/nbasdws/zjsj/PetBall;->evalJs(Ljava/lang/String;)V

    return-void
.end method

.method private applyInsets()V
    .registers 4

    :try_start_0
    iget-object v2, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v2, :cond_e

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_e

    const/4 p0, 0x0

    invoke-virtual {v2, p0}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    :cond_e
    if-eqz v2, :cond_19

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_19

    const/4 p0, 0x2

    iput p0, v2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_19} :catch_1a

    :cond_19
    return-void

    :catch_1a
    move-exception v0

    return-void
.end method

.method private clamp()V
    .registers 12

    iget-object v6, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v6, :cond_30

    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetBall;->windowSize()[I

    move-result-object v7

    const/4 v8, 0x0

    aget v2, v7, v8

    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->parentH()I

    move-result v3

    iget v4, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->rect()[I

    move-result-object v5

    iget v0, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v1, v6, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static/range {v0 .. v5}, Lcom/nbasdws/zjsj/PetGeom;->bounds4(IIIII[I)[I

    move-result-object v0

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v2, v0, v2

    iput v1, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v2, v6, Landroid/view/WindowManager$LayoutParams;->y:I

    const/4 v1, 0x2

    aget v1, v0, v1

    const/4 v2, 0x3

    aget v2, v0, v2

    invoke-static {v1, v2}, Lcom/nbasdws/zjsj/PetGeom;->setShift(II)V

    :cond_30
    return-void
.end method

.method private dp(F)I
    .registers 3

    .line 445
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private evalJs(Ljava/lang/String;)V
    .registers 4

    .line 145
    iget-boolean v0, p0, Lcom/nbasdws/zjsj/PetBall;->dead:Z

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_9

    goto :goto_12

    .line 149
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_f} :catch_10

    .line 151
    goto :goto_11

    .line 150
    :catch_10
    move-exception p1

    .line 152
    :goto_11
    return-void

    .line 146
    :cond_12
    :goto_12
    return-void
.end method

.method private handleTouch(Landroid/view/MotionEvent;)Z
    .registers 11

    .line 292
    iget-boolean v0, p0, Lcom/nbasdws/zjsj/PetBall;->dead:Z

    const/4 v1, 0x0

    if-nez v0, :cond_11d

    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_b

    goto/16 :goto_11d

    .line 296
    :cond_b
    :try_start_b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_11e

    .line 366
    return v1

    .line 322
    :pswitch_14
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v3, p0, Lcom/nbasdws/zjsj/PetBall;->downRawX:F

    sub-float/2addr v0, v3

    .line 323
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iget v4, p0, Lcom/nbasdws/zjsj/PetBall;->downRawY:F

    sub-float/2addr v3, v4

    .line 324
    iget-boolean v4, p0, Lcom/nbasdws/zjsj/PetBall;->dragged:Z

    if-nez v4, :cond_39

    float-to-double v4, v0

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {p0, v6}, Lcom/nbasdws/zjsj/PetBall;->dp(F)I

    move-result v6

    int-to-double v6, v6

    cmpl-double v4, v4, v6

    if-lez v4, :cond_39

    .line 325
    iput-boolean v2, p0, Lcom/nbasdws/zjsj/PetBall;->dragged:Z

    .line 327
    :cond_39
    iget-boolean v4, p0, Lcom/nbasdws/zjsj/PetBall;->dragged:Z

    if-eqz v4, :cond_88

    .line 328
    iget-object v4, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v5, p0, Lcom/nbasdws/zjsj/PetBall;->downWinX:I

    float-to-int v0, v0

    add-int/2addr v5, v0

    iput v5, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 329
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v4, p0, Lcom/nbasdws/zjsj/PetBall;->downWinY:I

    float-to-int v3, v3

    add-int/2addr v4, v3

    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 330
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetBall;->clamp()V

    .line 331
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetBall;->pushWindow()V

    .line 332
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 333
    iget-wide v5, p0, Lcom/nbasdws/zjsj/PetBall;->lastTime:J

    sub-long v5, v3, v5

    .line 334
    const-wide/16 v7, 0xc

    cmp-long v0, v5, v7

    if-ltz v0, :cond_88

    .line 335
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v7, p0, Lcom/nbasdws/zjsj/PetBall;->lastRawX:F

    sub-float/2addr v0, v7

    long-to-float v5, v5

    div-float/2addr v0, v5

    const/high16 v6, 0x41800000    # 16.0f

    mul-float/2addr v0, v6

    iput v0, p0, Lcom/nbasdws/zjsj/PetBall;->vx:F

    .line 336
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v7, p0, Lcom/nbasdws/zjsj/PetBall;->lastRawY:F

    sub-float/2addr v0, v7

    div-float/2addr v0, v5

    mul-float/2addr v0, v6

    iput v0, p0, Lcom/nbasdws/zjsj/PetBall;->vy:F

    .line 337
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/nbasdws/zjsj/PetBall;->lastRawX:F

    .line 338
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/nbasdws/zjsj/PetBall;->lastRawY:F

    .line 339
    iput-wide v3, p0, Lcom/nbasdws/zjsj/PetBall;->lastTime:J
    :try_end_88
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_88} :catch_11b

    .line 342
    :cond_88
    return v2

    .line 348
    :pswitch_89
    :try_start_89
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_92

    .line 349
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->requestDisallowInterceptTouchEvent(Z)V
    :try_end_92
    .catch Ljava/lang/Throwable; {:try_start_89 .. :try_end_92} :catch_93

    .line 352
    :cond_92
    goto :goto_94

    .line 351
    :catch_93
    move-exception p1

    .line 353
    :goto_94
    :try_start_94
    iget-boolean p1, p0, Lcom/nbasdws/zjsj/PetBall;->dragged:Z

    if-nez p1, :cond_a9

    .line 354
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->onTap:Ljava/lang/Runnable;

    if-eqz p1, :cond_a8

    .line 355
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->swallowing()Z

    move-result p1

    if-nez p1, :cond_a3

    goto :goto_a8

    :cond_a3
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->onTap:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 357
    :cond_a8
    :goto_a8
    return v2

    .line 359
    :cond_a9
    iget p1, p0, Lcom/nbasdws/zjsj/PetBall;->vx:F

    float-to-double v3, p1

    iget p1, p0, Lcom/nbasdws/zjsj/PetBall;->vy:F

    float-to-double v5, p1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    const-wide v5, 0x3fbeb851e0000000L    # 0.11999999731779099

    cmpl-double p1, v3, v5

    nop

    .line 360
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nbasdws/zjsj/PetBall;->flinging:Z

    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->up()V

    .line 361
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->flingStep:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 363
    return v2

    .line 298
    :pswitch_c9
    iput-boolean v1, p0, Lcom/nbasdws/zjsj/PetBall;->flinging:Z

    .line 299
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/nbasdws/zjsj/PetBall;->downRawX:F

    .line 300
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/nbasdws/zjsj/PetBall;->downRawY:F

    .line 301
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->shiftX()I

    move-result v0

    add-int/2addr p1, v0

    iput p1, p0, Lcom/nbasdws/zjsj/PetBall;->downWinX:I

    .line 302
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->shiftY()I

    move-result v0

    add-int/2addr p1, v0

    iput p1, p0, Lcom/nbasdws/zjsj/PetBall;->downWinY:I

    .line 303
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/nbasdws/zjsj/PetBall;->downAt:J

    .line 304
    iput-boolean v1, p0, Lcom/nbasdws/zjsj/PetBall;->dragged:Z

    .line 305
    iget p1, p0, Lcom/nbasdws/zjsj/PetBall;->downRawX:F

    iput p1, p0, Lcom/nbasdws/zjsj/PetBall;->lastRawX:F

    .line 306
    iget p1, p0, Lcom/nbasdws/zjsj/PetBall;->downRawY:F

    iput p1, p0, Lcom/nbasdws/zjsj/PetBall;->lastRawY:F

    .line 307
    iget-wide v3, p0, Lcom/nbasdws/zjsj/PetBall;->downAt:J

    iput-wide v3, p0, Lcom/nbasdws/zjsj/PetBall;->lastTime:J

    .line 308
    const/4 p1, 0x0

    iput p1, p0, Lcom/nbasdws/zjsj/PetBall;->vx:F

    .line 309
    iput p1, p0, Lcom/nbasdws/zjsj/PetBall;->vy:F
    :try_end_106
    .catch Ljava/lang/Throwable; {:try_start_94 .. :try_end_106} :catch_11b

    .line 311
    :try_start_106
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_10f

    .line 312
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->requestDisallowInterceptTouchEvent(Z)V

    .line 314
    :cond_10f
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    if-eqz p1, :cond_118

    .line 315
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    invoke-virtual {p1, v2}, Landroid/webkit/WebView;->requestDisallowInterceptTouchEvent(Z)V
    :try_end_118
    .catch Ljava/lang/Throwable; {:try_start_106 .. :try_end_118} :catch_119

    .line 318
    :cond_118
    goto :goto_11a

    .line 317
    :catch_119
    move-exception p1

    .line 319
    :goto_11a
    return v2

    .line 368
    :catch_11b
    move-exception p1

    .line 369
    return v1

    .line 293
    :cond_11d
    :goto_11d
    return v1

    :pswitch_data_11e
    .packed-switch 0x0
        :pswitch_c9
        :pswitch_89
        :pswitch_14
        :pswitch_89
    .end packed-switch
.end method

.method private intercept(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .registers 5

    .line 155
    iget-boolean v0, p0, Lcom/nbasdws/zjsj/PetBall;->dead:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 156
    return-object v1

    .line 159
    :cond_6
    :try_start_6
    const-string v0, "/android_asset/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 160
    if-gez v0, :cond_f

    .line 161
    return-object v1

    .line 163
    :cond_f
    const-string v2, "/android_asset/"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 164
    const/16 v0, 0x3f

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 165
    if-ltz v0, :cond_27

    .line 166
    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 168
    :cond_27
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 169
    new-instance v2, Landroid/webkit/WebResourceResponse;

    invoke-static {p1}, Lcom/nbasdws/zjsj/PetBall;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1, v1, v0}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_3a} :catch_3b

    return-object v2

    .line 170
    :catch_3b
    move-exception p1

    .line 171
    return-object v1
.end method

.method private static mimeOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 176
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 177
    const-string v0, ".html"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_84

    const-string v0, ".htm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_84

    .line 178
    :cond_15
    const-string v0, ".js"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    const-string p0, "application/javascript"

    return-object p0

    .line 179
    :cond_20
    const-string v0, ".css"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    const-string p0, "text/css"

    return-object p0

    .line 180
    :cond_2b
    const-string v0, ".json"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    const-string p0, "application/json"

    return-object p0

    .line 181
    :cond_36
    const-string v0, ".webm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_41

    const-string p0, "video/webm"

    return-object p0

    .line 182
    :cond_41
    const-string v0, ".png"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4c

    const-string p0, "image/png"

    return-object p0

    .line 183
    :cond_4c
    const-string v0, ".jpg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_81

    const-string v0, ".jpeg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5d

    goto :goto_81

    .line 184
    :cond_5d
    const-string v0, ".ttf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_68

    const-string p0, "font/ttf"

    return-object p0

    .line 185
    :cond_68
    const-string v0, ".woff"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_73

    const-string p0, "font/woff"

    return-object p0

    .line 186
    :cond_73
    const-string v0, ".woff2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7e

    const-string p0, "font/woff2"

    return-object p0

    .line 187
    :cond_7e
    const-string p0, "application/octet-stream"

    return-object p0

    .line 183
    :cond_81
    :goto_81
    const-string p0, "image/jpeg"

    return-object p0

    .line 177
    :cond_84
    :goto_84
    const-string p0, "text/html"

    return-object p0
.end method

.method private pushWindow()V
    .registers 6

    :try_start_0
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_2b

    iget-object v1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    if-eqz v1, :cond_18

    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->shiftX()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setX(F)V

    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->shiftY()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setY(F)V

    :cond_18
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetBall;->winView:Landroid/view/View;

    if-eqz v1, :cond_2b

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_2b

    iget-object v2, p0, Lcom/nbasdws/zjsj/PetBall;->wm:Landroid/view/WindowManager;

    if-eqz v2, :cond_2b

    iget-object v3, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v2, v1, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2b} :catch_2c

    :cond_2b
    goto :goto_2d

    :catch_2c
    move-exception v0

    :goto_2d
    return-void
.end method

.method private stepFling()V
    .registers 2

    invoke-static {p0}, Lcom/nbasdws/zjsj/PetFling;->tick(Lcom/nbasdws/zjsj/PetBall;)V

    return-void
.end method

.method private windowSize()[I
    .registers 6

    .line 437
    const/4 v0, 0x2

    :try_start_1
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetBall;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 438
    new-array v2, v0, [I

    const/4 v3, 0x0

    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    aput v4, v2, v3

    const/4 v3, 0x1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    aput v1, v2, v3
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_17} :catch_18

    return-object v2

    .line 439
    :catch_18
    move-exception v1

    .line 440
    new-array v0, v0, [I

    fill-array-data v0, :array_20

    return-object v0

    nop

    :array_20
    .array-data 4
        0x438
        0x780
    .end array-data
.end method


# virtual methods
.method public attach(Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;Landroid/view/View;)V
    .registers 5

    .line 200
    iput-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->wm:Landroid/view/WindowManager;

    .line 201
    iput-object p2, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 202
    iput-object p3, p0, Lcom/nbasdws/zjsj/PetBall;->winView:Landroid/view/View;

    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetBall;->applyInsets()V

    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/nbasdws/zjsj/PetGeom;->setCtx(Landroid/content/Context;)V

    invoke-static {p3, p2}, Lcom/nbasdws/zjsj/PetGeom;->calibrateSoon(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 204
    :try_start_11
    iget p1, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    int-to-float p1, p1

    iget-object p2, p0, Lcom/nbasdws/zjsj/PetBall;->ctx:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/nbasdws/zjsj/PetBall;->resize(I)V
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_28} :catch_29

    .line 206
    goto :goto_2a

    .line 205
    :catch_29
    move-exception p1

    .line 207
    :goto_2a
    return-void
.end method

.method public bindGeometry()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_e

    new-instance v1, Lcom/nbasdws/zjsj/PetGeom;

    invoke-direct {v1}, Lcom/nbasdws/zjsj/PetGeom;-><init>()V

    const-string v2, "AndroidPet"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_e} :catch_f

    :cond_e
    return-void

    :catch_f
    move-exception v0

    iget v0, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    invoke-static {v0}, Lcom/nbasdws/zjsj/PetGeom;->setSize(I)V

    return-void
.end method

.method public build(II)Landroid/widget/FrameLayout;
    .registers 5

    .line 79
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_7

    .line 80
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    return-object p1

    .line 83
    :cond_7
    :try_start_7
    new-instance p1, Landroid/widget/FrameLayout;

    iget-object p2, p0, Lcom/nbasdws/zjsj/PetBall;->ctx:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    .line 84
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 86
    new-instance p1, Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->ctx:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    .line 87
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 89
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    .line 90
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 91
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 92
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 93
    invoke-virtual {p1, p2}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 94
    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/webkit/WebSettings;->setCacheMode(I)V
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_3b} :catch_90

    .line 96
    :try_start_3b
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setAllowFileAccessFromFileURLs(Z)V

    .line 97
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_41} :catch_42

    .line 99
    goto :goto_43

    .line 98
    :catch_42
    move-exception p1

    .line 101
    :goto_43
    :try_start_43
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    new-instance p2, Lcom/nbasdws/zjsj/PetBall$3;

    invoke-direct {p2, p0}, Lcom/nbasdws/zjsj/PetBall$3;-><init>(Lcom/nbasdws/zjsj/PetBall;)V

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 114
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    iget v0, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    iget v1, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    invoke-direct {p2, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 117
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    iget-object p2, p0, Lcom/nbasdws/zjsj/PetBall;->touch:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 118
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lcom/nbasdws/zjsj/PetBall;->touch:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 120
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    const-string p2, "file:///android_asset/web/pet.html"

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 126
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->ui:Landroid/os/Handler;

    new-instance p2, Lcom/nbasdws/zjsj/PetBall$4;

    invoke-direct {p2, p0}, Lcom/nbasdws/zjsj/PetBall$4;-><init>(Lcom/nbasdws/zjsj/PetBall;)V

    const-wide/16 v0, 0x384

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 132
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->ui:Landroid/os/Handler;

    new-instance p2, Lcom/nbasdws/zjsj/PetBall$5;

    invoke-direct {p2, p0}, Lcom/nbasdws/zjsj/PetBall$5;-><init>(Lcom/nbasdws/zjsj/PetBall;)V

    const-wide/16 v0, 0x960

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_8f
    .catch Ljava/lang/Throwable; {:try_start_43 .. :try_end_8f} :catch_90

    .line 140
    goto :goto_94

    .line 138
    :catch_90
    move-exception p1

    .line 139
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    .line 141
    :goto_94
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    return-object p1
.end method

.method public destroy()V
    .registers 4

    .line 258
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nbasdws/zjsj/PetBall;->dead:Z

    .line 259
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nbasdws/zjsj/PetBall;->flinging:Z

    .line 261
    const/4 v0, 0x0

    :try_start_7
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetBall;->ui:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_c} :catch_d

    .line 263
    goto :goto_e

    .line 262
    :catch_d
    move-exception v1

    .line 265
    :goto_e
    :try_start_e
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_1c

    .line 266
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 267
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_1c} :catch_1d

    .line 270
    :cond_1c
    goto :goto_1e

    .line 269
    :catch_1d
    move-exception v1

    .line 271
    :goto_1e
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    .line 272
    iput-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    .line 273
    if-eqz v1, :cond_37

    .line 275
    :try_start_24
    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 276
    invoke-virtual {v1}, Landroid/webkit/WebView;->stopLoading()V

    .line 277
    const-string v2, "about:blank"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 278
    invoke-virtual {v1}, Landroid/webkit/WebView;->removeAllViews()V

    .line 279
    invoke-virtual {v1}, Landroid/webkit/WebView;->destroy()V
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_35} :catch_36

    .line 281
    goto :goto_37

    .line 280
    :catch_36
    move-exception v1

    .line 283
    :cond_37
    :goto_37
    iput-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    .line 284
    iput-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->wm:Landroid/view/WindowManager;

    .line 285
    iput-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 286
    iput-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->winView:Landroid/view/View;

    .line 287
    return-void
.end method

.method public evalJsPublic(Ljava/lang/String;)V
    .registers 2

    :try_start_0
    invoke-direct {p0, p1}, Lcom/nbasdws/zjsj/PetBall;->evalJs(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method

.method public isFlinging()Z
    .registers 2

    iget-boolean v0, p0, Lcom/nbasdws/zjsj/PetBall;->flinging:Z

    return v0
.end method

.method public moveWant(II)V
    .registers 14

    move v0, p1

    move v1, p2

    invoke-virtual {p0}, Lcom/nbasdws/zjsj/PetBall;->winState()[I

    move-result-object v6

    const/4 v7, 0x1

    aget v2, v6, v7

    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->parentH()I

    move-result v3

    const/4 v7, 0x0

    aget v4, v6, v7

    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->rect()[I

    move-result-object v5

    invoke-static/range {v0 .. v5}, Lcom/nbasdws/zjsj/PetGeom;->bounds4(IIIII[I)[I

    move-result-object v6

    iget-object v7, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v7, :cond_32

    const/4 v8, 0x0

    aget v8, v6, v8

    iput v8, v7, Landroid/view/WindowManager$LayoutParams;->x:I

    const/4 v8, 0x1

    aget v8, v6, v8

    iput v8, v7, Landroid/view/WindowManager$LayoutParams;->y:I

    const/4 v8, 0x2

    aget v8, v6, v8

    const/4 v9, 0x3

    aget v9, v6, v9

    invoke-static {v8, v9}, Lcom/nbasdws/zjsj/PetGeom;->setShift(II)V

    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetBall;->pushWindow()V

    :cond_32
    return-void
.end method

.method public postFrame()V
    .registers 6

    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nbasdws/zjsj/PetBall;->flingStep:Ljava/lang/Runnable;

    if-eqz v0, :cond_d

    if-eqz v1, :cond_d

    const-wide/16 v2, 0x10

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_d
    return-void
.end method

.method public resize(I)V
    .registers 5

    .line 225
    iget-boolean v0, p0, Lcom/nbasdws/zjsj/PetBall;->dead:Z

    if-eqz v0, :cond_5

    .line 226
    return-void

    .line 229
    :cond_5
    const/16 v0, 0x50

    const/16 v1, 0x140

    :try_start_9
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->ctx:Landroid/content/Context;

    .line 230
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    .line 229
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 231
    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    .line 233
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    if-eqz p1, :cond_43

    .line 234
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 235
    if-eqz p1, :cond_43

    .line 236
    iget v0, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 237
    iget v0, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 238
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    :cond_43
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_6b

    .line 242
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 243
    if-eqz p1, :cond_5d

    .line 244
    iget v0, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 245
    iget v0, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 246
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6b

    .line 248
    :cond_5d
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall;->root:Landroid/widget/FrameLayout;

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    iget v1, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    iget v2, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    :cond_6b
    :goto_6b
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetBall;->clamp()V

    .line 252
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetBall;->pushWindow()V
    :try_end_71
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_71} :catch_72

    .line 254
    goto :goto_73

    .line 253
    :catch_72
    move-exception p1

    .line 255
    :goto_73
    iget v0, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    invoke-static {v0}, Lcom/nbasdws/zjsj/PetGeom;->setSize(I)V

    return-void
.end method

.method public setFling(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/nbasdws/zjsj/PetBall;->flinging:Z

    return-void
.end method

.method public setVel(FF)V
    .registers 5

    iput p1, p0, Lcom/nbasdws/zjsj/PetBall;->vx:F

    iput p2, p0, Lcom/nbasdws/zjsj/PetBall;->vy:F

    return-void
.end method

.method public vel()[F
    .registers 5

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    iget v2, p0, Lcom/nbasdws/zjsj/PetBall;->vx:F

    aput v2, v0, v1

    const/4 v1, 0x1

    iget v2, p0, Lcom/nbasdws/zjsj/PetBall;->vy:F

    aput v2, v0, v1

    return-object v0
.end method

.method public winState()[I
    .registers 7

    const/4 v0, 0x5

    new-array v0, v0, [I

    const/4 v1, 0x0

    iget v2, p0, Lcom/nbasdws/zjsj/PetBall;->sizePx:I

    aput v2, v0, v1

    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetBall;->windowSize()[I

    move-result-object v2

    const/4 v1, 0x1

    const/4 v3, 0x0

    aget v3, v2, v3

    aput v3, v0, v1

    const/4 v1, 0x2

    const/4 v3, 0x1

    aget v3, v2, v3

    aput v3, v0, v1

    iget-object v4, p0, Lcom/nbasdws/zjsj/PetBall;->lp:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x3

    const/4 v3, 0x0

    if-eqz v4, :cond_20

    iget v3, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    :cond_20
    aput v3, v0, v1

    const/4 v1, 0x4

    const/4 v3, 0x0

    if-eqz v4, :cond_28

    iget v3, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    :cond_28
    aput v3, v0, v1

    return-object v0
.end method
