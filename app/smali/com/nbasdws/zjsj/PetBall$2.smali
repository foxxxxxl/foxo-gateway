.class Lcom/nbasdws/zjsj/PetBall$2;
.super Ljava/lang/Object;
.source "PetBall.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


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

    .line 65
    iput-object p1, p0, Lcom/nbasdws/zjsj/PetBall$2;->this$0:Lcom/nbasdws/zjsj/PetBall;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v1, v2}, Lcom/nbasdws/zjsj/PetGeom;->insideShifted(FF)Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x0

    goto :goto_17

    :cond_16
    const/4 v0, 0x1

    :goto_17
    invoke-static {v0}, Lcom/nbasdws/zjsj/PetGeom;->mark(Z)V

    :cond_1a
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall$2;->this$0:Lcom/nbasdws/zjsj/PetBall;

    # invokes: Lcom/nbasdws/zjsj/PetBall;->handleTouch(Landroid/view/MotionEvent;)Z
    invoke-static {v0, p2}, Lcom/nbasdws/zjsj/PetBall;->access$100(Lcom/nbasdws/zjsj/PetBall;Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method
