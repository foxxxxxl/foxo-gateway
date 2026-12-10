.class Lcom/nbasdws/zjsj/WebLogin$3;
.super Ljava/lang/Object;
.source "WebLogin.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/WebLogin;->openInternal(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 244
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 247
    # invokes: Lcom/nbasdws/zjsj/WebLogin;->closeInternal()V
    invoke-static {}, Lcom/nbasdws/zjsj/WebLogin;->access$100()V

    .line 248
    const-string v0, "{\"type\":\"close\"}"

    invoke-static {v0}, Lcom/nbasdws/zjsj/WebLogin;->deliver(Ljava/lang/String;)V

    .line 249
    return-void
.end method
