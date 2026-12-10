.class Lcom/nbasdws/zjsj/PetBall$1;
.super Ljava/lang/Object;
.source "PetBall.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nbasdws/zjsj/PetBall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nbasdws/zjsj/PetBall;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/PetBall;)V
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/nbasdws/zjsj/PetBall$1;->this$0:Lcom/nbasdws/zjsj/PetBall;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 61
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall$1;->this$0:Lcom/nbasdws/zjsj/PetBall;

    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall$1;->this$0:Lcom/nbasdws/zjsj/PetBall;

    # invokes: Lcom/nbasdws/zjsj/PetBall;->stepFling()V
    invoke-static {v0}, Lcom/nbasdws/zjsj/PetBall;->access$000(Lcom/nbasdws/zjsj/PetBall;)V

    .line 62
    return-void
.end method
