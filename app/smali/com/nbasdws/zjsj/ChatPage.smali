.class public Lcom/nbasdws/zjsj/ChatPage;
.super Ljava/lang/Object;
.source "ChatPage.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static send(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 9
    if-eqz p0, :cond_25

    if-nez p1, :cond_5

    goto :goto_25

    .line 10
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 11
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_10

    return-void

    .line 12
    :cond_10
    const-string v0, "u"

    invoke-static {p0, v0, p1}, Lcom/nbasdws/zjsj/ChatLog;->add(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    :try_start_15
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/nbasdws/zjsj/PageChatTask;

    invoke-direct {v1, p0, p1}, Lcom/nbasdws/zjsj/PageChatTask;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_22} :catch_23

    .line 16
    goto :goto_24

    .line 15
    :catch_23
    move-exception p0

    .line 17
    :goto_24
    return-void

    .line 9
    :cond_25
    :goto_25
    return-void
.end method
