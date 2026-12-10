.class Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener$1;
.super Ljava/lang/Object;
.source "GatewayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener;

.field final synthetic val$webView:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener;Landroid/webkit/WebView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 483
    iput-object p1, p0, Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener$1;->this$0:Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener;

    iput-object p2, p0, Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener$1;->val$webView:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 487
    :try_start_0
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener$1;->val$webView:Landroid/webkit/WebView;

    const-string v1, "window.__gwOverlayClosed&&window.__gwOverlayClosed()"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_8} :catch_9

    .line 490
    :goto_8
    return-void

    .line 488
    :catch_9
    move-exception v0

    goto :goto_8
.end method
