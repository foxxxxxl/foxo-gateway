.class Lcom/nbasdws/zjsj/WebLogin$8;
.super Ljava/lang/Object;
.source "WebLogin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/WebLogin;->showCookieNames(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$names:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 553
    iput-object p1, p0, Lcom/nbasdws/zjsj/WebLogin$8;->val$names:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 557
    :try_start_0
    # getter for: Lcom/nbasdws/zjsj/WebLogin;->sStatusBar:Landroid/widget/TextView;
    invoke-static {}, Lcom/nbasdws/zjsj/WebLogin;->access$200()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_26

    .line 558
    # getter for: Lcom/nbasdws/zjsj/WebLogin;->sStatusBar:Landroid/widget/TextView;
    invoke-static {}, Lcom/nbasdws/zjsj/WebLogin;->access$200()Landroid/widget/TextView;

    move-result-object v1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cookie: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, p0, Lcom/nbasdws/zjsj/WebLogin$8;->val$names:Ljava/lang/String;

    if-nez v0, :cond_27

    const-string v0, ""

    :goto_1b
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 562
    :cond_26
    :goto_26
    return-void

    .line 558
    :cond_27
    iget-object v0, p0, Lcom/nbasdws/zjsj/WebLogin$8;->val$names:Ljava/lang/String;
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_29} :catch_2a

    goto :goto_1b

    .line 560
    :catch_2a
    move-exception v0

    goto :goto_26
.end method
