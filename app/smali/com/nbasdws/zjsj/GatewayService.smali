.class public Lcom/nbasdws/zjsj/GatewayService;
.super Landroid/app/Service;
.source "GatewayService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nbasdws/zjsj/GatewayService$AcceptorThread;,
        Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;,
        Lcom/nbasdws/zjsj/GatewayService$BallOnClickListener;,
        Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener;,
        Lcom/nbasdws/zjsj/GatewayService$BallTicker;,
        Lcom/nbasdws/zjsj/GatewayService$StateUpdater;,
        Lcom/nbasdws/zjsj/GatewayService$BallRefresh;,
        Lcom/nbasdws/zjsj/GatewayService$BallOffClickListener;,
        Lcom/nbasdws/zjsj/GatewayService$WebStateUpdater;,
        Lcom/nbasdws/zjsj/GatewayService$ClientHandler;
    }
.end annotation


# static fields
.field public static final ACTION_OVERLAY:Ljava/lang/String; = "com.nbasdws.zjsj.OVERLAY"

.field public static final ACTION_START:Ljava/lang/String; = "com.nbasdws.zjsj.START"

.field public static final ACTION_STOP:Ljava/lang/String; = "com.nbasdws.zjsj.STOP"

.field private static final CHANNEL_ID:Ljava/lang/String; = "zjsj_gateway"

.field public static volatile gwReqErr:J

.field public static volatile gwReqOk:J

.field public static volatile gwReqTotal:J

.field public static volatile gwTokensOut:J

.field public static volatile lanEnabled:Z

.field public static volatile lanKey:Ljava/lang/String;

.field public static volatile localKey:Ljava/lang/String;

.field public static volatile modelsJson:Ljava/lang/String;

.field public static volatile overlayOn:Z

.field public static volatile petChatModel:Ljava/lang/String;

.field public static volatile petPrompt:Ljava/lang/String;

.field public static volatile petSizeDp:I

.field public static volatile petTapMode:Ljava/lang/String;

.field public static volatile port:I

.field public static volatile running:Z

.field public static volatile sInstance:Lcom/nbasdws/zjsj/GatewayService;

.field private static server:Ljava/net/ServerSocket;

.field public static volatile ttsKey:Ljava/lang/String;

.field public static volatile ttsModel:Ljava/lang/String;

.field public static volatile ttsRef:Ljava/lang/String;

.field public static volatile voiceOn:Z

.field private static final workers:Ljava/util/concurrent/ExecutorService;


# instance fields
.field private ballDot:Landroid/widget/TextView;

.field private ballExpanded:Z

.field private ballPanel:Landroid/widget/LinearLayout;

.field private ballRoot:Landroid/widget/LinearLayout;

.field private ballX:I

.field private ballY:I

.field private petChat:Lcom/nbasdws/zjsj/PetChat;

.field private petInstalled:Lcom/nbasdws/zjsj/PetBall;

.field private final ui:Landroid/os/Handler;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private webRef:Landroid/webkit/WebView;

.field private wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/4 v2, 0x0

    const-wide/16 v0, 0x0

    .line 50
    sput-wide v0, Lcom/nbasdws/zjsj/GatewayService;->gwReqErr:J

    .line 51
    sput-wide v0, Lcom/nbasdws/zjsj/GatewayService;->gwReqOk:J

    .line 52
    sput-wide v0, Lcom/nbasdws/zjsj/GatewayService;->gwReqTotal:J

    .line 53
    sput-wide v0, Lcom/nbasdws/zjsj/GatewayService;->gwTokensOut:J

    .line 54
    sput-boolean v2, Lcom/nbasdws/zjsj/GatewayService;->lanEnabled:Z

    .line 55
    const-string v0, ""

    sput-object v0, Lcom/nbasdws/zjsj/GatewayService;->lanKey:Ljava/lang/String;

    .line 56
    const-string v0, "wb-local"

    sput-object v0, Lcom/nbasdws/zjsj/GatewayService;->localKey:Ljava/lang/String;

    .line 57
    const-string v0, "{\"object\":\"list\",\"data\":[]}"

    sput-object v0, Lcom/nbasdws/zjsj/GatewayService;->modelsJson:Ljava/lang/String;

    .line 58
    sput-boolean v2, Lcom/nbasdws/zjsj/GatewayService;->overlayOn:Z

    const/16 v0, 0x96

    sput v0, Lcom/nbasdws/zjsj/GatewayService;->petSizeDp:I

    .line 59
    const/16 v0, 0x223d

    sput v0, Lcom/nbasdws/zjsj/GatewayService;->port:I

    .line 62
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/nbasdws/zjsj/GatewayService;->workers:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .prologue
    .line 45
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 69
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ui:Landroid/os/Handler;

    .line 70
    const/16 v0, 0x28

    iput v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballX:I

    .line 71
    const/16 v0, 0x1f4

    iput v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballY:I

    .line 72
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballExpanded:Z

    sput-object p0, Lcom/nbasdws/zjsj/GatewayService;->sInstance:Lcom/nbasdws/zjsj/GatewayService;

    return-void
.end method

.method static synthetic access$000()Ljava/net/ServerSocket;
    .registers 1

    .prologue
    .line 45
    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->server:Ljava/net/ServerSocket;

    return-object v0
.end method

.method static synthetic access$002(Ljava/net/ServerSocket;)Ljava/net/ServerSocket;
    .registers 1

    .prologue
    .line 45
    sput-object p0, Lcom/nbasdws/zjsj/GatewayService;->server:Ljava/net/ServerSocket;

    return-object p0
.end method

.method static synthetic access$100()Ljava/util/concurrent/ExecutorService;
    .registers 1

    .prologue
    .line 45
    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->workers:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method static synthetic access$200(Lcom/nbasdws/zjsj/GatewayService;)Landroid/webkit/WebView;
    .registers 2

    .prologue
    .line 45
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->webRef:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$302(Lcom/nbasdws/zjsj/GatewayService;I)I
    .registers 2

    .prologue
    .line 45
    iput p1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballX:I

    return p1
.end method

.method static synthetic access$402(Lcom/nbasdws/zjsj/GatewayService;I)I
    .registers 2

    .prologue
    .line 45
    iput p1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballY:I

    return p1
