.class final Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener;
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
    name = "BallCloseClickListener"
.end annotation


# instance fields
.field private final self:Lcom/nbasdws/zjsj/GatewayService;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService;)V
    .registers 2

    .prologue
    .line 473
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 474
    iput-object p1, p0, Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    .line 475
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 479
    const/4 v0, 0x0

    sput-boolean v0, Lcom/nbasdws/zjsj/GatewayService;->overlayOn:Z

    .line 480
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    # invokes: Lcom/nbasdws/zjsj/GatewayService;->hideOverlay()V
    invoke-static {v0}, Lcom/nbasdws/zjsj/GatewayService;->access$800(Lcom/nbasdws/zjsj/GatewayService;)V

    .line 481
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener;->self:Lcom/nbasdws/zjsj/GatewayService;

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->webRef:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/nbasdws/zjsj/GatewayService;->access$200(Lcom/nbasdws/zjsj/GatewayService;)Landroid/webkit/WebView;

    move-result-object v0

    .line 482
    if-eqz v0, :cond_18

    .line 483
    new-instance v1, Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener$1;

    invoke-direct {v1, p0, v0}, Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener$1;-><init>(Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    .line 493
    :cond_18
    return-void
.end method
