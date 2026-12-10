.class Lcom/nbasdws/zjsj/PetBall$5;
.super Ljava/lang/Object;
.source "PetBall.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/PetBall;->build(II)Landroid/widget/FrameLayout;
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

    .line 132
    iput-object p1, p0, Lcom/nbasdws/zjsj/PetBall$5;->this$0:Lcom/nbasdws/zjsj/PetBall;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 135
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetBall$5;->this$0:Lcom/nbasdws/zjsj/PetBall;

    const-string v1, "try{(function(){if(window.PetAPI&&PetAPI.setModel){PetAPI.setModel(\'film/dafy_video\',\'\u5927\u80a5\u9c7c\');}if(window.PetAPI&&PetAPI.setSize){PetAPI.setSize(1,1);}})();}catch(e){}"

    # invokes: Lcom/nbasdws/zjsj/PetBall;->evalJs(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/nbasdws/zjsj/PetBall;->access$300(Lcom/nbasdws/zjsj/PetBall;Ljava/lang/String;)V

    .line 136
    return-void
.end method
