.class public final Lcom/nbasdws/zjsj/HideBubbleTask;
.super Ljava/lang/Object;
.source "HideBubbleTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final owner:Lcom/nbasdws/zjsj/PetChat;


# direct methods
.method public constructor <init>(Lcom/nbasdws/zjsj/PetChat;)V
    .registers 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/nbasdws/zjsj/HideBubbleTask;->owner:Lcom/nbasdws/zjsj/PetChat;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 11
    iget-object v0, p0, Lcom/nbasdws/zjsj/HideBubbleTask;->owner:Lcom/nbasdws/zjsj/PetChat;

    invoke-virtual {v0}, Lcom/nbasdws/zjsj/PetChat;->doHideBubble()V

    .line 12
    return-void
.end method
