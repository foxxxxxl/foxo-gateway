.class final Lcom/nbasdws/zjsj/GatewayService$StateUpdater;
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
    name = "StateUpdater"
.end annotation


# instance fields
.field private final r:Z

.field private final self:Lcom/nbasdws/zjsj/GatewayService;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService;Z)V
    .registers 3

    .prologue
    .line 356
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 357
    iput-object p1, p0, Lcom/nbasdws/zjsj/GatewayService$StateUpdater;->self:Lcom/nbasdws/zjsj/GatewayService;

    .line 358
    iput-boolean p2, p0, Lcom/nbasdws/zjsj/GatewayService$StateUpdater;->r:Z

    .line 359
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 363
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$StateUpdater;->self:Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v0}, Lcom/nbasdws/zjsj/GatewayService;->refreshBallLook()V

    .line 364
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$StateUpdater;->self:Lcom/nbasdws/zjsj/GatewayService;

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->webRef:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/nbasdws/zjsj/GatewayService;->access$200(Lcom/nbasdws/zjsj/GatewayService;)Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 365
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$StateUpdater;->self:Lcom/nbasdws/zjsj/GatewayService;

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->webRef:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/nbasdws/zjsj/GatewayService;->access$200(Lcom/nbasdws/zjsj/GatewayService;)Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Lcom/nbasdws/zjsj/GatewayService$WebStateUpdater;

    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService$StateUpdater;->self:Lcom/nbasdws/zjsj/GatewayService;

    iget-boolean v3, p0, Lcom/nbasdws/zjsj/GatewayService$StateUpdater;->r:Z

    invoke-direct {v1, v2, v3}, Lcom/nbasdws/zjsj/GatewayService$WebStateUpdater;-><init>(Lcom/nbasdws/zjsj/GatewayService;Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    .line 367
    :cond_1f
    return-void
.end method
