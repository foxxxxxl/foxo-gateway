.class Lcom/nbasdws/zjsj/GatewayService$1;
.super Ljava/lang/Object;
.source "GatewayService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/GatewayService;->showOverlay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nbasdws/zjsj/GatewayService;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService;)V
    .registers 2

    .prologue
    .line 283
    iput-object p1, p0, Lcom/nbasdws/zjsj/GatewayService$1;->this$0:Lcom/nbasdws/zjsj/GatewayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 286
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$1;->this$0:Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v0}, Lcom/nbasdws/zjsj/GatewayService;->toggleBall()V

    .line 287
    return-void
.end method
