.class final Lcom/nbasdws/zjsj/GatewayService$WebStateUpdater;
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
    name = "WebStateUpdater"
.end annotation


# instance fields
.field private final r:Z

.field private final self:Lcom/nbasdws/zjsj/GatewayService;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService;Z)V
    .registers 3

    .prologue
    .line 374
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 375
    iput-object p1, p0, Lcom/nbasdws/zjsj/GatewayService$WebStateUpdater;->self:Lcom/nbasdws/zjsj/GatewayService;

    .line 376
    iput-boolean p2, p0, Lcom/nbasdws/zjsj/GatewayService$WebStateUpdater;->r:Z

    .line 377
    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 381
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$WebStateUpdater;->self:Lcom/nbasdws/zjsj/GatewayService;

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->webRef:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/nbasdws/zjsj/GatewayService;->access$200(Lcom/nbasdws/zjsj/GatewayService;)Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.__gwState&&window.__gwState("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/nbasdws/zjsj/GatewayService$WebStateUpdater;->r:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/nbasdws/zjsj/GatewayService;->port:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 382
    return-void
.end method
