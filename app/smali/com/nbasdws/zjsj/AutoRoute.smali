.class public final Lcom/nbasdws/zjsj/AutoRoute;
.super Ljava/lang/Object;
.source "AutoRoute.java"


# static fields
.field private static final COOL:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final COOL_MS:J = 0x1d4c0L

.field public static final ID:Ljava/lang/String; = "foxo-auto"

.field public static final ID_CN:Ljava/lang/String; = "\u4e2d\u6a02FOXO\u81ea\u52a8\u6a21\u578b"

.field private static final KILO_BASE:Ljava/lang/String; = "https://api.kilo.ai/api/gateway/v1"

.field private static MODE:Ljava/lang/String; = null

.field private static final POLLI_BASE:Ljava/lang/String; = "https://text.pollinations.ai/openai"

.field private static final SCORE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation
.end field

.field private static final SEED:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "FOXOAuto"


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 29
    const-string v0, "order"

    sput-object v0, Lcom/nbasdws/zjsj/AutoRoute;->MODE:Ljava/lang/String;

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/nbasdws/zjsj/AutoRoute;->SCORE:Ljava/util/Map;

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/nbasdws/zjsj/AutoRoute;->SEED:Ljava/util/Map;

    .line 40
    const-wide/16 v1, 0x1388

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "nvidia/nemotron-3.5-lightning:free"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    const-wide/16 v1, 0xd48

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "openai-fast"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    const-wide/16 v1, 0xa28

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "openrouter/free"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    const-wide/16 v1, 0x76c

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "kilo-auto/free"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/nbasdws/zjsj/AutoRoute;->COOL:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)J
    .registers 3

    .line 22
    invoke-static {p0}, Lcom/nbasdws/zjsj/AutoRoute;->scoreOf(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static attempt([Ljava/lang/String;Lorg/json/JSONObject;Ljava/io/OutputStream;)I
    .registers 15

    .line 100
    const-string v0, "FOXOAuto"

    const/4 v1, 0x0

    aget-object v2, p0, v1

    .line 101
    const/4 v3, 0x1

    aget-object v4, p0, v3

    const-string v5, ""

    if-nez v4, :cond_d

    move-object v4, v5

    .line 102
    :cond_d
    const/4 v6, 0x2

    aget-object v6, p0, v6

    .line 103
    array-length v7, p0

    const/4 v8, 0x3

    if-le v7, v8, :cond_19

    aget-object p0, p0, v8

    if-eqz p0, :cond_19

    goto :goto_1a

    :cond_19
    move-object p0, v5

    .line 104
    :goto_1a
    nop

    .line 105
    nop

    .line 106
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 108
    const/4 v9, 0x0

    :try_start_21
    new-instance v10, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v10, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 109
    const-string p1, "model"

    invoke-virtual {v10, p1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 110
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "/+$"

    invoke-virtual {v2, v11, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "/chat/completions"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 111
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_53
    .catchall {:try_start_21 .. :try_end_53} :catchall_176

    .line 112
    :try_start_53
    const-string v2, "POST"

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 113
    const/16 v2, 0x1770

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 114
    const v2, 0xafc8

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 115
    invoke-virtual {p1, v3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 116
    const-string v2, "Content-Type"

    const-string v5, "application/json"

    invoke-virtual {p1, v2, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    const-string v2, "Accept"

    const-string v5, "text/event-stream, application/json"

    invoke-virtual {p1, v2, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_92

    const-string v2, "Authorization"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Bearer "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    :cond_92
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_9d

    const-string v2, "Cookie"

    invoke-virtual {p1, v2, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    :cond_9d
    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "UTF-8"

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 122
    array-length v2, p0

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 123
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    .line 124
    invoke-virtual {v2, p0}, Ljava/io/OutputStream;->write([B)V

    .line 125
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 126
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 128
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    .line 129
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4
    :try_end_c0
    .catchall {:try_start_53 .. :try_end_c0} :catchall_173

    sub-long/2addr v4, v7

    .line 130
    const/16 v2, 0x190

    const-string v7, "ms"

    const-string v8, " "

    if-lt p0, v2, :cond_105

    .line 131
    :try_start_c9
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f3
    .catchall {:try_start_c9 .. :try_end_f3} :catchall_173

    .line 133
    :try_start_f3
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/nbasdws/zjsj/AutoRoute;->drain(Ljava/io/InputStream;)V
    :try_end_fa
    .catchall {:try_start_f3 .. :try_end_fa} :catchall_fb

    .line 135
    goto :goto_fc

    .line 134
    :catchall_fb
    move-exception p0

    .line 137
    :goto_fc
    :try_start_fc
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_ff
    .catchall {:try_start_fc .. :try_end_ff} :catchall_100

    .line 139
    goto :goto_101

    .line 138
    :catchall_100
    move-exception p0

    .line 140
    :goto_101
    :try_start_101
    invoke-static {v6}, Lcom/nbasdws/zjsj/AutoRoute;->fail(Ljava/lang/String;)V

    .line 141
    return v1

    .line 144
    :cond_105
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    .line 145
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    .line 146
    if-gez v2, :cond_13f

    .line 147
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "empty body "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_131
    .catchall {:try_start_101 .. :try_end_131} :catchall_173

    .line 149
    :try_start_131
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_134
    .catchall {:try_start_131 .. :try_end_134} :catchall_135

    .line 151
    goto :goto_136

    .line 150
    :catchall_135
    move-exception p0

    .line 153
    :goto_136
    :try_start_136
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_139
    .catchall {:try_start_136 .. :try_end_139} :catchall_13a

    .line 155
    goto :goto_13b

    .line 154
    :catchall_13a
    move-exception p0

    .line 156
    :goto_13b
    :try_start_13b
    invoke-static {v6}, Lcom/nbasdws/zjsj/AutoRoute;->fail(Ljava/lang/String;)V

    .line 157
    return v1

    .line 159
    :cond_13f
    const-string v7, "text/event-stream"

    const/16 v8, 0xc8

    invoke-static {p2, v8, v7}, Lcom/nbasdws/zjsj/AutoRoute;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;)V
    :try_end_146
    .catchall {:try_start_13b .. :try_end_146} :catchall_173

    .line 160
    nop

    .line 161
    :try_start_147
    invoke-virtual {p2, v2}, Ljava/io/OutputStream;->write(I)V

    .line 162
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 163
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 165
    :goto_151
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-ltz v7, :cond_161

    .line 166
    if-gtz v7, :cond_15a

    goto :goto_151

    .line 167
    :cond_15a
    invoke-virtual {p2, v2, v1, v7}, Ljava/io/OutputStream;->write([BII)V

    .line 168
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_160
    .catchall {:try_start_147 .. :try_end_160} :catchall_16f

    goto :goto_151

    .line 171
    :cond_161
    :try_start_161
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_164
    .catchall {:try_start_161 .. :try_end_164} :catchall_165

    .line 173
    goto :goto_166

    .line 172
    :catchall_165
    move-exception p0

    .line 175
    :goto_166
    :try_start_166
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_169
    .catchall {:try_start_166 .. :try_end_169} :catchall_16a

    .line 177
    goto :goto_16b

    .line 176
    :catchall_16a
    move-exception p0

    .line 178
    :goto_16b
    :try_start_16b
    invoke-static {v6, v4, v5}, Lcom/nbasdws/zjsj/AutoRoute;->ok(Ljava/lang/String;J)V
    :try_end_16e
    .catchall {:try_start_16b .. :try_end_16e} :catchall_16f

    .line 179
    return v3

    .line 180
    :catchall_16f
    move-exception p0

    move-object v9, p1

    move v1, v3

    goto :goto_177

    :catchall_173
    move-exception p0

    move-object v9, p1

    goto :goto_177

    :catchall_176
    move-exception p0

    .line 181
    :goto_177
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "attempt "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " -> "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 183
    if-eqz v9, :cond_19f

    :try_start_199
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_19c
    .catchall {:try_start_199 .. :try_end_19c} :catchall_19d

    goto :goto_19f

    .line 184
    :catchall_19d
    move-exception p0

    goto :goto_1a0

    .line 185
    :cond_19f
    :goto_19f
    nop

    .line 186
    :goto_1a0
    invoke-static {v6}, Lcom/nbasdws/zjsj/AutoRoute;->fail(Ljava/lang/String;)V

    .line 187
    return v1
.end method

.method private static candidates()Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 193
    const-string v0, "https://api.kilo.ai/api/gateway/v1"

    const-string v1, "FOXOAuto"

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 195
    :try_start_9
    sget-object v3, Lcom/nbasdws/zjsj/CustomRoute;->ROUTES:Ljava/util/Map;

    .line 196
    if-nez v3, :cond_e

    return-object v2

    .line 197
    :cond_e
    const-string v4, "\u4e2d\u6a02FOXO\u81ea\u52a8\u6a21\u578b"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 198
    if-eqz v4, :cond_1e

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_27

    :cond_1e
    const-string v4, "foxo-auto"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/util/List;
    :try_end_27
    .catchall {:try_start_9 .. :try_end_27} :catchall_104

    .line 199
    :cond_27
    const/4 v3, 0x3

    const/4 v5, 0x4

    const-string v6, ""

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v4, :cond_b1

    :try_start_30
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_b1

    .line 200
    move v10, v9

    :goto_37
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v11

    if-ge v10, v11, :cond_b1

    .line 201
    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Ljava/lang/String;

    .line 202
    if-eqz v11, :cond_ae

    array-length v12, v11

    const/4 v13, 0x7

    if-lt v12, v13, :cond_ae

    const/4 v12, 0x6

    aget-object v13, v11, v12
    :try_end_4c
    .catchall {:try_start_30 .. :try_end_4c} :catchall_104

    if-nez v13, :cond_4f

    goto :goto_ae

    .line 204
    :cond_4f
    :try_start_4f
    new-instance v13, Lorg/json/JSONObject;

    aget-object v11, v11, v12

    invoke-direct {v13, v11}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 205
    const-string v11, "mode"

    const-string v12, "order"

    invoke-virtual {v13, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    sput-object v11, Lcom/nbasdws/zjsj/AutoRoute;->MODE:Ljava/lang/String;

    .line 206
    const-string v11, "cands"

    invoke-virtual {v13, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 207
    if-nez v11, :cond_69

    goto :goto_ae

    .line 208
    :cond_69
    move v4, v9

    :goto_6a
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v4, v10, :cond_a6

    .line 209
    invoke-virtual {v11, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 210
    if-nez v10, :cond_77

    goto :goto_a3

    .line 211
    :cond_77
    const-string v12, "url"

    invoke-virtual {v10, v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 212
    const-string v13, "key"

    invoke-virtual {v10, v13, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 213
    const-string v14, "model"

    invoke-virtual {v10, v14, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 214
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v14

    if-eqz v14, :cond_a3

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_96

    goto :goto_a3

    .line 215
    :cond_96
    new-array v14, v5, [Ljava/lang/String;

    aput-object v12, v14, v9

    aput-object v13, v14, v8

    aput-object v10, v14, v7

    aput-object v6, v14, v3

    invoke-interface {v2, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_a3
    .catchall {:try_start_4f .. :try_end_a3} :catchall_a7

    .line 208
    :cond_a3
    :goto_a3
    add-int/lit8 v4, v4, 0x1

    goto :goto_6a

    .line 219
    :cond_a6
    goto :goto_b1

    .line 217
    :catchall_a7
    move-exception v4

    .line 218
    :try_start_a8
    const-string v10, "bad cands"

    invoke-static {v1, v10, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 220
    goto :goto_b1

    .line 200
    :cond_ae
    :goto_ae
    add-int/lit8 v10, v10, 0x1

    goto :goto_37

    .line 223
    :cond_b1
    :goto_b1
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_103

    .line 227
    new-array v4, v5, [[Ljava/lang/String;

    new-array v10, v7, [Ljava/lang/String;

    aput-object v0, v10, v9

    const-string v11, "openrouter/free"

    aput-object v11, v10, v8

    aput-object v10, v4, v9

    new-array v10, v7, [Ljava/lang/String;

    aput-object v0, v10, v9

    const-string v11, "kilo-auto/free"

    aput-object v11, v10, v8

    aput-object v10, v4, v8

    new-array v10, v7, [Ljava/lang/String;

    aput-object v0, v10, v9

    const-string v0, "nvidia/nemotron-3.5-lightning:free"

    aput-object v0, v10, v8

    aput-object v10, v4, v7

    new-array v0, v7, [Ljava/lang/String;

    const-string v10, "https://text.pollinations.ai/openai"

    aput-object v10, v0, v9

    const-string v10, "openai-fast"

    aput-object v10, v0, v8

    aput-object v0, v4, v3

    .line 233
    move v0, v9

    :goto_e4
    if-ge v0, v5, :cond_fe

    .line 234
    new-array v10, v5, [Ljava/lang/String;

    aget-object v11, v4, v0

    aget-object v11, v11, v9

    aput-object v11, v10, v9

    aput-object v6, v10, v8

    aget-object v11, v4, v0

    aget-object v11, v11, v8

    aput-object v11, v10, v7

    aput-object v6, v10, v3

    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 233
    add-int/lit8 v0, v0, 0x1

    goto :goto_e4

    .line 236
    :cond_fe
    const-string v0, "no cands from page, use builtin 4"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_103
    .catchall {:try_start_a8 .. :try_end_103} :catchall_104

    .line 240
    :cond_103
    goto :goto_10a

    .line 238
    :catchall_104
    move-exception v0

    .line 239
    const-string v3, "candidates"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 241
    :goto_10a
    return-object v2
.end method

.method private static drain(Ljava/io/InputStream;)V
    .registers 4

    .line 314
    if-nez p0, :cond_3

    return-void

    .line 316
    :cond_3
    const/16 v0, 0x1000

    :try_start_5
    new-array v0, v0, [B

    .line 317
    const/4 v1, 0x0

    .line 318
    :cond_8
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-ltz v2, :cond_14

    .line 319
    add-int/lit8 v1, v1, 0x1

    const/16 v2, 0x40

    if-le v1, v2, :cond_8

    .line 321
    :cond_14
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_18

    .line 323
    goto :goto_19

    .line 322
    :catchall_18
    move-exception p0

    .line 324
    :goto_19
    return-void
.end method

.method private static err(Ljava/io/OutputStream;ILjava/lang/String;)V
    .registers 6

    .line 350
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 351
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 352
    const-string v2, "message"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 353
    const-string p2, "type"

    const-string v2, "foxo_auto"

    invoke-virtual {v1, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 354
    const-string p2, "error"

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 355
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "UTF-8"

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    .line 356
    const-string v0, "application/json"

    invoke-static {p0, p1, v0}, Lcom/nbasdws/zjsj/AutoRoute;->writeHead(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 357
    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 358
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_30
    .catchall {:try_start_0 .. :try_end_30} :catchall_31

    .line 361
    goto :goto_39

    .line 359
    :catchall_31
    move-exception p0

    .line 360
    const-string p1, "FOXOAuto"

    const-string p2, "err"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 362
    :goto_39
    return-void
.end method

.method private static fail(Ljava/lang/String;)V
    .registers 7

    .line 265
    sget-object v0, Lcom/nbasdws/zjsj/AutoRoute;->COOL:Ljava/util/Map;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/32 v3, 0x1d4c0

    add-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    sget-object v0, Lcom/nbasdws/zjsj/AutoRoute;->SCORE:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    .line 267
    if-nez v1, :cond_25

    .line 268
    const/4 v1, 0x2

    new-array v1, v1, [J

    fill-array-data v1, :array_2e

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2d

    .line 270
    :cond_25
    const/4 p0, 0x0

    aget-wide v2, v1, p0

    const-wide/16 v4, 0x3a98

    add-long/2addr v2, v4

    aput-wide v2, v1, p0

    .line 272
    :goto_2d
    return-void

    :array_2e
    .array-data 8
        0x7530
        0x0
    .end array-data
.end method

.method public static handle(Ljava/net/Socket;Lorg/json/JSONObject;Ljava/io/OutputStream;)Z
    .registers 15

    .line 62
    invoke-static {}, Lcom/nbasdws/zjsj/AutoRoute;->candidates()Ljava/util/List;

    move-result-object p0

    .line 63
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    .line 64
    const/16 p0, 0x1f7

    const-string p1, "\u6ca1\u6709\u53ef\u7528\u7684\u5019\u9009\u6a21\u578b\uff1a\u8bf7\u5728\u7f51\u5173\u9875\u542f\u7528 BlockRun / Pollinations / OpenRouter / Kilo"

    invoke-static {p2, p0, p1}, Lcom/nbasdws/zjsj/AutoRoute;->err(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 65
    return v1

    .line 67
    :cond_13
    const-string v0, "speed"

    sget-object v2, Lcom/nbasdws/zjsj/AutoRoute;->MODE:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 68
    invoke-static {p0}, Lcom/nbasdws/zjsj/AutoRoute;->sortByScore(Ljava/util/List;)V

    goto :goto_24

    .line 70
    :cond_21
    invoke-static {p0}, Lcom/nbasdws/zjsj/AutoRoute;->orderByUser(Ljava/util/List;)V

    .line 72
    :goto_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 73
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 74
    const/4 v4, 0x0

    move v5, v4

    :goto_2f
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_a2

    .line 75
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 76
    const-string v7, "FOXOAuto"

    if-lez v5, :cond_56

    .line 77
    const-string v8, ", "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v2

    const-wide/32 v10, 0x11170

    cmp-long v8, v8, v10

    if-lez v8, :cond_56

    .line 79
    const-string p0, "\u603b\u8017\u65f6\u8d85\u9884\u7b97\uff0c\u505c\u6b62\u8f6e\u66ff"

    invoke-static {v7, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    goto :goto_a2

    .line 83
    :cond_56
    const/4 v8, 0x2

    aget-object v9, v6, v8

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "try "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    aget-object v10, v6, v8

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " -> "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    aget-object v10, v6, v4

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-static {v6, p1, p2}, Lcom/nbasdws/zjsj/AutoRoute;->attempt([Ljava/lang/String;Lorg/json/JSONObject;Ljava/io/OutputStream;)I

    move-result v9

    .line 86
    if-eqz v9, :cond_87

    .line 87
    return v1

    .line 89
    :cond_87
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "candidate failed: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    aget-object v6, v6, v8

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    add-int/lit8 v5, v5, 0x1

    goto :goto_2f

    .line 91
    :cond_a2
    :goto_a2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u5019\u9009\u5168\u90e8\u5931\u8d25\uff1a"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x1f6

    invoke-static {p2, p1, p0}, Lcom/nbasdws/zjsj/AutoRoute;->err(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 92
    return v1
.end method

.method public static isAuto(Ljava/lang/String;)Z
    .registers 3

    .line 55
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 56
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 57
    const-string v1, "\u4e2d\u6a02FOXO\u81ea\u52a8\u6a21\u578b"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "foxo-auto"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    :cond_18
    const/4 v0, 0x1

    :cond_19
    return v0
.end method

.method private static ok(Ljava/lang/String;J)V
    .registers 13

    .line 252
    sget-object v0, Lcom/nbasdws/zjsj/AutoRoute;->COOL:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    const-wide/16 v0, 0x1

    cmp-long v2, p1, v0

    if-gez v2, :cond_c

    move-wide p1, v0

    .line 254
    :cond_c
    const-wide/32 v2, 0xea60

    cmp-long v4, p1, v2

    if-lez v4, :cond_14

    move-wide p1, v2

    .line 255
    :cond_14
    sget-object v2, Lcom/nbasdws/zjsj/AutoRoute;->SCORE:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [J

    .line 256
    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_2b

    .line 257
    const/4 v3, 0x2

    new-array v3, v3, [J

    aput-wide p1, v3, v5

    aput-wide v0, v3, v4

    invoke-interface {v2, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_38

    .line 259
    :cond_2b
    aget-wide v6, v3, v5

    const-wide/16 v8, 0x3

    mul-long/2addr v6, v8

    add-long/2addr v6, p1

    const-wide/16 p0, 0x4

    div-long/2addr v6, p0

    aput-wide v6, v3, v5

    .line 260
    aput-wide v0, v3, v4

    .line 262
    :goto_38
    return-void
.end method

.method private static orderByUser(Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 296
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 297
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 298
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 299
    const/4 v4, 0x0

    move v5, v4

    :goto_10
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_40

    .line 300
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 301
    sget-object v7, Lcom/nbasdws/zjsj/AutoRoute;->COOL:Ljava/util/Map;

    const/4 v8, 0x2

    aget-object v8, v6, v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    .line 302
    if-eqz v7, :cond_33

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v7, v7, v0

    if-lez v7, :cond_33

    const/4 v7, 0x1

    goto :goto_34

    :cond_33
    move v7, v4

    .line 303
    :goto_34
    if-eqz v7, :cond_3a

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    :cond_3a
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 299
    :goto_3d
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    .line 305
    :cond_40
    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 306
    invoke-interface {p0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 307
    invoke-interface {p0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 308
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_71

    .line 309
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "cooling: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u4e2a\u5019\u9009\u4e0a\u6b21\u5931\u8d25\uff0c\u672c\u8f6e\u6392\u5230\u961f\u5c3e"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "FOXOAuto"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    :cond_71
    return-void
.end method

.method private static reason(I)Ljava/lang/String;
    .registers 2

    .line 327
    const/16 v0, 0xc8

    if-ne p0, v0, :cond_7

    const-string p0, "OK"

    return-object p0

    .line 328
    :cond_7
    const/16 v0, 0x190

    if-ne p0, v0, :cond_e

    const-string p0, "Bad Request"

    return-object p0

    .line 329
    :cond_e
    const/16 v0, 0x191

    if-ne p0, v0, :cond_15

    const-string p0, "Unauthorized"

    return-object p0

    .line 330
    :cond_15
    const/16 v0, 0x194

    if-ne p0, v0, :cond_1c

    const-string p0, "Not Found"

    return-object p0

    .line 331
    :cond_1c
    const/16 v0, 0x1f7

    if-ne p0, v0, :cond_23

    const-string p0, "Service Unavailable"

    return-object p0

    .line 332
    :cond_23
    const/16 v0, 0x1f6

    if-ne p0, v0, :cond_2a

    const-string p0, "Bad Gateway"

    return-object p0

    .line 333
    :cond_2a
    const-string p0, "Error"

    return-object p0
.end method

.method private static scoreOf(Ljava/lang/String;)J
    .registers 4

    .line 245
    sget-object v0, Lcom/nbasdws/zjsj/AutoRoute;->SCORE:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 246
    if-eqz v0, :cond_e

    const/4 p0, 0x0

    aget-wide v1, v0, p0

    return-wide v1

    .line 247
    :cond_e
    sget-object v0, Lcom/nbasdws/zjsj/AutoRoute;->SEED:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    .line 248
    if-nez p0, :cond_1b

    const-wide/16 v0, 0x7d0

    goto :goto_1f

    :cond_1b
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    :goto_1f
    return-wide v0
.end method

.method private static sortByScore(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 278
    const-string v0, "FOXOAuto"

    :try_start_2
    new-instance v1, Lcom/nbasdws/zjsj/AutoRoute$1;

    invoke-direct {v1}, Lcom/nbasdws/zjsj/AutoRoute$1;-><init>()V

    invoke-static {p0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 287
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "speed order:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 288
    const/4 v2, 0x0

    :goto_12
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_43

    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    const/4 v5, 0x2

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x2f

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    aget-object v4, v4, v5

    invoke-static {v4}, Lcom/nbasdws/zjsj/AutoRoute;->scoreOf(Ljava/lang/String;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 289
    :cond_43
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4a
    .catchall {:try_start_2 .. :try_end_4a} :catchall_4b

    .line 292
    goto :goto_51

    .line 290
    :catchall_4b
    move-exception p0

    .line 291
    const-string v1, "sortByScore"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 293
    :goto_51
    return-void
.end method

.method private static writeHead(Ljava/io/OutputStream;ILjava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 338
    const-string v1, "HTTP/1.1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/nbasdws/zjsj/AutoRoute;->reason(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\r\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 339
    const-string p1, "Content-Type: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    const-string p1, "Cache-Control: no-cache\r\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 341
    const-string p1, "Access-Control-Allow-Origin: *\r\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 342
    const-string p1, "Connection: close\r\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 343
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 344
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 345
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 346
    return-void
.end method
