.class public final Lcom/nbasdws/zjsj/PetUpstream;
.super Ljava/lang/Object;
.source "PetUpstream.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static channel(Ljava/lang/String;)[Ljava/lang/String;
    .registers 2

    .line 16
    const-string v0, "kilo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string p0, "https://api.kilo.ai/api/gateway"

    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 17
    :cond_11
    const-string v0, "blockrun"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string p0, "https://blockrun.ai/api/v1"

    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 18
    :cond_22
    const-string v0, "ovh"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    const-string p0, "https://oai.endpoints.kepler.ai.cloud.ovh.net/v1"

    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 19
    :cond_33
    const-string v0, "llm7"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    const-string p0, "https://api.llm7.io/v1"

    const-string v0, "unused"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 20
    :cond_44
    const-string v0, "pollinations"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    const-string p0, "https://text.pollinations.ai/openai"

    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 21
    :cond_55
    const-string v0, "freeai"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_66

    const-string p0, "https://api.free.ai/v1"

    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 22
    :cond_66
    const-string v0, "aihorde"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_77

    const-string p0, "https://oai.aihorde.net/v1"

    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 23
    :cond_77
    const/4 p0, 0x0

    return-object p0
.end method

.method static ofModel(Ljava/lang/String;)[Ljava/lang/String;
    .registers 4

    .line 49
    if-nez p0, :cond_5

    const-string v0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_9
    invoke-static {v0}, Lcom/nbasdws/zjsj/PetUpstream;->splitChannel(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 50
    if-eqz v0, :cond_1d

    const/4 p0, 0x2

    new-array p0, p0, [Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v2, v0, v1

    aput-object v2, p0, v1

    const/4 v1, 0x1

    aget-object v0, v0, v1

    aput-object v0, p0, v1

    return-object p0

    .line 52
    :cond_1d
    if-nez p0, :cond_22

    const-string p0, ""

    goto :goto_2a

    :cond_22
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 53
    :goto_2a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_32

    return-object v1

    .line 54
    :cond_32
    const-string v0, "kilo-auto/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_43

    const-string p0, "https://api.kilo.ai/api/gateway"

    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 55
    :cond_43
    const-string v0, "openai/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "anthropic/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "google/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "xai/"

    .line 56
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "nvidia/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "cohere/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "poolside/"

    .line 57
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "minimax/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "qwen/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "mistral/"

    .line 58
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "meta/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "tencent/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "xiaomi/"

    .line 59
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11a

    const-string v0, "bytedance"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b4

    goto :goto_11a

    .line 62
    :cond_b4
    const-string v0, "koboldcpp/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c5

    const-string p0, "https://oai.aihorde.net/v1"

    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 63
    :cond_c5
    const-string v0, "qwen7b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_111

    const-string v0, "qwen-coder"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_111

    const-string v0, "qwen3-coder"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_111

    const-string v0, "deepseek-r1"

    .line 64
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_111

    const-string v0, "qwen3-8b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_111

    const-string v0, "mistral"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f6

    goto :goto_111

    .line 67
    :cond_f6
    const-string v0, "openai-fast"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_108

    const-string v0, "pollinations"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_107

    goto :goto_108

    .line 70
    :cond_107
    return-object v1

    .line 68
    :cond_108
    :goto_108
    const-string p0, "https://text.pollinations.ai/openai"

    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 65
    :cond_111
    :goto_111
    const-string p0, "https://api.free.ai/v1"

    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 60
    :cond_11a
    :goto_11a
    const-string p0, "https://blockrun.ai/api/v1"

    const-string v0, ""

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static pool(Ljava/lang/String;)[[Ljava/lang/String;
    .registers 9

    .line 75
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 77
    :goto_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 79
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-lez v1, :cond_55

    .line 80
    invoke-static {p0}, Lcom/nbasdws/zjsj/PetUpstream;->ofModel(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 81
    if-eqz v1, :cond_55

    .line 82
    aget-object v5, v1, v4

    invoke-static {p0, v5}, Lcom/nbasdws/zjsj/PetUpstream;->realModel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 83
    const/4 v5, 0x1

    if-eqz p0, :cond_44

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_44

    const-string v6, "kilo-auto/free"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_44

    .line 84
    new-array v6, v2, [Ljava/lang/String;

    aget-object v7, v1, v4

    aput-object v7, v6, v4

    aget-object v1, v1, v5

    aput-object v1, v6, v5

    aput-object p0, v6, v3

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_55

    .line 86
    :cond_44
    new-array p0, v2, [Ljava/lang/String;

    aget-object v6, v1, v4

    aput-object v6, p0, v4

    aget-object v1, v1, v5

    aput-object v1, p0, v5

    const-string v1, "kilo-auto/free"

    aput-object v1, p0, v3

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    :cond_55
    :goto_55
    const-string p0, "https://api.kilo.ai/api/gateway"

    const-string v1, ""

    const-string v5, "kilo-auto/free"

    filled-new-array {p0, v1, v5}, [Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    const-string p0, "https://blockrun.ai/api/v1"

    const-string v1, ""

    const-string v5, "nvidia/muse-glimmer-30b"

    filled-new-array {p0, v1, v5}, [Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 95
    const-string p0, "https://blockrun.ai/api/v1"

    const-string v1, ""

    const-string v5, "nvidia/nemotron-3.5-bolt"

    filled-new-array {p0, v1, v5}, [Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    const-string p0, "https://api.free.ai/v1"

    const-string v1, ""

    const-string v5, "qwen7b"

    filled-new-array {p0, v1, v5}, [Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 99
    const-string p0, "https://text.pollinations.ai/openai"

    const-string v1, ""

    const-string v5, "openai-fast"

    filled-new-array {p0, v1, v5}, [Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 101
    const-string p0, "https://oai.endpoints.kepler.ai.cloud.ovh.net/v1"

    const-string v1, ""

    const-string v5, "gemma-4-26b-a4b"

    filled-new-array {p0, v1, v5}, [Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    const-string p0, "https://oai.aihorde.net/v1"

    const-string v1, ""

    const-string v5, "koboldcpp/Qwen3-0.6B"

    filled-new-array {p0, v1, v5}, [Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 107
    move v1, v4

    :goto_b6
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v1, v5, :cond_f9

    .line 108
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    .line 109
    if-eqz v5, :cond_f6

    array-length v6, v5

    if-lt v6, v2, :cond_f6

    aget-object v6, v5, v3

    if-eqz v6, :cond_f6

    aget-object v6, v5, v3

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_d4

    goto :goto_f6

    .line 110
    :cond_d4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v7, v5, v4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v5, v3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 111
    invoke-virtual {p0, v6}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f3

    goto :goto_f6

    .line 112
    :cond_f3
    invoke-virtual {p0, v6, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    :cond_f6
    :goto_f6
    add-int/lit8 v1, v1, 0x1

    goto :goto_b6

    .line 114
    :cond_f9
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    new-array v0, v4, [[Ljava/lang/String;

    invoke-interface {p0, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[Ljava/lang/String;

    return-object p0
.end method

.method static realModel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 40
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 41
    :goto_9
    const-string p1, "kilo::"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p1, 0x6

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 42
    :cond_16
    invoke-static {p0}, Lcom/nbasdws/zjsj/PetUpstream;->splitChannel(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 43
    if-eqz p1, :cond_20

    const/4 p0, 0x2

    aget-object p0, p1, p0

    return-object p0

    .line 44
    :cond_20
    return-object p0
.end method

.method private static splitChannel(Ljava/lang/String;)[Ljava/lang/String;
    .registers 6

    .line 28
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 29
    const/4 v1, 0x0

    if-gtz v0, :cond_a

    return-object v1

    .line 30
    :cond_a
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 31
    invoke-static {v3}, Lcom/nbasdws/zjsj/PetUpstream;->channel(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 32
    if-nez v3, :cond_16

    return-object v1

    .line 33
    :cond_16
    const/4 v4, 0x1

    add-int/2addr v0, v4

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 34
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_23

    return-object v1

    .line 35
    :cond_23
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    aget-object v1, v3, v2

    aput-object v1, v0, v2

    aget-object v1, v3, v4

    aput-object v1, v0, v4

    const/4 v1, 0x2

    aput-object p0, v0, v1

    return-object v0
.end method
