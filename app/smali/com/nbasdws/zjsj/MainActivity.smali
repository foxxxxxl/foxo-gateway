.class public Lcom/nbasdws/zjsj/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field static final BASE:Ljava/lang/String; = "https://opencode.ai"

.field static final CLIENT_UA:Ljava/lang/String; = "opencode/latest/2.0.26/cli"

.field static final KILO_BASE:Ljava/lang/String; = "https://api.kilo.ai/api/gateway"

.field public static webInstance:Landroid/webkit/WebView;


# instance fields
.field volatile chatAborted:Z

.field final pool:Ljava/util/concurrent/ExecutorService;

.field final ui:Landroid/os/Handler;

.field web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 31
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/nbasdws/zjsj/MainActivity;->ui:Landroid/os/Handler;

    const/4 v0, 0x4

    .line 40
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/nbasdws/zjsj/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x0

    .line 41
    iput-boolean v0, p0, Lcom/nbasdws/zjsj/MainActivity;->chatAborted:Z

    return-void
.end method

.method static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 104
    :cond_5
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 105
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [C

    .line 108
    :goto_1a
    invoke-virtual {v0, v1}, Ljava/io/BufferedReader;->read([C)I

    move-result v2

    if-lez v2, :cond_37

    const/4 v3, 0x0

    .line 109
    invoke-virtual {p0, v1, v3, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 110
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v2

    if-nez v2, :cond_2f

    goto :goto_1a

    :cond_2f
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "aborted"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 112
    :cond_37
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 113
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 7

    :try_start_0
    invoke-static {p1, p2, p3}, Lcom/nbasdws/zjsj/FilePick;->onResult(IILandroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_5

    :catch_4
    move-exception v0

    :goto_5
    const/16 v0, 0x1b59

    if-ne p1, v0, :cond_7d

    const/4 p1, -0x1

    if-ne p2, p1, :cond_7d

    if-eqz p3, :cond_7d

    .line 82
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_15

    goto :goto_7d

    :cond_15
    const/4 p1, 0x0

    .line 84
    :try_start_16
    invoke-virtual {p0}, Lcom/nbasdws/zjsj/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p2

    .line 85
    new-instance p3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 88
    :goto_2b
    invoke-virtual {p2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_36

    const/4 v2, 0x0

    invoke-virtual {p3, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2b

    .line 89
    :cond_36
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 90
    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p2

    const/high16 v0, 0x400000

    if-le p2, v0, :cond_49

    .line 91
    iget-object p2, p0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    const-string p3, "window.__imageError&&window.__imageError(\'\u56fe\u7247\u8d85\u8fc74MB\uff0c\u8bf7\u9009\u5c0f\u56fe\u6216\u622a\u56fe\u88c1\u526a\')"

    invoke-virtual {p2, p3, p1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    .line 94
    :cond_49
    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    const/4 p3, 0x2

    invoke-static {p2, p3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p2

    .line 95
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "window.__imagePicked&&window.__imagePicked(\'data:image/jpeg;base64,"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\')"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 96
    iget-object p3, p0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lcom/nbasdws/zjsj/ImagePickedRunnable;

    invoke-direct {v0, p0, p2}, Lcom/nbasdws/zjsj/ImagePickedRunnable;-><init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z
    :try_end_75
    .catchall {:try_start_16 .. :try_end_75} :catchall_76

    goto :goto_7d

    .line 98
    :catchall_76
    iget-object p2, p0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    const-string p3, "window.__imageError&&window.__imageError(\'\u8bfb\u53d6\u5931\u8d25\')"

    invoke-virtual {p2, p3, p1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_7d
    :goto_7d
    return-void
.end method

.method public onBackPressed()V
    .registers 2

    .line 61
    iget-object v0, p0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_11

    :cond_e
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :goto_11
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 46
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroid/app/Activity;->requestWindowFeature(I)Z

    move-result v1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_21

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/4 v2, 0x1

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_21
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_37

    :try_start_27
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v1

    if-eqz v1, :cond_37

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Landroid/view/WindowInsetsController;->hide(I)V
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_27 .. :try_end_35} :catch_36

    goto :goto_40

    :catch_36
    move-exception v1

    :cond_37
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x1504

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 47
    :goto_40
    new-instance p1, Landroid/webkit/WebView;

    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    .line 48
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v0, 0x1

    .line 49
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 50
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 51
    iget-object p1, p0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    .line 52
    iget-object p1, p0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Landroid/webkit/WebViewClient;

    invoke-direct {v0}, Landroid/webkit/WebViewClient;-><init>()V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 53
    iget-object p1, p0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lcom/nbasdws/zjsj/Bridge;

    invoke-direct {v0, p0}, Lcom/nbasdws/zjsj/Bridge;-><init>(Lcom/nbasdws/zjsj/MainActivity;)V

    const-string v1, "AndroidBridge"

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/nbasdws/zjsj/CustomBridge;

    invoke-direct {v0, p1}, Lcom/nbasdws/zjsj/CustomBridge;-><init>(Landroid/webkit/WebView;)V

    const-string v1, "CustomBridge"

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    iget-object p1, p0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    sput-object p1, Lcom/nbasdws/zjsj/MainActivity;->webInstance:Landroid/webkit/WebView;

    .line 55
    invoke-virtual {p0, p1}, Lcom/nbasdws/zjsj/MainActivity;->setContentView(Landroid/view/View;)V

    :try_start_86
    iget-object p1, p0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/FilePick;->install(Landroid/app/Activity;Landroid/webkit/WebView;)V
    :try_end_8b
    .catch Ljava/lang/Throwable; {:try_start_86 .. :try_end_8b} :catch_8c

    goto :goto_8d

    :catch_8c
    move-exception p1

    .line 56
    :goto_8d
    iget-object p1, p0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    const-string v0, "file:///android_asset/index.html"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 66
    iget-object v0, p0, Lcom/nbasdws/zjsj/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 67
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public pickImage()V
    .registers 3

    .line 73
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/*"

    .line 74
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.category.OPENABLE"

    .line 75
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "\u9009\u62e9\u56fe\u7247"

    .line 76
    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0x1b59

    invoke-virtual {p0, v0, v1}, Lcom/nbasdws/zjsj/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1c

    :catchall_1c
    return-void
.end method
