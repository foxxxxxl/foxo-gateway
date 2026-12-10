.class public final Lcom/nbasdws/zjsj/PromptInject;
.super Ljava/lang/Object;
.source "PromptInject.java"


# static fields
.field private static volatile sSystem:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    const-string v0, ""

    sput-object v0, Lcom/nbasdws/zjsj/PromptInject;->sSystem:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    return-void
.end method

.method public static apply(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 42
    if-eqz p0, :cond_82

    invoke-static {}, Lcom/nbasdws/zjsj/PromptInject;->enabled()Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_82

    .line 46
    :cond_a
    :try_start_a
    sget-object v0, Lcom/nbasdws/zjsj/PromptInject;->sSystem:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 47
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 48
    const-string v2, "messages"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 49
    if-nez v2, :cond_22

    .line 50
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 54
    :cond_22
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 55
    const/4 v4, 0x0

    move v5, v4

    :goto_29
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_4d

    .line 56
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 57
    if-nez v6, :cond_36

    .line 58
    goto :goto_4a

    .line 60
    :cond_36
    const-string v7, "system"

    const-string v8, "role"

    const-string v9, ""

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_47

    .line 61
    goto :goto_4a

    .line 63
    :cond_47
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 55
    :goto_4a
    add-int/lit8 v5, v5, 0x1

    goto :goto_29

    .line 67
    :cond_4d
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 68
    const-string v5, "role"

    const-string v6, "system"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 69
    const-string v5, "content"

    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 71
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 72
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 73
    :goto_66
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v4, v2, :cond_76

    .line 74
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 73
    add-int/lit8 v4, v4, 0x1

    goto :goto_66

    .line 77
    :cond_76
    const-string v2, "messages"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 78
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_7f
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_7f} :catch_80

    return-object v0

    .line 79
    :catch_80
    move-exception v0

    .line 80
    return-object p0

    .line 43
    :cond_82
    :goto_82
    return-object p0
.end method

.method public static enabled()Z
    .registers 1

    .line 31
    sget-object v0, Lcom/nbasdws/zjsj/PromptInject;->sSystem:Ljava/lang/String;

    .line 32
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public static get()Ljava/lang/String;
    .registers 1

    .line 27
    sget-object v0, Lcom/nbasdws/zjsj/PromptInject;->sSystem:Ljava/lang/String;

    return-object v0
.end method

.method public static set(Ljava/lang/String;)V
    .registers 1

    .line 23
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lcom/nbasdws/zjsj/PromptInject;->sSystem:Ljava/lang/String;

    .line 24
    return-void
.end method