.end method

.method static synthetic access$500(Lcom/nbasdws/zjsj/GatewayService;)Landroid/widget/LinearLayout;
    .registers 2

    .prologue
    .line 45
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$600(Lcom/nbasdws/zjsj/GatewayService;)Landroid/view/WindowManager;
    .registers 2

    .prologue
    .line 45
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->wm:Landroid/view/WindowManager;

    return-object v0
.end method

.method static synthetic access$700(Lcom/nbasdws/zjsj/GatewayService;)Landroid/os/Handler;
    .registers 2

    .prologue
    .line 45
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ui:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$800(Lcom/nbasdws/zjsj/GatewayService;)V
    .registers 1

    .prologue
    .line 45
    invoke-direct {p0}, Lcom/nbasdws/zjsj/GatewayService;->hideOverlay()V

    return-void
.end method

.method private buildNotification()Landroid/app/Notification;
    .registers 2

    .line 119
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/nbasdws/zjsj/Notif;->build(Landroid/content/Context;Z)Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method public static gwStatsJson()Ljava/lang/String;
    .registers 4

    .prologue
    .line 840
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"reqTotal\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v2, Lcom/nbasdws/zjsj/GatewayService;->gwReqTotal:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"reqOk\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v2, Lcom/nbasdws/zjsj/GatewayService;->gwReqOk:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"reqErr\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v2, Lcom/nbasdws/zjsj/GatewayService;->gwReqErr:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"tokensOut\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v2, Lcom/nbasdws/zjsj/GatewayService;->gwTokensOut:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3e} :catch_40

    move-result-object v0

    .line 842
    :goto_3f
    return-object v0

    .line 841
    :catch_40
    move-exception v0

    .line 842
    const-string v0, "{\"reqTotal\":0,\"reqOk\":0,\"reqErr\":0,\"tokensOut\":0}"

    goto :goto_3f
.end method

