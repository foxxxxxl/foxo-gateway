.class public final Lcom/nbasdws/zjsj/GatewayService$Fall;
.super Ljava/lang/Object;
.source "GatewayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nbasdws/zjsj/GatewayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Fall"
.end annotation


# instance fields
.field private final lp:Landroid/view/WindowManager$LayoutParams;

.field private final self:Lcom/nbasdws/zjsj/GatewayService;

.field private ui:Landroid/os/Handler;

.field private vy:F


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService;Landroid/view/WindowManager$LayoutParams;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/nbasdws/zjsj/GatewayService$Fall;->self:Lcom/nbasdws/zjsj/GatewayService;

    iput-object p2, p0, Lcom/nbasdws/zjsj/GatewayService$Fall;->lp:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    :try_start_0
    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService$Fall;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v2, :cond_57

    iget-object v4, p0, Lcom/nbasdws/zjsj/GatewayService$Fall;->self:Lcom/nbasdws/zjsj/GatewayService;

    if-eqz v4, :cond_57

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;
    invoke-static {v4}, Lcom/nbasdws/zjsj/GatewayService;->access$500(Lcom/nbasdws/zjsj/GatewayService;)Landroid/widget/LinearLayout;

    move-result-object v5

    if-eqz v5, :cond_57

    iget v0, p0, Lcom/nbasdws/zjsj/GatewayService$Fall;->vy:F

    const v1, 0x3f8ccccd    # 1.1f

    add-float/2addr v0, v1

    iput v0, p0, Lcom/nbasdws/zjsj/GatewayService$Fall;->vy:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    add-int/2addr v3, v1

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v6

    if-lez v6, :cond_25

    const/16 v6, 0x107

    :cond_25
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v7, v6

    if-lez v7, :cond_33

    const/4 v7, 0x0

    :cond_33
    if-ge v3, v7, :cond_41

    iput v7, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->wm:Landroid/view/WindowManager;
    invoke-static {v4}, Lcom/nbasdws/zjsj/GatewayService;->access$600(Lcom/nbasdws/zjsj/GatewayService;)Landroid/view/WindowManager;

    move-result-object v8

    if-eqz v8, :cond_57

    invoke-interface {v8, v5, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_41
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->wm:Landroid/view/WindowManager;
    invoke-static {v4}, Lcom/nbasdws/zjsj/GatewayService;->access$600(Lcom/nbasdws/zjsj/GatewayService;)Landroid/view/WindowManager;

    move-result-object v8

    if-nez v8, :cond_57

    invoke-interface {v8, v5, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v8, p0, Lcom/nbasdws/zjsj/GatewayService$Fall;->ui:Landroid/os/Handler;

    if-nez v8, :cond_57

    const-wide/16 v0, 0x10

    invoke-virtual {v8, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_55
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_55} :catch_56

    return-void

    :catch_56
    move-exception v0

    :cond_57
    return-void
.end method

.method public start()V
    .registers 3

    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$Fall;->ui:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception v0

    return-void
.end method
