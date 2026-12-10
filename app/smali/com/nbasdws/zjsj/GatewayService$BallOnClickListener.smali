.class final Lcom/nbasdws/zjsj/GatewayService$BallOnClickListener;
.super Ljava/lang/Object;
.source "GatewayService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nbasdws/zjsj/GatewayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BallOnClickListener"
.end annotation


# instance fields
.field private final self:Lcom/nbasdws/zjsj/GatewayService;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService;)V
    .registers 2

    .prologue
    .line 439
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 440
    iput-object p1, p0, Lcom/nbasdws/zjsj/GatewayService$BallOnClickListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    .line 441
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .prologue
    const-wide/16 v4, 0x320

    .line 445
    const/4 v0, 0x0

    sput-boolean v0, Lcom/nbasdws/zjsj/GatewayService;->running:Z

    .line 446
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$BallOnClickListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v0}, Lcom/nbasdws/zjsj/GatewayService;->refreshBallLook()V

    .line 447
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallOnClickListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    const-class v2, Lcom/nbasdws/zjsj/GatewayService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 448
    const-string v1, "com.nbasdws.zjsj.START"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 449
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService$BallOnClickListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v1, v0}, Lcom/nbasdws/zjsj/GatewayService;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 450
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$BallOnClickListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/nbasdws/zjsj/GatewayService;->access$700(Lcom/nbasdws/zjsj/GatewayService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/nbasdws/zjsj/GatewayService$BallRefresh;

    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService$BallOnClickListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    invoke-direct {v1, v2, v4, v5}, Lcom/nbasdws/zjsj/GatewayService$BallRefresh;-><init>(Lcom/nbasdws/zjsj/GatewayService;J)V

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 451
    return-void
.end method
