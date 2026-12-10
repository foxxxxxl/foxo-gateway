.class Lcom/nbasdws/zjsj/CallbackRunnable;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Lcom/nbasdws/zjsj/MainActivity;

.field private final cbName:Ljava/lang/String;

.field private final result:Ljava/lang/String;

.field private final web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/WebView;)V
    .registers 5

    .line 405
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 406
    iput-object p1, p0, Lcom/nbasdws/zjsj/CallbackRunnable;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iput-object p2, p0, Lcom/nbasdws/zjsj/CallbackRunnable;->cbName:Ljava/lang/String;

    iput-object p3, p0, Lcom/nbasdws/zjsj/CallbackRunnable;->result:Ljava/lang/String;

    iput-object p4, p0, Lcom/nbasdws/zjsj/CallbackRunnable;->web:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 409
    iget-object v0, p0, Lcom/nbasdws/zjsj/CallbackRunnable;->web:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.__ofmCallback&&window.__ofmCallback(\'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/nbasdws/zjsj/CallbackRunnable;->cbName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\',"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/nbasdws/zjsj/CallbackRunnable;->result:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
