.class final Lcom/nbasdws/zjsj/GatewayService$BallRefresh;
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
    name = "BallRefresh"
.end annotation


# instance fields
.field private final self:Lcom/nbasdws/zjsj/GatewayService;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService;J)V
    .registers 4

    .prologue
    .line 516
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 517
    iput-object p1, p0, Lcom/nbasdws/zjsj/GatewayService$BallRefresh;->self:Lcom/nbasdws/zjsj/GatewayService;

    .line 518
    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 522
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$BallRefresh;->self:Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v0}, Lcom/nbasdws/zjsj/GatewayService;->refreshBallLook()V

    .line 523
    return-void
.end method
