.class Lcom/nbasdws/zjsj/HttpGetRunnable;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Lcom/nbasdws/zjsj/MainActivity;

.field private final cbName:Ljava/lang/String;

.field private final ui:Landroid/os/Handler;

.field private final url:Ljava/lang/String;

.field private final web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;Landroid/webkit/WebView;)V
    .registers 6

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 233
    iput-object p1, p0, Lcom/nbasdws/zjsj/HttpGetRunnable;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iput-object p2, p0, Lcom/nbasdws/zjsj/HttpGetRunnable;->url:Ljava/lang/String;

    iput-object p3, p0, Lcom/nbasdws/zjsj/HttpGetRunnable;->cbName:Ljava/lang/String;

    iput-object p4, p0, Lcom/nbasdws/zjsj/HttpGetRunnable;->ui:Landroid/os/Handler;

    iput-object p5, p0, Lcom/nbasdws/zjsj/HttpGetRunnable;->web:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v0, "{\"code\":-1,\"body\":"

    const/4 v1, 0x0

    :try_start_3
    const-string v2, "catalog"

    .line 239
    invoke-static {v2}, Lcom/nbasdws/zjsj/Api;->sessionId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 240
    new-instance v3, Ljava/net/URL;

    iget-object v4, p0, Lcom/nbasdws/zjsj/HttpGetRunnable;->url:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_8c

    :try_start_16
    const-string v1, "GET"

    .line 241
    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v1, 0x4e20

    .line 242
    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x7530

    .line 243
    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v1, "authorization"

    const-string v4, "Bearer public"

    .line 244
    invoke-virtual {v3, v1, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "user-agent"

    const-string v4, "opencode/latest/2.0.26/cli"

    .line 245
    invoke-virtual {v3, v1, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "x-opencode-client"

    const-string v4, "cli"

    .line 246
    invoke-virtual {v3, v1, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "x-opencode-session"

    .line 247
    invoke-virtual {v3, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "x-opencode-session-id"

    .line 248
    invoke-virtual {v3, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "x-session-affinity"

    .line 249
    invoke-virtual {v3, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "x-session-id"

    .line 250
    invoke-virtual {v3, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "x-opencode-project"

    const-string v2, "global"

    .line 251
    invoke-virtual {v3, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "accept"

    const-string v2, "application/json"

    .line 252
    invoke-virtual {v3, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0x190

    if-lt v1, v2, :cond_69

    .line 254
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v2

    goto :goto_6d

    :cond_69
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 255
    :goto_6d
    invoke-static {v2}, Lcom/nbasdws/zjsj/MainActivity;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    .line 256
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "code"

    .line 257
    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "body"

    .line 258
    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 259
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_84
    .catchall {:try_start_16 .. :try_end_84} :catchall_8a

    if-eqz v3, :cond_ad

    .line 263
    :goto_86
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_ad

    :catchall_8a
    move-exception v1

    goto :goto_8f

    :catchall_8c
    move-exception v2

    move-object v3, v1

    move-object v1, v2

    .line 261
    :goto_8f
    :try_start_8f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_aa
    .catchall {:try_start_8f .. :try_end_aa} :catchall_be

    if-eqz v3, :cond_ad

    goto :goto_86

    .line 265
    :cond_ad
    :goto_ad
    iget-object v1, p0, Lcom/nbasdws/zjsj/HttpGetRunnable;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/nbasdws/zjsj/CallbackRunnable;

    iget-object v3, p0, Lcom/nbasdws/zjsj/HttpGetRunnable;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v4, p0, Lcom/nbasdws/zjsj/HttpGetRunnable;->cbName:Ljava/lang/String;

    iget-object v5, p0, Lcom/nbasdws/zjsj/HttpGetRunnable;->web:Landroid/webkit/WebView;

    invoke-direct {v2, v3, v4, v0, v5}, Lcom/nbasdws/zjsj/CallbackRunnable;-><init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/WebView;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_be
    move-exception v0

    if-eqz v3, :cond_c4

    .line 263
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 264
    :cond_c4
    throw v0
.end method
