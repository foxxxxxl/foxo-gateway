.class public Lcom/nbasdws/zjsj/ChatLog;
.super Ljava/lang/Object;
.source "ChatLog.java"


# static fields
.field private static final CAP:I = 0x78

.field private static final KEY:Ljava/lang/String; = "log"

.field private static final PREF:Ljava/lang/String; = "pet_chat_log"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized add(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    const-class v0, Lcom/nbasdws/zjsj/ChatLog;

    monitor-enter v0

    .line 27
    if-eqz p0, :cond_7a

    if-nez p2, :cond_8

    goto :goto_7a

    .line 28
    :cond_8
    :try_start_8
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 29
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_77

    if-nez v1, :cond_14

    monitor-exit v0

    return-void

    .line 31
    :cond_14
    :try_start_14
    new-instance v1, Lorg/json/JSONArray;

    invoke-static {p0}, Lcom/nbasdws/zjsj/ChatLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "log"

    const-string v4, "[]"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 32
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 33
    const-string v3, "r"

    const-string v4, "a"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_37

    const-string p1, "a"

    goto :goto_39

    :cond_37
    const-string p1, "u"

    :goto_39
    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 34
    const-string p1, "t"

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x7d0

    if-le v3, v4, :cond_4b

    const/4 v3, 0x0

    invoke-virtual {p2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    :cond_4b
    invoke-virtual {v2, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 35
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 36
    :goto_51
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p1

    const/16 p2, 0x78

    if-le p1, p2, :cond_5e

    invoke-static {v1}, Lcom/nbasdws/zjsj/ChatLog;->dropFirst(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v1

    goto :goto_51

    .line 37
    :cond_5e
    invoke-static {p0}, Lcom/nbasdws/zjsj/ChatLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "log"

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_73
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_73} :catch_74
    .catchall {:try_start_14 .. :try_end_73} :catchall_77

    .line 39
    goto :goto_75

    .line 38
    :catch_74
    move-exception p0

    .line 40
    :goto_75
    monitor-exit v0

    return-void

    .line 26
    :catchall_77
    move-exception p0

    monitor-exit v0

    throw p0

    .line 27
    :cond_7a
    :goto_7a
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized clear(Landroid/content/Context;)V
    .registers 3

    const-class v0, Lcom/nbasdws/zjsj/ChatLog;

    monitor-enter v0

    .line 64
    if-nez p0, :cond_7

    monitor-exit v0

    return-void

    .line 66
    :cond_7
    :try_start_7
    invoke-static {p0}, Lcom/nbasdws/zjsj/ChatLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "log"

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_18} :catch_1c
    .catchall {:try_start_7 .. :try_end_18} :catchall_19

    .line 68
    goto :goto_1d

    .line 63
    :catchall_19
    move-exception p0

    monitor-exit v0

    throw p0

    .line 67
    :catch_1c
    move-exception p0

    .line 69
    :goto_1d
    monitor-exit v0

    return-void
.end method

.method private static dropFirst(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 4

    .line 43
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 45
    const/4 v1, 0x1

    :goto_6
    :try_start_6
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_16

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_13} :catch_18

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 48
    :cond_16
    nop

    .line 49
    return-object v0

    .line 46
    :catch_18
    move-exception p0

    .line 47
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method public static json(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 54
    if-nez p0, :cond_5

    const-string p0, "[]"

    return-object p0

    .line 56
    :cond_5
    :try_start_5
    new-instance v0, Lorg/json/JSONArray;

    invoke-static {p0}, Lcom/nbasdws/zjsj/ChatLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "log"

    const-string v2, "[]"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 57
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_1a} :catch_1b

    return-object p0

    .line 58
    :catch_1b
    move-exception p0

    .line 59
    const-string p0, "[]"

    return-object p0
.end method

.method public static msgs(Landroid/content/Context;I)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I)",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 74
    if-nez p0, :cond_8

    return-object v0

    .line 76
    :cond_8
    :try_start_8
    new-instance v1, Lorg/json/JSONArray;

    invoke-static {p0}, Lcom/nbasdws/zjsj/ChatLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "log"

    const-string v3, "[]"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 77
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p0

    sub-int/2addr p0, p1

    .line 78
    const/4 p1, 0x0

    if-gez p0, :cond_22

    .line 79
    move p0, p1

    :cond_22
    :goto_22
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p0, v2, :cond_61

    .line 80
    invoke-virtual {v1, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 81
    if-nez v2, :cond_2f

    goto :goto_5e

    .line 82
    :cond_2f
    const-string v3, "r"

    const-string v4, "u"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 83
    const-string v4, "t"

    const-string v5, ""

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 84
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_46

    goto :goto_5e

    .line 85
    :cond_46
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "a"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_54

    const-string v3, "assistant"

    goto :goto_56

    :cond_54
    const-string v3, "user"

    :goto_56
    aput-object v3, v4, p1

    const/4 v3, 0x1

    aput-object v2, v4, v3

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5e
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_5e} :catch_62

    .line 79
    :goto_5e
    add-int/lit8 p0, p0, 0x1

    goto :goto_22

    .line 88
    :cond_61
    goto :goto_63

    .line 87
    :catch_62
    move-exception p0

    .line 89
    :goto_63
    return-object v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 23
    const-string v0, "pet_chat_log"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
