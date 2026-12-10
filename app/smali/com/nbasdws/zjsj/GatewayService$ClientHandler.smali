.class final Lcom/nbasdws/zjsj/GatewayService$ClientHandler;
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
    name = "ClientHandler"
.end annotation


# instance fields
.field private final client:Ljava/net/Socket;

.field private final self:Lcom/nbasdws/zjsj/GatewayService;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService;Ljava/net/Socket;)V
    .registers 3

    .prologue
    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 196
    iput-object p1, p0, Lcom/nbasdws/zjsj/GatewayService$ClientHandler;->self:Lcom/nbasdws/zjsj/GatewayService;

    .line 197
    iput-object p2, p0, Lcom/nbasdws/zjsj/GatewayService$ClientHandler;->client:Ljava/net/Socket;

    .line 198
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 202
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$ClientHandler;->self:Lcom/nbasdws/zjsj/GatewayService;

    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService$ClientHandler;->client:Ljava/net/Socket;

    invoke-virtual {v0, v1}, Lcom/nbasdws/zjsj/GatewayService;->handle(Ljava/net/Socket;)V

    .line 203
    return-void
.end method
