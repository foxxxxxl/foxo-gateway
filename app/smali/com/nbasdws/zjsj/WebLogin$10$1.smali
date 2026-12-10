.class Lcom/nbasdws/zjsj/WebLogin$10$1;
.super Ljava/lang/Object;
.source "WebLogin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/WebLogin$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nbasdws/zjsj/WebLogin$10;

.field final synthetic val$fo:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/WebLogin$10;Lorg/json/JSONObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 676
    iput-object p1, p0, Lcom/nbasdws/zjsj/WebLogin$10$1;->this$0:Lcom/nbasdws/zjsj/WebLogin$10;

    iput-object p2, p0, Lcom/nbasdws/zjsj/WebLogin$10$1;->val$fo:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 680
    :try_start_0
    iget-object v0, p0, Lcom/nbasdws/zjsj/WebLogin$10$1;->this$0:Lcom/nbasdws/zjsj/WebLogin$10;

    iget-object v0, v0, Lcom/nbasdws/zjsj/WebLogin$10;->val$app:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.__ofmCallback("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/nbasdws/zjsj/WebLogin$10$1;->this$0:Lcom/nbasdws/zjsj/WebLogin$10;

    iget-object v2, v2, Lcom/nbasdws/zjsj/WebLogin$10;->val$cbTag:Ljava/lang/String;

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/nbasdws/zjsj/WebLogin$10$1;->val$fo:Lorg/json/JSONObject;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_35} :catch_36

    .line 683
    :goto_35
    return-void

    .line 681
    :catch_36
    move-exception v0

    goto :goto_35
.end method
