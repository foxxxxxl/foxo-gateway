.class Lcom/nbasdws/zjsj/WebLogin$10;
.super Ljava/lang/Object;
.source "WebLogin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/WebLogin;->closeInternal()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$keepApp:Landroid/webkit/WebView;

.field final synthetic val$keepTag:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 613
    iput-object p1, p0, Lcom/nbasdws/zjsj/WebLogin$10;->val$keepApp:Landroid/webkit/WebView;

    iput-object p2, p0, Lcom/nbasdws/zjsj/WebLogin$10;->val$keepTag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 617
    const-wide/16 v0, 0x1f40

    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5} :catch_21

    .line 620
    :goto_5
    # getter for: Lcom/nbasdws/zjsj/WebLogin;->sApp:Landroid/webkit/WebView;
    invoke-static {}, Lcom/nbasdws/zjsj/WebLogin;->access$300()Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/nbasdws/zjsj/WebLogin$10;->val$keepApp:Landroid/webkit/WebView;

    if-eqz v0, :cond_20

    # getter for: Lcom/nbasdws/zjsj/WebLogin;->sLastTag:Ljava/lang/String;
    invoke-static {}, Lcom/nbasdws/zjsj/WebLogin;->access$400()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/nbasdws/zjsj/WebLogin$10;->val$keepTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 621
    const-string v0, ""

    # setter for: Lcom/nbasdws/zjsj/WebLogin;->sLastTag:Ljava/lang/String;
    invoke-static {v0}, Lcom/nbasdws/zjsj/WebLogin;->access$402(Ljava/lang/String;)Ljava/lang/String;

    .line 623
    :cond_20
    return-void

    .line 618
    :catch_21
    move-exception v0

    goto :goto_5
.end method
