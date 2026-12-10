.class final Lcom/nbasdws/zjsj/GatewayService$AcceptorThread;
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
    name = "AcceptorThread"
.end annotation


# instance fields
.field private final self:Lcom/nbasdws/zjsj/GatewayService;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService;)V
    .registers 2

    .prologue
    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    iput-object p1, p0, Lcom/nbasdws/zjsj/GatewayService$AcceptorThread;->self:Lcom/nbasdws/zjsj/GatewayService;

    .line 169
    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 173
    const/4 v1, 0x0

    .line 175
    :try_start_1
    new-instance v0, Ljava/net/ServerSocket;

    sget v2, Lcom/nbasdws/zjsj/GatewayService;->port:I

    const/16 v3, 0x32

    const-string v4, "0.0.0.0"

    invoke-static {v4}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v4

    invoke-direct {v0, v2, v3, v4}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_10} :catch_46

    .line 176
    :try_start_10
    # setter for: Lcom/nbasdws/zjsj/GatewayService;->server:Ljava/net/ServerSocket;
    invoke-static {v0}, Lcom/nbasdws/zjsj/GatewayService;->access$002(Ljava/net/ServerSocket;)Ljava/net/ServerSocket;

    .line 177
    const/4 v1, 0x1

    sput-boolean v1, Lcom/nbasdws/zjsj/GatewayService;->running:Z

    .line 178
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService$AcceptorThread;->self:Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v1}, Lcom/nbasdws/zjsj/GatewayService;->notifyState()V

    .line 179
    :goto_1b
    invoke-virtual {v0}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_45

    .line 180
    # getter for: Lcom/nbasdws/zjsj/GatewayService;->workers:Ljava/util/concurrent/ExecutorService;
    invoke-static {}, Lcom/nbasdws/zjsj/GatewayService;->access$100()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lcom/nbasdws/zjsj/GatewayService$ClientHandler;

    iget-object v3, p0, Lcom/nbasdws/zjsj/GatewayService$AcceptorThread;->self:Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/nbasdws/zjsj/GatewayService$ClientHandler;-><init>(Lcom/nbasdws/zjsj/GatewayService;Ljava/net/Socket;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_33} :catch_34

    goto :goto_1b

    .line 182
    :catch_34
    move-exception v1

    .line 183
    :goto_35
    if-eqz v0, :cond_3d

    # getter for: Lcom/nbasdws/zjsj/GatewayService;->server:Ljava/net/ServerSocket;
    invoke-static {}, Lcom/nbasdws/zjsj/GatewayService;->access$000()Ljava/net/ServerSocket;

    move-result-object v1

    if-ne v1, v0, :cond_45

    .line 184
    :cond_3d
    const/4 v0, 0x0

    sput-boolean v0, Lcom/nbasdws/zjsj/GatewayService;->running:Z

    .line 185
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService$AcceptorThread;->self:Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v0}, Lcom/nbasdws/zjsj/GatewayService;->notifyState()V

    .line 188
    :cond_45
    return-void

    .line 182
    :catch_46
    move-exception v0

    move-object v0, v1

    goto :goto_35
.end method
