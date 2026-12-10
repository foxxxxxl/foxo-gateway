.class Lcom/nbasdws/zjsj/FeedRunnable;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Lcom/nbasdws/zjsj/MainActivity;

.field private final cbName:Ljava/lang/String;

.field private final ui:Landroid/os/Handler;

.field private final web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;Landroid/os/Handler;Landroid/webkit/WebView;)V
    .registers 5

    .line 274
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 275
    iput-object p1, p0, Lcom/nbasdws/zjsj/FeedRunnable;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iput-object p2, p0, Lcom/nbasdws/zjsj/FeedRunnable;->cbName:Ljava/lang/String;

    iput-object p3, p0, Lcom/nbasdws/zjsj/FeedRunnable;->ui:Landroid/os/Handler;

    iput-object p4, p0, Lcom/nbasdws/zjsj/FeedRunnable;->web:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    const-string v0, "https://cdn.jsdelivr.net/gh/Ebony-Vinyl/dsh-our-free-model@main/feed/announcements.json"

    const-string v1, "https://raw.githubusercontent.com/Ebony-Vinyl/dsh-our-free-model/main/feed/announcements.json"

    .line 279
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_9
    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ge v1, v3, :cond_68

    .line 283
    aget-object v3, v0, v1

    .line 286
    :try_start_f
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_60

    :try_start_1a
    const-string v2, "GET"

    .line 287
    invoke-virtual {v3, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v2, 0x3a98

    .line 288
    invoke-virtual {v3, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x4e20

    .line 289
    invoke-virtual {v3, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v2, "accept"

    const-string v4, "application/json"

    .line 290
    invoke-virtual {v3, v2, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v4, 0xc8

    if-ne v2, v4, :cond_59

    .line 293
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/MainActivity;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    .line 294
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "code"

    .line 295
    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "body"

    .line 296
    invoke-virtual {v5, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 297
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_53
    .catchall {:try_start_1a .. :try_end_53} :catchall_5f

    if-eqz v3, :cond_68

    .line 302
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_68

    :cond_59
    if-eqz v3, :cond_65

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_65

    :catchall_5f
    move-object v2, v3

    :catchall_60
    if-eqz v2, :cond_65

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_65
    :goto_65
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_68
    :goto_68
    if-nez v2, :cond_6c

    const-string v2, "{\"code\":-1,\"body\":\"feed unreachable\"}"

    .line 306
    :cond_6c
    iget-object v0, p0, Lcom/nbasdws/zjsj/FeedRunnable;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/nbasdws/zjsj/CallbackRunnable;

    iget-object v3, p0, Lcom/nbasdws/zjsj/FeedRunnable;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v4, p0, Lcom/nbasdws/zjsj/FeedRunnable;->cbName:Ljava/lang/String;

    iget-object v5, p0, Lcom/nbasdws/zjsj/FeedRunnable;->web:Landroid/webkit/WebView;

    invoke-direct {v1, v3, v4, v2, v5}, Lcom/nbasdws/zjsj/CallbackRunnable;-><init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
