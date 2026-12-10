.class Lcom/nbasdws/zjsj/PetInstaller$2;
.super Ljava/lang/Object;
.source "PetInstaller.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/PetInstaller;->install(Lcom/nbasdws/zjsj/GatewayService;Landroid/widget/LinearLayout;Landroid/view/View;)Lcom/nbasdws/zjsj/PetBall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$svc:Lcom/nbasdws/zjsj/GatewayService;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/GatewayService;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lcom/nbasdws/zjsj/PetInstaller$2;->val$svc:Lcom/nbasdws/zjsj/GatewayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 65
    :try_start_0
    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->petTapMode:Ljava/lang/String;

    if-eqz v0, :cond_12

    const-string v1, "chat"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/nbasdws/zjsj/PetInstaller$2;->val$svc:Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v0}, Lcom/nbasdws/zjsj/GatewayService;->openPetChat()V

    goto :goto_19

    :cond_12
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetInstaller$2;->val$svc:Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v0}, Lcom/nbasdws/zjsj/GatewayService;->toggleBall()V
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_17} :catch_18

    .line 67
    goto :goto_19

    .line 66
    :catch_18
    move-exception v0

    .line 68
    :goto_19
    return-void
.end method
