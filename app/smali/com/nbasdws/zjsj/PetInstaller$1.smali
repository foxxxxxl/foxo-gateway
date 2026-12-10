.class Lcom/nbasdws/zjsj/PetInstaller$1;
.super Ljava/lang/Object;
.source "PetInstaller.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/PetInstaller;->applySize(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dp:I

.field final synthetic val$p:Lcom/nbasdws/zjsj/PetBall;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/PetBall;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 34
    iput-object p1, p0, Lcom/nbasdws/zjsj/PetInstaller$1;->val$p:Lcom/nbasdws/zjsj/PetBall;

    iput p2, p0, Lcom/nbasdws/zjsj/PetInstaller$1;->val$dp:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 38
    :try_start_0
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetInstaller$1;->val$p:Lcom/nbasdws/zjsj/PetBall;

    iget v1, p0, Lcom/nbasdws/zjsj/PetInstaller$1;->val$dp:I

    invoke-virtual {v0, v1}, Lcom/nbasdws/zjsj/PetBall;->resize(I)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_8

    .line 40
    goto :goto_9

    .line 39
    :catch_8
    move-exception v0

    .line 41
    :goto_9
    return-void
.end method
