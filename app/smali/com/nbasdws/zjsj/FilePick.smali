.class public final Lcom/nbasdws/zjsj/FilePick;
.super Landroid/webkit/WebChromeClient;
.source "FilePick.java"


# static fields
.field public static final REQ:I = 0x7a11

.field private static sPending:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final act:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 28
    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/nbasdws/zjsj/FilePick;->act:Landroid/app/Activity;

    .line 30
    return-void
.end method

.method public static handles(I)Z
    .registers 2

    .line 98
    const/16 v0, 0x7a11

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method public static install(Landroid/app/Activity;Landroid/webkit/WebView;)V
    .registers 3

    .line 34
    if-eqz p0, :cond_10

    if-nez p1, :cond_5

    goto :goto_10

    .line 38
    :cond_5
    :try_start_5
    new-instance v0, Lcom/nbasdws/zjsj/FilePick;

    invoke-direct {v0, p0}, Lcom/nbasdws/zjsj/FilePick;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_d} :catch_e

    .line 40
    goto :goto_f

    .line 39
    :catch_e
    move-exception p0

    .line 41
    :goto_f
    return-void

    .line 35
    :cond_10
    :goto_10
    return-void
.end method

.method public static onResult(IILandroid/content/Intent;)V
    .registers 4

    .line 73
    const/16 v0, 0x7a11

    if-eq p0, v0, :cond_5

    .line 74
    return-void

    .line 76
    :cond_5
    nop

    .line 78
    const/4 p0, -0x1

    const/4 v0, 0x0

    if-ne p1, p0, :cond_1c

    if-eqz p2, :cond_1c

    .line 79
    :try_start_c
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p0

    .line 80
    if-eqz p0, :cond_1c

    .line 81
    const/4 p1, 0x1

    new-array p1, p1, [Landroid/net/Uri;

    const/4 p2, 0x0

    aput-object p0, p1, p2
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_18} :catch_19

    goto :goto_1d

    .line 84
    :catch_19
    move-exception p0

    .line 87
    move-object p1, v0

    goto :goto_1d

    .line 85
    :cond_1c
    move-object p1, v0

    .line 87
    :goto_1d
    :try_start_1d
    sget-object p0, Lcom/nbasdws/zjsj/FilePick;->sPending:Landroid/webkit/ValueCallback;

    if-eqz p0, :cond_2c

    .line 88
    sget-object p0, Lcom/nbasdws/zjsj/FilePick;->sPending:Landroid/webkit/ValueCallback;

    invoke-interface {p0, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_26} :catch_2b
    .catchall {:try_start_1d .. :try_end_26} :catchall_27

    goto :goto_2c

    .line 92
    :catchall_27
    move-exception p0

    sput-object v0, Lcom/nbasdws/zjsj/FilePick;->sPending:Landroid/webkit/ValueCallback;

    .line 93
    throw p0

    .line 90
    :catch_2b
    move-exception p0

    .line 92
    :cond_2c
    :goto_2c
    sput-object v0, Lcom/nbasdws/zjsj/FilePick;->sPending:Landroid/webkit/ValueCallback;

    .line 93
    nop

    .line 94
    return-void
.end method


# virtual methods
.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 47
    const/4 p1, 0x0

    :try_start_1
    sget-object p3, Lcom/nbasdws/zjsj/FilePick;->sPending:Landroid/webkit/ValueCallback;

    if-eqz p3, :cond_a

    .line 48
    sget-object p3, Lcom/nbasdws/zjsj/FilePick;->sPending:Landroid/webkit/ValueCallback;

    invoke-interface {p3, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 50
    :cond_a
    sput-object p2, Lcom/nbasdws/zjsj/FilePick;->sPending:Landroid/webkit/ValueCallback;

    .line 52
    new-instance p3, Landroid/content/Intent;

    const-string v0, "android.intent.action.GET_CONTENT"

    invoke-direct {p3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 53
    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 54
    const-string v0, "*/*"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 56
    const-string v0, "android.intent.extra.MIME_TYPES"

    const-string v1, "text/plain"

    const-string v2, "text/*"

    const-string v3, "application/octet-stream"

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 59
    iget-object v0, p0, Lcom/nbasdws/zjsj/FilePick;->act:Landroid/app/Activity;

    const-string v1, "\u9009\u62e9 txt \u6587\u4ef6"

    .line 60
    invoke-static {p3, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p3

    const/16 v1, 0x7a11

    .line 59
    invoke-virtual {v0, p3, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_39} :catch_3b

    .line 61
    const/4 p1, 0x1

    return p1

    .line 62
    :catch_3b
    move-exception p3

    .line 63
    if-eqz p2, :cond_41

    .line 64
    invoke-interface {p2, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 66
    :cond_41
    sput-object p1, Lcom/nbasdws/zjsj/FilePick;->sPending:Landroid/webkit/ValueCallback;

    .line 67
    const/4 p1, 0x0

    return p1
.end method
