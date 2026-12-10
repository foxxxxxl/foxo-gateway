.class final Lcom/nbasdws/zjsj/GatewayService$BallTicker;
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
    name = "BallTicker"
.end annotation


# instance fields
.field private final self:Lcom/nbasdws/zjsj/GatewayService;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService;)V
    .registers 2

    .prologue
    .line 499
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 500
    iput-object p1, p0, Lcom/nbasdws/zjsj/GatewayService$BallTicker;->self:Lcom/nbasdws/zjsj/GatewayService;

    .line 501
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 505
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$BallTicker;->self:Lcom/nbasdws/zjsj/GatewayService;

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lcom/nbasdws/zjsj/GatewayService;->access$500(Lcom/nbasdws/zjsj/GatewayService;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-nez v0, :cond_9

    .line 510
    :goto_8
    return-void

    .line 508
    :cond_9
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$BallTicker;->self:Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v0}, Lcom/nbasdws/zjsj/GatewayService;->refreshBallLook()V

    .line 509
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$BallTicker;->self:Lcom/nbasdws/zjsj/GatewayService;

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/nbasdws/zjsj/GatewayService;->access$700(Lcom/nbasdws/zjsj/GatewayService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_8
.end method
