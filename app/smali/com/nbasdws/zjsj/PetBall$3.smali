.class Lcom/nbasdws/zjsj/PetBall$3;
.super Landroid/webkit/WebViewClient;
.source "PetBall.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/PetBall;->build(II)Landroid/widget/FrameLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nbasdws/zjsj/PetBall;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/PetBall;)V
    .registers 2

    .line 101
    iput-object p1, p0, Lcom/nbasdws/zjsj/PetBall$3;->this$0:Lcom/nbasdws/zjsj/PetBall;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .registers 3

    .line 104
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall$3;->this$0:Lcom/nbasdws/zjsj/PetBall;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    # invokes: Lcom/nbasdws/zjsj/PetBall;->intercept(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    invoke-static {p1, p2}, Lcom/nbasdws/zjsj/PetBall;->access$200(Lcom/nbasdws/zjsj/PetBall;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .registers 3

    .line 110
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetBall$3;->this$0:Lcom/nbasdws/zjsj/PetBall;

    # invokes: Lcom/nbasdws/zjsj/PetBall;->intercept(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    invoke-static {p1, p2}, Lcom/nbasdws/zjsj/PetBall;->access$200(Lcom/nbasdws/zjsj/PetBall;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method
