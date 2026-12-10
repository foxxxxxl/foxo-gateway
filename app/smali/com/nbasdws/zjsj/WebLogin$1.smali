.class Lcom/nbasdws/zjsj/WebLogin$1;
.super Ljava/lang/Object;
.source "WebLogin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/WebLogin;->open(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fApp:Landroid/webkit/WebView;

.field final synthetic val$fCfg:Ljava/lang/String;

.field final synthetic val$fTag:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 73
    iput-object p1, p0, Lcom/nbasdws/zjsj/WebLogin$1;->val$fApp:Landroid/webkit/WebView;

    iput-object p2, p0, Lcom/nbasdws/zjsj/WebLogin$1;->val$fCfg:Ljava/lang/String;

    iput-object p3, p0, Lcom/nbasdws/zjsj/WebLogin$1;->val$fTag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 77
    :try_start_0
    iget-object v0, p0, Lcom/nbasdws/zjsj/WebLogin$1;->val$fApp:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/nbasdws/zjsj/WebLogin$1;->val$fCfg:Ljava/lang/String;

    iget-object v2, p0, Lcom/nbasdws/zjsj/WebLogin$1;->val$fTag:Ljava/lang/String;

    # invokes: Lcom/nbasdws/zjsj/WebLogin;->openInternal(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/nbasdws/zjsj/WebLogin;->access$000(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_9} :catch_a

    .line 88
    :goto_9
    return-void

    .line 78
    :catch_a
    move-exception v0

    .line 79
    # invokes: Lcom/nbasdws/zjsj/WebLogin;->closeInternal()V
    invoke-static {}, Lcom/nbasdws/zjsj/WebLogin;->access$100()V

    .line 80
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 82
    :try_start_13
    const-string v2, "type"

    const-string v3, "error"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 83
    const-string v2, "message"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_23} :catch_2b

    .line 86
    :goto_23
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/nbasdws/zjsj/WebLogin;->deliver(Ljava/lang/String;)V

    goto :goto_9

    .line 84
    :catch_2b
    move-exception v0

    goto :goto_23
.end method
