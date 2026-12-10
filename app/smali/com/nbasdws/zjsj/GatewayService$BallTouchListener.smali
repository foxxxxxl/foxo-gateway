.class final Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;
.super Ljava/lang/Object;
.source "GatewayService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nbasdws/zjsj/GatewayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BallTouchListener"
.end annotation


# instance fields
.field downAt:J

.field downX:F

.field downY:F

.field initX:I

.field initY:I

.field private final lp:Landroid/view/WindowManager$LayoutParams;

.field private final self:Lcom/nbasdws/zjsj/GatewayService;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService;Landroid/view/WindowManager$LayoutParams;)V
    .registers 3

    .prologue
    .line 399
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 400
    iput-object p1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    .line 401
    iput-object p2, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 402
    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 9

    .prologue
    const/4 v0, 0x1

    .line 406
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 407
    if-nez v1, :cond_26

    .line 408
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->downX:F

    .line 409
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iput v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->downY:F

    .line 410
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->initX:I

    .line 411
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->initY:I

    .line 412
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->downAt:J

    .line 432
    :cond_25
    :goto_25
    return v0

    .line 415
    :cond_26
    if-ne v1, v0, :cond_56

    iget v2, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->initX:I

    iget-object v3, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    sub-int/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    iget v4, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->initY:I

    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    add-int/2addr v2, v3

    const/16 v3, 0xc

    if-le v2, v3, :cond_9f

    .line 416
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->downAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x15e

    cmp-long v1, v2, v4

    if-gez v1, :cond_25

    .line 417
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v1}, Lcom/nbasdws/zjsj/GatewayService;->toggleBall()V

    goto :goto_25

    .line 421
    :cond_56
    const/4 v2, 0x2

    if-eq v1, v2, :cond_5b

    .line 422
    const/4 v0, 0x0

    goto :goto_25

    .line 424
    :cond_5b
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->initX:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    iget v4, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->downX:F

    sub-float/2addr v3, v4

    float-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 425
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->initY:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iget v4, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->downY:F

    sub-float/2addr v3, v4

    float-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 426
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    # setter for: Lcom/nbasdws/zjsj/GatewayService;->ballX:I
    invoke-static {v1, v2}, Lcom/nbasdws/zjsj/GatewayService;->access$302(Lcom/nbasdws/zjsj/GatewayService;I)I

    .line 427
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    # setter for: Lcom/nbasdws/zjsj/GatewayService;->ballY:I
    invoke-static {v1, v2}, Lcom/nbasdws/zjsj/GatewayService;->access$402(Lcom/nbasdws/zjsj/GatewayService;I)I

    .line 429
    :try_start_8b
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->wm:Landroid/view/WindowManager;
    invoke-static {v1}, Lcom/nbasdws/zjsj/GatewayService;->access$600(Lcom/nbasdws/zjsj/GatewayService;)Landroid/view/WindowManager;

    move-result-object v1

    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;
    invoke-static {v2}, Lcom/nbasdws/zjsj/GatewayService;->access$500(Lcom/nbasdws/zjsj/GatewayService;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, v2, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_9c
    .catch Ljava/lang/Throwable; {:try_start_8b .. :try_end_9c} :catch_9d

    goto :goto_25

    .line 430
    :catch_9d
    move-exception v1

    goto :goto_25

    :cond_9f
    new-instance v2, Lcom/nbasdws/zjsj/GatewayService$Fall;

    iget-object v3, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    iget-object v4, p0, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v2, v3, v4}, Lcom/nbasdws/zjsj/GatewayService$Fall;-><init>(Lcom/nbasdws/zjsj/GatewayService;Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {v2}, Lcom/nbasdws/zjsj/GatewayService$Fall;->start()V

    goto/16 :goto_25
.end method
