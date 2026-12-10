.class Lcom/nbasdws/zjsj/CustomBridge$2;
.super Ljava/lang/Object;
.source "CustomBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/CustomBridge;->deliver(Ljava/lang/String;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nbasdws/zjsj/CustomBridge;

.field final synthetic val$js:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/CustomBridge;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 167
    iput-object p1, p0, Lcom/nbasdws/zjsj/CustomBridge$2;->this$0:Lcom/nbasdws/zjsj/CustomBridge;

    iput-object p2, p0, Lcom/nbasdws/zjsj/CustomBridge$2;->val$js:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 171
    :try_start_0
    iget-object v0, p0, Lcom/nbasdws/zjsj/CustomBridge$2;->this$0:Lcom/nbasdws/zjsj/CustomBridge;

    # getter for: Lcom/nbasdws/zjsj/CustomBridge;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/nbasdws/zjsj/CustomBridge;->access$100(Lcom/nbasdws/zjsj/CustomBridge;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lcom/nbasdws/zjsj/CustomBridge$2;->val$js:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    .line 173
    goto :goto_e

    .line 172
    :catchall_d
    move-exception v0

    .line 174
    :goto_e
    return-void
.end method