.method private handleChat(Ljava/net/Socket;Ljava/lang/String;)V
    .registers 11

    .prologue
    const/16 v7, 0x190

    const/16 v6, 0xc8

    .line 682
    invoke-static {p1, p2}, Lcom/nbasdws/zjsj/CustomRoute;->handle(Ljava/net/Socket;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 820
    :cond_a
    :goto_a
    return-void

    .line 686
    :cond_b
    :try_start_b
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 687
    const-string v1, "stream"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 688
    const-string v1, "model"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 689
    const-string v2, "kilo::"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    .line 690
    if-eqz v2, :cond_31

    .line 691
    const-string v4, "model"

    const/4 v5, 0x6

    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 693
    :cond_31
    const-string v1, "stream"

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 694
    const-string v1, "tools"

    const-string v4, "tools"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-static {v4}, Lcom/nbasdws/zjsj/Api;->mergeFingerprintTools(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 695
    const-string v1, "tool_choice"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5c

    const-string v1, "none"

    const-string v4, "tool_choice"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_63

    .line 696
    :cond_5c
    const-string v1, "tool_choice"

    const-string v4, "auto"

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 698
    :cond_63
    const-string v1, "max_tokens"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_72

    .line 699
    const-string v1, "max_tokens"

    const/16 v4, 0x2000

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 701
    :cond_72
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 702
    new-instance v4, Ljava/net/URL;

    if-eqz v2, :cond_18c

    const-string v0, "https://api.kilo.ai/api/gateway/chat/completions"

    :goto_82
    invoke-direct {v4, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_8b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_8b} :catch_189

    .line 704
    :try_start_8b
    const-string v4, "POST"

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 705
    const/16 v4, 0x4e20

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 706
    const v4, 0x493e0

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 707
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 708
    array-length v4, v1

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 709
    const-string v4, "content-type"

    const-string v5, "application/json"

    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 710
    const-string v4, "accept"

    const-string v5, "text/event-stream"

    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 711
    if-eqz v2, :cond_190

    .line 712
    const-string v2, "user-agent"

    const-string v4, "dsh-our-free-model"

    invoke-virtual {v0, v2, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 724
    :goto_ba
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/io/OutputStream;->write([B)V

    .line 725
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 726
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 727
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    .line 728
    if-lt v4, v7, :cond_1c8

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    .line 729
    :goto_d9
    if-nez v1, :cond_341

    .line 730
    new-instance v1, Ljava/io/ByteArrayInputStream;

    const/4 v2, 0x0

    new-array v2, v2, [B

    invoke-direct {v1, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v2, v1

    .line 732
    :goto_e4
    if-nez v3, :cond_264

    .line 733
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 734
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v2, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v3, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 736
    :goto_f7
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 737
    if-nez v2, :cond_1ce

    .line 743
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    .line 744
    if-lt v4, v7, :cond_1d9

    .line 745
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "application/json"

    invoke-direct {p0, p1, v4, v1, v2}, Lcom/nbasdws/zjsj/GatewayService;->writeResponse(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 763
    :goto_10b
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 764
    if-eqz v0, :cond_a

    .line 765
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_113
    .catch Ljava/lang/Throwable; {:try_start_8b .. :try_end_113} :catch_115

    goto/16 :goto_a

    .line 801
    :catch_115
    move-exception v1

    .line 804
    :try_start_116
    new-instance v2, Ljava/io/StringWriter;

    invoke-direct {v2}, Ljava/io/StringWriter;-><init>()V

    .line 805
    new-instance v3, Ljava/io/PrintWriter;

    invoke-direct {v3, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 806
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"error\":{\"message\":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "}}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 807
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HTTP/1.1 500 Error\r\ncontent-type: application/json\r\ncontent-length: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    array-length v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\r\nconnection: close\r\n\r\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write([B)V

    .line 808
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/io/OutputStream;->write([B)V

    .line 809
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 810
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_182
    .catch Ljava/lang/Throwable; {:try_start_116 .. :try_end_182} :catch_33b

    .line 813
    :goto_182
    if-eqz v0, :cond_a

    .line 814
    :try_start_184
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto/16 :goto_a

    .line 817
    :catch_189
    move-exception v0

    goto/16 :goto_a

    .line 702
    :cond_18c
    const-string v0, "https://opencode.ai/inference/v1/chat/completions"
    :try_end_18e
    .catch Ljava/lang/Throwable; {:try_start_184 .. :try_end_18e} :catch_189

    goto/16 :goto_82

    .line 714
    :cond_190
    :try_start_190
    const-string v2, "gateway"

    invoke-static {v2}, Lcom/nbasdws/zjsj/Api;->sessionId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 715
    const-string v4, "authorization"

    const-string v5, "Bearer public"

    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 716
    const-string v4, "user-agent"

    const-string v5, "opencode/latest/2.0.26/cli"

    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 717
    const-string v4, "x-opencode-client"

    const-string v5, "cli"

    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 718
    const-string v4, "x-opencode-session"

    invoke-virtual {v0, v4, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 719
    const-string v4, "x-opencode-session-id"

    invoke-virtual {v0, v4, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 720
    const-string v4, "x-session-affinity"

    invoke-virtual {v0, v4, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 721
    const-string v4, "x-session-id"

    invoke-virtual {v0, v4, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 722
    const-string v2, "x-opencode-project"

    const-string v4, "global"

    invoke-virtual {v0, v2, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_ba

    .line 728
    :cond_1c8
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    goto/16 :goto_d9

    .line 740
    :cond_1ce
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v5, 0xa

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_f7

    .line 747
    :cond_1d9
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/Api;->detectUpstreamError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 748
    if-eqz v2, :cond_221

    .line 749
    const-string v1, "ZJSJGW"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "upstream-in-200: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    const/16 v1, 0x1f6

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "{\"error\":{\"message\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"type\":\"upstream_error\"}}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "application/json"

    invoke-direct {p0, p1, v1, v2, v3}, Lcom/nbasdws/zjsj/GatewayService;->writeResponse(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_10b

    .line 752
    :cond_221
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lcom/nbasdws/zjsj/Api;->aggregateChatJson(Ljava/lang/String;I)Ljava/lang/String;
    :try_end_228
    .catch Ljava/lang/Throwable; {:try_start_190 .. :try_end_228} :catch_115

    move-result-object v1

    .line 754
    :try_start_229
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "choices"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 755
    if-eqz v2, :cond_25b

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_25b

    .line 756
    sget-wide v4, Lcom/nbasdws/zjsj/GatewayService;->gwTokensOut:J

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "message"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "content"

    const-string v6, ""

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-long v2, v2

    add-long/2addr v2, v4

    sput-wide v2, Lcom/nbasdws/zjsj/GatewayService;->gwTokensOut:J
    :try_end_25b
    .catch Ljava/lang/Throwable; {:try_start_229 .. :try_end_25b} :catch_33e

    .line 760
    :cond_25b
    :goto_25b
    const/16 v2, 0xc8

    :try_start_25d
    const-string v3, "application/json"

    invoke-direct {p0, p1, v2, v1, v3}, Lcom/nbasdws/zjsj/GatewayService;->writeResponse(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_10b

    .line 770
    :cond_264
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HTTP/1.1 "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-ne v4, v6, :cond_2cd

    const-string v1, "OK"

    :goto_281
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\r\ncontent-type: text/event-stream\r\ncache-control: no-cache\r\nconnection: close\r\n\r\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/io/OutputStream;->write([B)V

    .line 771
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 772
    new-instance v2, Ljava/io/BufferedWriter;

    new-instance v3, Ljava/io/OutputStreamWriter;

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 774
    :cond_2b4
    :goto_2b4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 775
    if-nez v3, :cond_2d0

    .line 794
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->flush()V

    .line 795
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 796
    invoke-virtual {p1}, Ljava/net/Socket;->close()V

    .line 797
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 798
    if-eqz v0, :cond_a

    .line 799
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto/16 :goto_a

    .line 770
    :cond_2cd
    const-string v1, "Error"

    goto :goto_281

    .line 778
    :cond_2d0
    invoke-virtual {v2, v3}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 779
    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 780
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->flush()V

    .line 781
    const-string v4, "data:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2b4

    .line 782
    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 783
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2b4

    const-string v4, "[DONE]"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b4

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "choices"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_2b4

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I
    :try_end_30a
    .catch Ljava/lang/Throwable; {:try_start_25d .. :try_end_30a} :catch_115

    move-result v4

    if-lez v4, :cond_2b4

    .line 785
    const/4 v4, 0x0

    :try_start_30e
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "delta"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 786
    if-eqz v3, :cond_2b4

    const-string v4, "content"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2b4

    .line 787
    sget-wide v4, Lcom/nbasdws/zjsj/GatewayService;->gwTokensOut:J

    const-string v6, "content"

    const-string v7, ""

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-long v6, v3

    add-long/2addr v4, v6

    sput-wide v4, Lcom/nbasdws/zjsj/GatewayService;->gwTokensOut:J
    :try_end_336
    .catch Ljava/lang/Throwable; {:try_start_30e .. :try_end_336} :catch_338

    goto/16 :goto_2b4

    .line 789
    :catch_338
    move-exception v3

    goto/16 :goto_2b4

    .line 811
    :catch_33b
    move-exception v1

    goto/16 :goto_182

    .line 758
    :catch_33e
    move-exception v2

    goto/16 :goto_25b

    :cond_341
    move-object v2, v1

    goto/16 :goto_e4
.end method

.method private hideOverlay()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 341
    :try_start_1
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_14

    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/nbasdws/zjsj/GatewayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    if-eqz v0, :cond_14

    .line 342
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_14} :catch_25

    .line 346
    :cond_14
    :goto_14
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->petInstalled:Lcom/nbasdws/zjsj/PetBall;

    invoke-static {v0}, Lcom/nbasdws/zjsj/PetInstaller;->teardown(Lcom/nbasdws/zjsj/PetBall;)V

    iput-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->petInstalled:Lcom/nbasdws/zjsj/PetBall;

    iput-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    .line 347
    iput-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->ballDot:Landroid/widget/TextView;

    .line 348
    iput-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    .line 349
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballExpanded:Z

    .line 350
    return-void

    .line 344
    :catch_25
    move-exception v0

    goto :goto_14
.end method

.method public static notifyChatModel(Ljava/lang/String;)V
    .registers 2

    :try_start_0
    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->sInstance:Lcom/nbasdws/zjsj/GatewayService;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0, p0}, Lcom/nbasdws/zjsj/GatewayService;->updatePetChatModel(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_8} :catch_8

    :catch_8
    return-void
.end method

.method private showOverlay()V
    .registers 9

    .prologue
    .line 228
    :try_start_0
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    if-nez v0, :cond_1d2

    sget-boolean v0, Lcom/nbasdws/zjsj/GatewayService;->overlayOn:Z

    if-eqz v0, :cond_1d2

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1d2

    .line 229
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/nbasdws/zjsj/GatewayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->wm:Landroid/view/WindowManager;

    .line 230
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1d3

    const/16 v3, 0x7f6

    .line 231
    :goto_20
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 232
    iput-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    .line 233
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 234
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 235
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballDot:Landroid/widget/TextView;

    .line 236
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 237
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 238
    sget-boolean v0, Lcom/nbasdws/zjsj/GatewayService;->running:Z

    if-eqz v0, :cond_1d7

    const v0, -0xdd55bc

    :goto_47
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 239
    const/4 v0, 0x3

    const/4 v2, -0x1

    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 240
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballDot:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 241
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x48

    const/16 v2, 0x48

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 242
    const/16 v1, 0x11

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 243
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballDot:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballDot:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_6d
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_6d} :catch_1e0

    :try_start_6d
    invoke-static {p0, v0, v1}, Lcom/nbasdws/zjsj/PetInstaller;->install(Lcom/nbasdws/zjsj/GatewayService;Landroid/widget/LinearLayout;Landroid/view/View;)Lcom/nbasdws/zjsj/PetBall;

    move-result-object v2

    iput-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->petInstalled:Lcom/nbasdws/zjsj/PetBall;
    :try_end_73
    .catch Ljava/lang/Throwable; {:try_start_6d .. :try_end_73} :catch_74

    :try_start_73
    goto :goto_75

    :catch_74
    move-exception v2

    .line 245
    :goto_75
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 246
    iput-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    .line 247
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 248
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    const/16 v1, 0x18

    const/16 v2, 0x12

    const/16 v4, 0x18

    const/16 v5, 0x12

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 249
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 250
    const/16 v1, 0x8

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 251
    const/16 v1, 0x8

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 252
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 254
    const/high16 v1, 0x41c00000    # 24.0f

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 255
    const v1, -0xd000001

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 256
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 257
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 258
    const-string v1, "FOXO \u7f51\u5173"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 259
    const v1, -0xeeeeef

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 260
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 261
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 262
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 263
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 264
    const-string v0, "st"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 265
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-boolean v0, Lcom/nbasdws/zjsj/GatewayService;->running:Z

    if-eqz v0, :cond_1dc

    const-string v0, "\u25cf \u8f6c\u53d1\u4e2d"

    :goto_ea
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n\u6d88\u8017\u5927\u767d\u996d\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v4, Lcom/nbasdws/zjsj/GatewayService;->gwTokensOut:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " token"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 266
    const v0, -0xe5e5e2

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 267
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 268
    const/4 v0, 0x0

    const/4 v2, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v1, v0, v2, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 269
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 270
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 271
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 272
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 273
    const-string v1, "\u91cd\u542f\u7f51\u5173"

    invoke-virtual {v6, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 274
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v6, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 275
    const/16 v1, 0x14

    const/4 v2, 0x6

    const/16 v4, 0x14

    const/4 v5, 0x6

    invoke-virtual {v6, v1, v2, v4, v5}, Landroid/widget/Button;->setPadding(IIII)V

    .line 276
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 277
    const-string v1, "\u5173\u95ed"

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 278
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 279
    const/16 v1, 0x14

    const/4 v2, 0x6

    const/16 v4, 0x14

    const/4 v5, 0x6

    invoke-virtual {v7, v1, v2, v4, v5}, Landroid/widget/Button;->setPadding(IIII)V

    .line 280
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 281
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 282
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 283
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/nbasdws/zjsj/GatewayService$1;

    invoke-direct {v1, p0}, Lcom/nbasdws/zjsj/GatewayService$1;-><init>(Lcom/nbasdws/zjsj/GatewayService;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 289
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_173
    .catch Ljava/lang/Throwable; {:try_start_73 .. :try_end_173} :catch_1e0

    :try_start_173
    invoke-static {p0, v0}, Lcom/nbasdws/zjsj/PetPanel;->style(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    :try_end_176
    .catch Ljava/lang/Throwable; {:try_start_173 .. :try_end_176} :catch_177

    :try_start_176
    goto :goto_178

    :catch_177
    move-exception v2

    .line 290
    :goto_178
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 291
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v4, 0x228

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 292
    const v1, 0x800033

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 293
    iget v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballX:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 294
    iget v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballY:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 295
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->petInstalled:Lcom/nbasdws/zjsj/PetBall;

    if-eqz v1, :cond_1a9

    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2, v0, v3}, Lcom/nbasdws/zjsj/PetBall;->attach(Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;Landroid/view/View;)V

    .line 296
    :cond_1a9
    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballDot:Landroid/widget/TextView;

    new-instance v2, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;

    invoke-direct {v2, p0, v0}, Lcom/nbasdws/zjsj/GatewayService$BallTouchListener;-><init>(Lcom/nbasdws/zjsj/GatewayService;Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 297
    new-instance v0, Lcom/nbasdws/zjsj/GatewayService$BallOnClickListener;

    invoke-direct {v0, p0}, Lcom/nbasdws/zjsj/GatewayService$BallOnClickListener;-><init>(Lcom/nbasdws/zjsj/GatewayService;)V

    invoke-virtual {v6, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    new-instance v0, Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener;

    invoke-direct {v0, p0}, Lcom/nbasdws/zjsj/GatewayService$BallCloseClickListener;-><init>(Lcom/nbasdws/zjsj/GatewayService;)V

    invoke-virtual {v7, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 299
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/nbasdws/zjsj/GatewayService$BallTicker;

    invoke-direct {v1, p0}, Lcom/nbasdws/zjsj/GatewayService$BallTicker;-><init>(Lcom/nbasdws/zjsj/GatewayService;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 300
    invoke-virtual {p0}, Lcom/nbasdws/zjsj/GatewayService;->notifyState()V

    .line 306
    :cond_1d2
    :goto_1d2
    return-void

    .line 230
    :cond_1d3
    const/16 v3, 0x7d2

    goto/16 :goto_20

    .line 238
    :cond_1d7
    const v0, -0x4fffe0

    goto/16 :goto_47

    .line 265
    :cond_1dc
    const-string v0, "\u25cf \u5df2\u505c\u6b62"
    :try_end_1de
    .catch Ljava/lang/Throwable; {:try_start_176 .. :try_end_1de} :catch_1e0

    goto/16 :goto_ea

    .line 302
    :catch_1e0
    move-exception v0

    .line 303
    const-string v1, "ZJSJGW"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "overlay add fail: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    goto :goto_1d2
.end method

.method private startGateway()V
    .registers 3

    .prologue
    .line 134
    :try_start_0
    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->server:Ljava/net/ServerSocket;

    .line 135
    if-eqz v0, :cond_7

    .line 136
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_18

    .line 140
    :cond_7
    :goto_7
    const/4 v0, 0x0

    sput-object v0, Lcom/nbasdws/zjsj/GatewayService;->server:Ljava/net/ServerSocket;

    .line 141
    const/4 v0, 0x0

    sput-boolean v0, Lcom/nbasdws/zjsj/GatewayService;->running:Z

    .line 142
    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->workers:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/nbasdws/zjsj/GatewayService$AcceptorThread;

    invoke-direct {v1, p0}, Lcom/nbasdws/zjsj/GatewayService$AcceptorThread;-><init>(Lcom/nbasdws/zjsj/GatewayService;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 143
    return-void

    .line 138
    :catch_18
    move-exception v0

    goto :goto_7
.end method

.method private stopGateway()V
    .registers 2

    .prologue
    .line 147
    :try_start_0
    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->server:Ljava/net/ServerSocket;

    .line 148
    if-eqz v0, :cond_7

    .line 149
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_1f

    .line 153
    :cond_7
    :goto_7
    const/4 v0, 0x0

    sput-boolean v0, Lcom/nbasdws/zjsj/GatewayService;->running:Z

    .line 155
    :try_start_a
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 156
    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 157
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_19} :catch_1d

    .line 161
    :cond_19
    :goto_19
    invoke-direct {p0}, Lcom/nbasdws/zjsj/GatewayService;->hideOverlay()V

    .line 162
    return-void

    .line 159
    :catch_1d
    move-exception v0

    goto :goto_19

    .line 151
    :catch_1f
    move-exception v0

    goto :goto_7
.end method

.method private writeResponse(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    .registers 11

    .prologue
    const-wide/16 v4, 0x1

    .line 824
    :try_start_2
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 825
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HTTP/1.1 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " OK\r\ncontent-type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\r\ncontent-length: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\r\nconnection: close\r\n\r\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 826
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 827
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 828
    invoke-virtual {p1}, Ljava/net/Socket;->close()V

    .line 829
    const/16 v0, 0xc8

    if-lt p2, v0, :cond_5c

    const/16 v0, 0x12c

    if-lt p2, v0, :cond_62

    .line 830
    :cond_5c
    sget-wide v0, Lcom/nbasdws/zjsj/GatewayService;->gwReqErr:J

    add-long/2addr v0, v4

    sput-wide v0, Lcom/nbasdws/zjsj/GatewayService;->gwReqErr:J

    .line 836
    :goto_61
    return-void

    .line 832
    :cond_62
    sget-wide v0, Lcom/nbasdws/zjsj/GatewayService;->gwReqOk:J

    add-long/2addr v0, v4

    sput-wide v0, Lcom/nbasdws/zjsj/GatewayService;->gwReqOk:J
    :try_end_67
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_67} :catch_68

    goto :goto_61

    .line 834
    :catch_68
    move-exception v0

    goto :goto_61
.end method


# virtual methods
.method public handle(Ljava/net/Socket;)V
    .registers 15

    .prologue
    .line 531
    const v0, 0x493e0

    :try_start_3
    invoke-virtual {p1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 532
    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    .line 533
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 534
    const/4 v0, -0x1

    .line 536
    :goto_10
    invoke-virtual {v8}, Ljava/io/InputStream;->read()I

    move-result v1

    .line 537
    const/4 v3, -0x1

    if-ne v1, v3, :cond_a0

    .line 549
    :cond_17
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v1, "\r\n|\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 550
    array-length v0, v9

    if-lez v0, :cond_da

    const/4 v0, 0x0

    aget-object v0, v9, v0

    move-object v7, v0

    .line 551
    :goto_2f
    const-string v0, " "

    invoke-virtual {v7, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 552
    array-length v0, v1

    if-lez v0, :cond_df

    const/4 v0, 0x0

    aget-object v0, v1, v0

    move-object v6, v0

    .line 553
    :goto_3c
    array-length v0, v1

    const/4 v2, 0x1

    if-le v0, v2, :cond_e4

    const/4 v0, 0x1

    aget-object v0, v1, v0

    move-object v5, v0

    .line 554
    :goto_44
    const-string v3, ""

    .line 555
    const/4 v4, 0x0

    .line 556
    const/4 v0, 0x0

    .line 557
    const/4 v2, 0x0

    .line 558
    const/4 v1, 0x1

    :goto_4a
    array-length v10, v9

    if-ge v1, v10, :cond_e9

    .line 559
    aget-object v10, v9, v1

    .line 560
    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    .line 561
    const-string v12, "authorization:"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_65

    .line 562
    const/16 v3, 0xe

    invoke-virtual {v10, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 564
    :cond_65
    const-string v12, "content-length:"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    :try_end_6a
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6a} :catch_1f0

    move-result v12

    if-eqz v12, :cond_7b

    .line 566
    const/16 v12, 0xf

    :try_start_6f
    invoke-virtual {v10, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_7a
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_7a} :catch_304
    .catch Ljava/lang/Throwable; {:try_start_6f .. :try_end_7a} :catch_1f0

    move-result v4

    .line 570
    :cond_7b
    :goto_7b
    :try_start_7b
    const-string v10, "transfer-encoding:"

    invoke-virtual {v11, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8c

    const-string v10, "chunked"

    invoke-virtual {v11, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_8c

    .line 571
    const/4 v2, 0x1

    .line 573
    :cond_8c
    const-string v10, "expect:"

    invoke-virtual {v11, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_9d

    const-string v10, "100-continue"

    invoke-virtual {v11, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_9d

    .line 574
    const/4 v0, 0x1

    .line 558
    :cond_9d
    add-int/lit8 v1, v1, 0x1

    goto :goto_4a

    .line 540
    :cond_a0
    invoke-virtual {v2, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 541
    const/16 v3, 0xd

    if-ne v0, v3, :cond_d7

    const/16 v0, 0xa

    if-ne v1, v0, :cond_d7

    .line 542
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 543
    array-length v3, v0

    const/4 v4, 0x4

    if-lt v3, v4, :cond_d7

    array-length v3, v0

    add-int/lit8 v3, v3, -0x4

    aget-byte v3, v0, v3

    const/16 v4, 0xd

    if-ne v3, v4, :cond_d7

    array-length v3, v0

    add-int/lit8 v3, v3, -0x3

    aget-byte v3, v0, v3

    const/16 v4, 0xa

    if-ne v3, v4, :cond_d7

    array-length v3, v0

    add-int/lit8 v3, v3, -0x2

    aget-byte v3, v0, v3

    const/16 v4, 0xd

    if-ne v3, v4, :cond_d7

    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    aget-byte v0, v0, v3

    const/16 v3, 0xa

    if-eq v0, v3, :cond_17

    :cond_d7
    move v0, v1

    .line 548
    goto/16 :goto_10

    .line 550
    :cond_da
    const-string v0, ""

    move-object v7, v0

    goto/16 :goto_2f

    .line 552
    :cond_df
    const-string v0, "GET"

    move-object v6, v0

    goto/16 :goto_3c

    .line 553
    :cond_e4
    const-string v0, "/"

    move-object v5, v0

    goto/16 :goto_44

    .line 577
    :cond_e9
    if-eqz v0, :cond_101

    .line 578
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "HTTP/1.1 100 Continue\r\n\r\n"

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 579
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 581
    :cond_101
    const-string v1, "ZJSJGW"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[GW] "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz v2, :cond_1bb

    const-string v0, " chunked"

    :goto_116
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " len="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    if-eqz v2, :cond_253

    .line 583
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 584
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 585
    new-instance v9, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v9}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 586
    const/4 v2, 0x0

    .line 587
    const/4 v1, 0x0

    .line 588
    const/4 v0, -0x1

    .line 590
    :cond_13f
    :goto_13f
    invoke-virtual {v8}, Ljava/io/InputStream;->read()I

    move-result v10

    .line 591
    const/4 v11, -0x1

    if-ne v10, v11, :cond_1bf

    .line 621
    :cond_146
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 622
    const/4 v0, 0x0

    move-object v4, v1

    .line 642
    :goto_153
    const-string v1, "ZJSJGW"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[GW] bodyLen="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 644
    const-string v1, "Bearer "

    invoke-virtual {v3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_30a

    .line 645
    const/4 v1, 0x7

    invoke-virtual {v3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    .line 647
    :goto_181
    const-string v1, "GET"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_307

    const-string v1, "/health"

    invoke-virtual {v5, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_307

    .line 648
    const/4 v0, 0x1

    move v1, v0

    .line 650
    :goto_193
    if-nez v1, :cond_28b

    .line 651
    invoke-virtual {p1}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1a9

    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->lanKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_287

    :cond_1a9
    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->localKey:Ljava/lang/String;

    :goto_1ab
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28b

    .line 652
    const/16 v0, 0x191

    const-string v1, "{\"error\":{\"message\":\"invalid api key\",\"type\":\"auth_error\"}}"

    const-string v2, "application/json"

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/nbasdws/zjsj/GatewayService;->writeResponse(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    .line 677
    :goto_1ba
    return-void

    .line 581
    :cond_1bb
    const-string v0, ""
    :try_end_1bd
    .catch Ljava/lang/Throwable; {:try_start_7b .. :try_end_1bd} :catch_1f0

    goto/16 :goto_116

    .line 594
    :cond_1bf
    if-nez v2, :cond_230

    .line 595
    const/16 v11, 0xa

    if-ne v10, v11, :cond_1e6

    .line 597
    :try_start_1c5
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    const-string v11, ";"

    invoke-virtual {v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    aget-object v10, v10, v11

    const/16 v11, 0x10

    invoke-static {v10, v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    .line 598
    const/4 v10, 0x0

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->setLength(I)V
    :try_end_1e0
    .catch Ljava/lang/Exception; {:try_start_1c5 .. :try_end_1e0} :catch_301
    .catch Ljava/lang/Throwable; {:try_start_1c5 .. :try_end_1e0} :catch_1f0

    .line 599
    if-eqz v0, :cond_146

    .line 602
    const/4 v2, 0x1

    .line 603
    const/4 v1, 0x0

    goto/16 :goto_13f

    .line 606
    :cond_1e6
    const/16 v11, 0xd

    if-eq v10, v11, :cond_13f

    .line 607
    int-to-char v10, v10

    :try_start_1eb
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1ee
    .catch Ljava/lang/Throwable; {:try_start_1eb .. :try_end_1ee} :catch_1f0

    goto/16 :goto_13f

    .line 668
    :catch_1f0
    move-exception v0

    .line 669
    const-string v1, "ZJSJGW"

    const-string v2, "handle fail"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 671
    :try_start_1f8
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    .line 672
    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 673
    const/16 v0, 0x1f4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"error\":{\"message\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "}}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "application/json"

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/nbasdws/zjsj/GatewayService;->writeResponse(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_22d
    .catch Ljava/lang/Throwable; {:try_start_1f8 .. :try_end_22d} :catch_22e

    goto :goto_1ba

    .line 674
    :catch_22e
    move-exception v0

    goto :goto_1ba

    .line 609
    :cond_230
    const/4 v11, 0x1

    if-ne v2, v11, :cond_24c

    .line 610
    :try_start_233
    invoke-virtual {v9, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 611
    add-int/lit8 v1, v1, 0x1

    .line 612
    if-ne v1, v0, :cond_13f

    .line 613
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    const/4 v10, 0x0

    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v11

    invoke-virtual {v4, v2, v10, v11}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 614
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 615
    const/4 v2, 0x2

    goto/16 :goto_13f

    .line 617
    :cond_24c
    const/16 v11, 0xa

    if-ne v10, v11, :cond_13f

    .line 618
    const/4 v2, 0x0

    goto/16 :goto_13f

    .line 624
    :cond_253
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 625
    const/16 v0, 0x2000

    new-array v7, v0, [B

    .line 626
    const/4 v0, 0x0

    move v1, v0

    .line 628
    :goto_25e
    if-lt v1, v4, :cond_26f

    .line 629
    const/4 v0, 0x0

    .line 640
    :cond_261
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v4, v1

    goto/16 :goto_153

    .line 632
    :cond_26f
    const/4 v0, 0x0

    .line 633
    const/4 v9, 0x0

    const/16 v10, 0x2000

    sub-int v11, v4, v1

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-virtual {v8, v7, v9, v10}, Ljava/io/InputStream;->read([BII)I

    move-result v9

    .line 634
    if-ltz v9, :cond_261

    .line 637
    const/4 v0, 0x0

    invoke-virtual {v2, v7, v0, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 638
    add-int v0, v1, v9

    move v1, v0

    .line 639
    goto :goto_25e

    .line 651
    :cond_287
    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->lanKey:Ljava/lang/String;

    goto/16 :goto_1ab

    .line 656
    :cond_28b
    sget-wide v2, Lcom/nbasdws/zjsj/GatewayService;->gwReqTotal:J

    const-wide/16 v8, 0x1

    add-long/2addr v2, v8

    sput-wide v2, Lcom/nbasdws/zjsj/GatewayService;->gwReqTotal:J

    .line 657
    if-eqz v1, :cond_2b8

    .line 658
    const/16 v0, 0xc8

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"status\":\"ok\",\"port\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/nbasdws/zjsj/GatewayService;->port:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "application/json"

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/nbasdws/zjsj/GatewayService;->writeResponse(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1ba

    .line 661
    :cond_2b8
    const-string v0, "GET"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2db

    const-string v0, "/v1/models"

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d0

    const-string v0, "/models"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2db

    .line 662
    :cond_2d0
    const/16 v0, 0xc8

    sget-object v1, Lcom/nbasdws/zjsj/GatewayService;->modelsJson:Ljava/lang/String;

    const-string v2, "application/json"

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/nbasdws/zjsj/GatewayService;->writeResponse(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1ba

    .line 663
    :cond_2db
    const-string v0, "POST"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f6

    const-string v0, "/v1/chat/completions"

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f6
    :try_end_2eb
    .catch Ljava/lang/Throwable; {:try_start_233 .. :try_end_2eb} :catch_1f0

    .line 664
    :try_start_2eb
    invoke-static {v4}, Lcom/nbasdws/zjsj/PromptInject;->apply(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_2ef
    .catch Ljava/lang/Throwable; {:try_start_2eb .. :try_end_2ef} :catch_2f0

    :try_start_2ef
    goto :goto_2f1

    :catch_2f0
    move-exception v0

    :goto_2f1
    invoke-direct {p0, p1, v4}, Lcom/nbasdws/zjsj/GatewayService;->handleChat(Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_1ba

    .line 666
    :cond_2f6
    const/16 v0, 0x194

    const-string v1, "{\"error\":{\"message\":\"not found\"}}"

    const-string v2, "application/json"

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/nbasdws/zjsj/GatewayService;->writeResponse(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_2ff
    .catch Ljava/lang/Throwable; {:try_start_2ef .. :try_end_2ff} :catch_1f0

    goto/16 :goto_1ba

    .line 604
    :catch_301
    move-exception v10

    goto/16 :goto_13f

    .line 567
    :catch_304
    move-exception v10

    goto/16 :goto_7b

    :cond_307
    move v1, v0

    goto/16 :goto_193

    :cond_30a
    move-object v2, v3

    goto/16 :goto_181
.end method

.method public notifyState()V
    .registers 4

    .prologue
    .line 387
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/nbasdws/zjsj/GatewayService$StateUpdater;

    sget-boolean v2, Lcom/nbasdws/zjsj/GatewayService;->running:Z

    invoke-direct {v1, p0, v2}, Lcom/nbasdws/zjsj/GatewayService$StateUpdater;-><init>(Lcom/nbasdws/zjsj/GatewayService;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 388
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    .prologue
    .line 76
    const/4 v0, 0x0

    return-object v0
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 8

    .prologue
    const/4 v1, 0x1

    .line 81
    if-eqz p1, :cond_25

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 82
    :goto_7
    sget-object v2, Lcom/nbasdws/zjsj/MainActivity;->webInstance:Landroid/webkit/WebView;

    iput-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->webRef:Landroid/webkit/WebView;

    .line 83
    const-string v2, "com.nbasdws.zjsj.STOP"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 84
    invoke-direct {p0}, Lcom/nbasdws/zjsj/GatewayService;->stopGateway()V

    .line 85
    invoke-virtual {p0, v1}, Lcom/nbasdws/zjsj/GatewayService;->stopForeground(Z)V

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/nbasdws/zjsj/Notif;->show(Landroid/content/Context;Z)V

    invoke-static {}, Lcom/nbasdws/zjsj/KeepAwake;->release()V

    .line 86
    invoke-virtual {p0}, Lcom/nbasdws/zjsj/GatewayService;->stopSelf()V

    .line 87
    const/4 v0, 0x2

    .line 114
    :goto_24
    return v0

    .line 81
    :cond_25
    const-string v0, "com.nbasdws.zjsj.START"

    goto :goto_7

    .line 89
    :cond_28
    const-string v2, "com.nbasdws.zjsj.OVERLAY"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 90
    sget-boolean v0, Lcom/nbasdws/zjsj/GatewayService;->overlayOn:Z

    if-eqz v0, :cond_39

    .line 91
    invoke-direct {p0}, Lcom/nbasdws/zjsj/GatewayService;->showOverlay()V

    :goto_37
    move v0, v1

    .line 95
    goto :goto_24

    .line 93
    :cond_39
    invoke-direct {p0}, Lcom/nbasdws/zjsj/GatewayService;->hideOverlay()V

    goto :goto_37

    .line 97
    :cond_3d
    invoke-direct {p0}, Lcom/nbasdws/zjsj/GatewayService;->buildNotification()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/nbasdws/zjsj/GatewayService;->startForeground(ILandroid/app/Notification;)V

    .line 98
    invoke-direct {p0}, Lcom/nbasdws/zjsj/GatewayService;->startGateway()V

    .line 100
    :try_start_47
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/nbasdws/zjsj/GatewayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 101
    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v2, :cond_60

    .line 102
    const/4 v2, 0x1

    const-string v3, "zjsj:gw"

    invoke-virtual {v0, v2, v3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    .line 103
    iput-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 104
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 106
    :cond_60
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-nez v0, :cond_6d

    .line 107
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V
    :try_end_6d
    .catch Ljava/lang/Throwable; {:try_start_47 .. :try_end_6d} :catch_79

    .line 111
    :cond_6d
    :goto_6d
    invoke-static {p0}, Lcom/nbasdws/zjsj/KeepAwake;->acquire(Landroid/content/Context;)V

    sget-boolean v0, Lcom/nbasdws/zjsj/GatewayService;->overlayOn:Z

    if-eqz v0, :cond_77

    .line 112
    invoke-direct {p0}, Lcom/nbasdws/zjsj/GatewayService;->showOverlay()V

    :cond_77
    move v0, v1

    .line 114
    goto :goto_24

    .line 109
    :catch_79
    move-exception v0

    const-string v2, "ZJSJGW"

    const-string v3, "wakelock fail"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_6d
.end method

.method public openPetChat()V
    .registers 8

    .prologue
    :try_start_0
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->petChat:Lcom/nbasdws/zjsj/PetChat;

    if-nez v0, :cond_14

    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    if-nez v1, :cond_9

    return-void

    :cond_9
    new-instance v0, Lcom/nbasdws/zjsj/PetChat;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Lcom/nbasdws/zjsj/PetChat;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    iput-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->petChat:Lcom/nbasdws/zjsj/PetChat;

    :cond_14
    invoke-virtual {v0}, Lcom/nbasdws/zjsj/PetChat;->open()V
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_17} :catch_18

    goto :goto_19

    :catch_18
    move-exception v0

    :goto_19
    return-void
.end method

.method public refreshBallLook()V
    .registers 5

    .prologue
    .line 209
    :try_start_0
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballDot:Landroid/widget/TextView;

    if-eqz v0, :cond_54

    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_54

    .line 210
    sget-boolean v0, Lcom/nbasdws/zjsj/GatewayService;->running:Z

    if-eqz v0, :cond_55

    const v0, -0xdd55bc

    .line 211
    :goto_f
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 212
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 213
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 214
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballDot:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 215
    .line 217
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    const-string v1, "st"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 218
    if-eqz v0, :cond_54

    .line 219
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-boolean v1, Lcom/nbasdws/zjsj/GatewayService;->running:Z

    if-eqz v1, :cond_59

    const-string v1, "\u25cf \u8f6c\u53d1\u4e2d"

    :goto_37
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u6d88\u8017\u5927\u767d\u996d\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v2, Lcom/nbasdws/zjsj/GatewayService;->gwTokensOut:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " token"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    :cond_54
    :goto_54
    return-void

    .line 210
    :cond_55
    const v0, -0x4fffe0

    goto :goto_f

    .line 219
    :cond_59
    const-string v1, "\u25cf \u5df2\u505c\u6b62"
    :try_end_5b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5b} :catch_5c

    goto :goto_37

    .line 222
    :catch_5c
    move-exception v0

    goto :goto_54
.end method

.method public syncPetChatPos(III)V
    .registers 5

    return-void
.end method

.method public toggleBall()V
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 311
    :try_start_2
    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    if-nez v2, :cond_7

    .line 336
    :goto_6
    return-void

    .line 314
    :cond_7
    iget-boolean v2, p0, Lcom/nbasdws/zjsj/GatewayService;->ballExpanded:Z

    if-nez v2, :cond_51

    .line 315
    :goto_b
    iput-boolean v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballExpanded:Z

    .line 317
    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->ballDot:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 318
    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_53

    :goto_17
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_1a} :catch_4f

    .line 319
    if-eqz v1, :cond_4b

    .line 321
    :try_start_1c
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->measure(II)V

    .line 322
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v0

    .line 323
    invoke-virtual {p0}, Lcom/nbasdws/zjsj/GatewayService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 324
    iget-object v2, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 325
    iget v2, p0, Lcom/nbasdws/zjsj/GatewayService;->ballX:I

    add-int/lit8 v2, v2, 0x48

    add-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x18

    if-le v0, v1, :cond_56

    .line 326
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    :try_end_4b
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_4b} :catch_5f

    .line 333
    :cond_4b
    :goto_4b
    :try_start_4b
    invoke-virtual {p0}, Lcom/nbasdws/zjsj/GatewayService;->refreshBallLook()V
    :try_end_4e
    .catch Ljava/lang/Throwable; {:try_start_4b .. :try_end_4e} :catch_4f

    goto :goto_6

    .line 334
    :catch_4f
    move-exception v0

    goto :goto_6

    :cond_51
    move v1, v0

    .line 314
    goto :goto_b

    .line 318
    :cond_53
    const/16 v0, 0x8

    goto :goto_17

    .line 328
    :cond_56
    :try_start_56
    iget-object v0, p0, Lcom/nbasdws/zjsj/GatewayService;->ballRoot:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/nbasdws/zjsj/GatewayService;->ballPanel:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    :try_end_5e
    .catch Ljava/lang/Throwable; {:try_start_56 .. :try_end_5e} :catch_5f

    goto :goto_4b

    .line 330
    :catch_5f
    move-exception v0

    goto :goto_4b
.end method

.method public updatePetChatModel(Ljava/lang/String;)V
    .registers 2

    sput-object p1, Lcom/nbasdws/zjsj/GatewayService;->petChatModel:Ljava/lang/String;

    return-void
.end method
