.class public Lcom/nbasdws/zjsj/PageChatTask;
.super Ljava/lang/Object;
.source "PageChatTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/nbasdws/zjsj/PageChatTask;->ctx:Landroid/content/Context;

    .line 15
    iput-object p2, p0, Lcom/nbasdws/zjsj/PageChatTask;->text:Ljava/lang/String;

    .line 16
    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .line 19
    nop

    .line 20
    nop

    .line 21
    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->petChatModel:Ljava/lang/String;

    .line 22
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e

    :cond_c
    const-string v0, "kilo-auto/free"

    .line 24
    :cond_e
    const/4 v1, 0x0

    :try_start_f
    invoke-static {v0}, Lcom/nbasdws/zjsj/PetUpstream;->pool(Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object v0

    .line 25
    iget-object v2, p0, Lcom/nbasdws/zjsj/PageChatTask;->ctx:Landroid/content/Context;

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/nbasdws/zjsj/ChatLog;->msgs(Landroid/content/Context;I)Ljava/util/List;

    move-result-object v2

    .line 26
    const/4 v3, 0x0

    move-object v5, v1

    move v4, v3

    :goto_1e
    array-length v6, v0

    if-ge v4, v6, :cond_97

    .line 27
    aget-object v6, v0, v4

    aget-object v6, v6, v3

    .line 28
    aget-object v7, v0, v4

    const/4 v8, 0x1

    aget-object v7, v7, v8

    .line 29
    aget-object v8, v0, v4

    const/4 v9, 0x2

    aget-object v8, v8, v9
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_2f} :catch_98

    .line 31
    :try_start_2f
    const-string v9, "FOXOChat"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "page try "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " model="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    invoke-static {v6, v7, v8, v2}, Lcom/nbasdws/zjsj/PetChat;->post(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v7

    .line 33
    if-eqz v7, :cond_5d

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_5d

    .line 34
    nop

    .line 35
    nop

    .line 47
    move-object v1, v7

    goto :goto_97

    .line 37
    :cond_5d
    const-string v5, "\u7a7a\u56de\u590d"
    :try_end_5f
    .catch Ljava/lang/Throwable; {:try_start_2f .. :try_end_5f} :catch_60

    .line 42
    goto :goto_94

    .line 38
    :catch_60
    move-exception v5

    .line 39
    :try_start_61
    invoke-virtual {v5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    .line 40
    if-eqz v7, :cond_6d

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_75

    :cond_6d
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    .line 41
    :cond_75
    const-string v5, "FOXOChat"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "page fail "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " -> "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_93
    .catch Ljava/lang/Throwable; {:try_start_61 .. :try_end_93} :catch_98

    .line 26
    move-object v5, v7

    :goto_94
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 47
    :cond_97
    :goto_97
    goto :goto_b1

    .line 44
    :catch_98
    move-exception v0

    .line 45
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 46
    if-eqz v2, :cond_a8

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_a6

    goto :goto_a8

    .line 50
    :cond_a6
    move-object v5, v2

    goto :goto_b1

    .line 46
    :cond_a8
    :goto_a8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 50
    move-object v5, v0

    :goto_b1
    if-eqz v1, :cond_ba

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_ba

    .line 51
    goto :goto_db

    .line 52
    :cond_ba
    if-eqz v5, :cond_d9

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_d9

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5514\u2026\u8fde\u4e0d\u4e0a\u4e86\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_db

    .line 55
    :cond_d9
    const-string v1, "\u5514\u2026\u6ca1\u542c\u5230\u56de\u8bdd"

    .line 57
    :goto_db
    iget-object v0, p0, Lcom/nbasdws/zjsj/PageChatTask;->ctx:Landroid/content/Context;

    const-string v2, "a"

    invoke-static {v0, v2, v1}, Lcom/nbasdws/zjsj/ChatLog;->add(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    const-string v0, "FOXOChat"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "page done len="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " err="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    return-void
.end method
