.class Lcom/nbasdws/zjsj/WebLogin$7;
.super Ljava/lang/Object;
.source "WebLogin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/WebLogin;->updateStatus(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 538
    iput-object p1, p0, Lcom/nbasdws/zjsj/WebLogin$7;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 542
    :try_start_0
    # getter for: Lcom/nbasdws/zjsj/WebLogin;->sStatusBar:Landroid/widget/TextView;
    invoke-static {}, Lcom/nbasdws/zjsj/WebLogin;->access$200()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 543
    # getter for: Lcom/nbasdws/zjsj/WebLogin;->sStatusBar:Landroid/widget/TextView;
    invoke-static {}, Lcom/nbasdws/zjsj/WebLogin;->access$200()Landroid/widget/TextView;

    move-result-object v1

    iget-object v0, p0, Lcom/nbasdws/zjsj/WebLogin$7;->val$msg:Ljava/lang/String;

    if-nez v0, :cond_14

    const-string v0, ""

    :goto_10
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 547
    :cond_13
    :goto_13
    return-void

    .line 543
    :cond_14
    iget-object v0, p0, Lcom/nbasdws/zjsj/WebLogin$7;->val$msg:Ljava/lang/String;
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_17

    goto :goto_10

    .line 545
    :catch_17
    move-exception v0

    goto :goto_13
.end method
