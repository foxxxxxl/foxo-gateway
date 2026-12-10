.class Lcom/nbasdws/zjsj/ImagePickedRunnable;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Lcom/nbasdws/zjsj/MainActivity;

.field private final js:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;)V
    .registers 3

    .line 416
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 417
    iput-object p1, p0, Lcom/nbasdws/zjsj/ImagePickedRunnable;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iput-object p2, p0, Lcom/nbasdws/zjsj/ImagePickedRunnable;->js:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 420
    iget-object v0, p0, Lcom/nbasdws/zjsj/ImagePickedRunnable;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v0, v0, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/nbasdws/zjsj/ImagePickedRunnable;->js:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
