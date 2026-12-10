.class public final Lcom/nbasdws/zjsj/ChatTask;
.super Ljava/lang/Object;
.source "ChatTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final owner:Lcom/nbasdws/zjsj/PetChat;

.field private final text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/nbasdws/zjsj/PetChat;Ljava/lang/String;)V
    .registers 3

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/nbasdws/zjsj/ChatTask;->owner:Lcom/nbasdws/zjsj/PetChat;

    .line 13
    iput-object p2, p0, Lcom/nbasdws/zjsj/ChatTask;->text:Ljava/lang/String;

    .line 14
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 18
    nop

    .line 20
    :try_start_6
    iget-object v1, p0, Lcom/nbasdws/zjsj/ChatTask;->owner:Lcom/nbasdws/zjsj/PetChat;

    iget-object v2, p0, Lcom/nbasdws/zjsj/ChatTask;->text:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/nbasdws/zjsj/PetChat;->streamChat(Ljava/lang/String;Ljava/lang/StringBuilder;)V
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_d} :catch_10

    .line 24
    nop

    .line 25
    const/4 v1, 0x0

    goto :goto_28

    .line 21
    :catch_10
    move-exception v1

    .line 22
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 23
    if-eqz v2, :cond_20

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1e

    goto :goto_20

    .line 25
    :cond_1e
    move-object v1, v2

    goto :goto_28

    .line 23
    :cond_20
    :goto_20
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 25
    :goto_28
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 26
    iget-object v2, p0, Lcom/nbasdws/zjsj/ChatTask;->owner:Lcom/nbasdws/zjsj/PetChat;

    iget-object v3, p0, Lcom/nbasdws/zjsj/ChatTask;->text:Ljava/lang/String;

    invoke-virtual {v2, v3, v0, v1}, Lcom/nbasdws/zjsj/PetChat;->doneFromThread(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    return-void
.end method
