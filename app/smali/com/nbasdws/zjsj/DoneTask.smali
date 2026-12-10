.class public final Lcom/nbasdws/zjsj/DoneTask;
.super Ljava/lang/Object;
.source "DoneTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final err:Ljava/lang/String;

.field private final owner:Lcom/nbasdws/zjsj/PetChat;

.field private final reply:Ljava/lang/String;

.field private final text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/nbasdws/zjsj/PetChat;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/nbasdws/zjsj/DoneTask;->owner:Lcom/nbasdws/zjsj/PetChat;

    .line 15
    iput-object p2, p0, Lcom/nbasdws/zjsj/DoneTask;->text:Ljava/lang/String;

    .line 16
    iput-object p3, p0, Lcom/nbasdws/zjsj/DoneTask;->reply:Ljava/lang/String;

    .line 17
    iput-object p4, p0, Lcom/nbasdws/zjsj/DoneTask;->err:Ljava/lang/String;

    .line 18
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 21
    iget-object v0, p0, Lcom/nbasdws/zjsj/DoneTask;->owner:Lcom/nbasdws/zjsj/PetChat;

    iget-object v1, p0, Lcom/nbasdws/zjsj/DoneTask;->text:Ljava/lang/String;

    iget-object v2, p0, Lcom/nbasdws/zjsj/DoneTask;->reply:Ljava/lang/String;

    iget-object v3, p0, Lcom/nbasdws/zjsj/DoneTask;->err:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/nbasdws/zjsj/PetChat;->finishChat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    return-void
.end method
