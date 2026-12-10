.class public final Lcom/nbasdws/zjsj/SayTask;
.super Ljava/lang/Object;
.source "SayTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final owner:Lcom/nbasdws/zjsj/PetChat;

.field private final text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/nbasdws/zjsj/PetChat;Ljava/lang/String;)V
    .registers 3

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/nbasdws/zjsj/SayTask;->owner:Lcom/nbasdws/zjsj/PetChat;

    iput-object p2, p0, Lcom/nbasdws/zjsj/SayTask;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 11
    iget-object v0, p0, Lcom/nbasdws/zjsj/SayTask;->owner:Lcom/nbasdws/zjsj/PetChat;

    iget-object v1, p0, Lcom/nbasdws/zjsj/SayTask;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/nbasdws/zjsj/PetChat;->doSay(Ljava/lang/String;)V

    .line 12
    return-void
.end method
