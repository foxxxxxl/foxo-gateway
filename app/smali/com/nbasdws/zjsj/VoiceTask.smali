.class public final Lcom/nbasdws/zjsj/VoiceTask;
.super Ljava/lang/Object;
.source "VoiceTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final TAG:Ljava/lang/String; = "FOXOVoice"


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final owner:Lcom/nbasdws/zjsj/PetChat;

.field private final text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/nbasdws/zjsj/PetChat;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/nbasdws/zjsj/VoiceTask;->ctx:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Lcom/nbasdws/zjsj/VoiceTask;->text:Ljava/lang/String;

    .line 47
    iput-object p3, p0, Lcom/nbasdws/zjsj/VoiceTask;->owner:Lcom/nbasdws/zjsj/PetChat;

    .line 48
    return-void
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 356
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 357
    :cond_5
    const/16 v0, 0xa

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x9

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 358
    const-string v0, "**"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "__"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "`"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 359
    const-string v0, "*"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "#"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ">"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 360
    const-string v0, "\u2026\u2026"

    const-string v1, "\uff0c"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u2026"

    const-string v1, "\uff0c"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 361
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 362
    :goto_5d
    const-string v0, "  "

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_6e

    const-string v0, "  "

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_5d

    .line 363
    :cond_6e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x12c

    if-le v0, v1, :cond_91

    .line 364
    const/16 v0, 0x3002

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v0

    .line 365
    const/16 v2, 0x3c

    if-ge v0, v2, :cond_87

    const v0, 0xff0c

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v0

    .line 366
    :cond_87
    if-ge v0, v2, :cond_8a

    .line 367
    move v0, v1

    :cond_8a
    const/4 v1, 0x0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 369
    :cond_91
    return-object p0
.end method

.method private static hexToBytes(Ljava/lang/String;)[B
    .registers 6

    .line 346
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 347
    new-array v1, v0, [B

    .line 348
    const/4 v2, 0x0

    :goto_9
    if-ge v2, v0, :cond_1f

    .line 349
    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 348
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 351
    :cond_1f
    return-object v1
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 336
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 337
    :cond_4
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 338
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 340
    :goto_d
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_18

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_d

    .line 341
    :cond_18
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 342
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[B
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 303
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    .line 304
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 305
    const/16 p0, 0x3a98

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 306
    const p0, 0xea60

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 307
    const/4 p0, 0x0

    if-nez p3, :cond_1e

    .line 308
    move v0, p0

    goto :goto_1f

    .line 307
    :cond_1e
    array-length v0, p3

    .line 308
    :goto_1f
    move v1, p0

    :goto_20
    if-ge v1, v0, :cond_3d

    .line 309
    if-eqz p4, :cond_3a

    array-length v2, p4

    if-ge v1, v2, :cond_3a

    aget-object v2, p4, v1

    if-eqz v2, :cond_3a

    aget-object v2, p4, v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3a

    .line 310
    aget-object v2, p3, v1

    aget-object v3, p4, v1

    invoke-virtual {p1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    :cond_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 313
    :cond_3d
    if-eqz p2, :cond_5a

    .line 314
    const-string p3, "UTF-8"

    invoke-virtual {p2, p3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    .line 315
    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 316
    array-length p3, p2

    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 317
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    .line 318
    invoke-virtual {p3, p2}, Ljava/io/OutputStream;->write([B)V

    .line 319
    invoke-virtual {p3}, Ljava/io/OutputStream;->flush()V

    .line 320
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V

    .line 322
    :cond_5a
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    .line 323
    const/16 p3, 0xc8

    if-ne p2, p3, :cond_67

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p4

    goto :goto_6b

    :cond_67
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p4

    .line 324
    :goto_6b
    invoke-static {p4}, Lcom/nbasdws/zjsj/VoiceTask;->readAll(Ljava/io/InputStream;)[B

    move-result-object p4

    .line 325
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 326
    if-eq p2, p3, :cond_ac

    .line 327
    if-nez p4, :cond_79

    const-string p1, ""

    goto :goto_80

    :cond_79
    new-instance p1, Ljava/lang/String;

    const-string p3, "UTF-8"

    invoke-direct {p1, p4, p3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 328
    :goto_80
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    const/16 p4, 0xf0

    if-le p3, p4, :cond_8c

    invoke-virtual {p1, p0, p4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 329
    :cond_8c
    const-string p0, "FOXOVoice"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "http "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    const/4 p0, 0x0

    return-object p0

    .line 332
    :cond_ac
    return-object p4
.end method

.method private static ttsDashscope(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 190
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 191
    const-string v1, "text"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 192
    const-string p3, "voice"

    invoke-virtual {v0, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 193
    const-string p1, "language_type"

    const-string p3, "Auto"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 194
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 195
    const-string p3, "model"

    invoke-virtual {p1, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 196
    const-string p2, "input"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 197
    const-string p2, "POST"

    const-string p3, "https://dashscope.aliyuncs.com/api/v1/services/aigc/multimodal-generation/generation"

    .line 199
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Authorization"

    const-string v1, "Content-Type"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bearer "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string p0, "application/json"

    const/4 v3, 0x1

    aput-object p0, v1, v3

    .line 197
    invoke-static {p2, p3, p1, v0, v1}, Lcom/nbasdws/zjsj/VoiceTask;->send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[B

    move-result-object p0

    .line 202
    const/4 p1, 0x0

    if-nez p0, :cond_59

    return-object p1

    .line 203
    :cond_59
    new-instance p2, Lorg/json/JSONObject;

    new-instance p3, Ljava/lang/String;

    const-string v0, "UTF-8"

    invoke-direct {p3, p0, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p2, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 204
    const-string p0, "output"

    invoke-virtual {p2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 205
    if-nez p0, :cond_6e

    return-object p1

    .line 206
    :cond_6e
    const-string p2, "audio"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 207
    if-nez p0, :cond_77

    return-object p1

    .line 208
    :cond_77
    const-string p2, "data"

    const-string p3, ""

    invoke-virtual {p0, p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 209
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    const/16 v0, 0x20

    if-le p3, v0, :cond_8d

    .line 211
    :try_start_87
    invoke-static {p2, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p2
    :try_end_8b
    .catch Ljava/lang/Throwable; {:try_start_87 .. :try_end_8b} :catch_8c

    return-object p2

    .line 212
    :catch_8c
    move-exception p2

    .line 215
    :cond_8d
    const-string p2, "url"

    const-string p3, ""

    invoke-virtual {p0, p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 216
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    const/16 p3, 0xa

    if-ge p2, p3, :cond_9e

    return-object p1

    .line 217
    :cond_9e
    const-string p2, "GET"

    new-array p3, v2, [Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/String;

    invoke-static {p2, p0, p1, p3, v0}, Lcom/nbasdws/zjsj/VoiceTask;->send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static ttsElevenlabs(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://api.elevenlabs.io/v1/text-to-speech/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "UTF-8"

    .line 223
    invoke-static {p1, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "?output_format=mp3_44100_128"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 224
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 225
    const-string v1, "stability"

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 226
    const-string v1, "similarity_boost"

    const-wide/high16 v2, 0x3fe8000000000000L    # 0.75

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 227
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 228
    const-string v2, "text"

    invoke-virtual {v1, v2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 229
    const-string p3, "model_id"

    invoke-virtual {v1, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 230
    const-string p2, "voice_settings"

    invoke-virtual {v1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 231
    const-string p2, "POST"

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "xi-api-key"

    const-string v1, "Content-Type"

    const-string v2, "Accept"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string p0, "application/json"

    const/4 v2, 0x1

    aput-object p0, v1, v2

    const-string p0, "audio/mpeg"

    const/4 v2, 0x2

    aput-object p0, v1, v2

    invoke-static {p2, p1, p3, v0, v1}, Lcom/nbasdws/zjsj/VoiceTask;->send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static ttsFish(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 139
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 140
    const-string v1, "text"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 141
    const-string p3, "reference_id"

    invoke-virtual {v0, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 142
    const-string p1, "format"

    const-string p3, "mp3"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 143
    const-string p1, "POST"

    const-string p3, "https://api.fish.audio/v1/tts"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Authorization"

    const-string v2, "Content-Type"

    const-string v3, "model"

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bearer "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const-string p0, "application/json"

    const/4 v3, 0x1

    aput-object p0, v2, v3

    const/4 p0, 0x2

    aput-object p2, v2, p0

    invoke-static {p1, p3, v0, v1, v2}, Lcom/nbasdws/zjsj/VoiceTask;->send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static ttsMinimax(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 150
    nop

    .line 151
    nop

    .line 152
    const/16 v0, 0x7c

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 153
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-lez v0, :cond_1f

    .line 154
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 155
    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_20

    .line 157
    :cond_1f
    move-object v4, v3

    :goto_20
    const-string v0, "https://api.minimax.chat/v1/t2a_v2"

    .line 158
    if-eqz v4, :cond_44

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_44

    .line 159
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "?GroupId="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "UTF-8"

    invoke-static {v4, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 161
    :cond_44
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 162
    const-string v5, "voice_id"

    invoke-virtual {v4, v5, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 163
    const-string p1, "speed"

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v4, p1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 164
    const-string p1, "vol"

    invoke-virtual {v4, p1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 165
    const-string p1, "pitch"

    invoke-virtual {v4, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 166
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 167
    const-string v5, "sample_rate"

    const/16 v6, 0x7d00

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 168
    const-string v5, "bitrate"

    const v6, 0x1f400

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 169
    const-string v5, "format"

    const-string v6, "mp3"

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 170
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 171
    const-string v6, "model"

    invoke-virtual {v5, v6, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 172
    const-string p2, "text"

    invoke-virtual {v5, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 173
    const-string p2, "stream"

    invoke-virtual {v5, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 174
    const-string p2, "voice_setting"

    invoke-virtual {v5, p2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 175
    const-string p2, "audio_setting"

    invoke-virtual {v5, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 176
    const-string p1, "POST"

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "Authorization"

    const-string v4, "Content-Type"

    filled-new-array {p3, v4}, [Ljava/lang/String;

    move-result-object p3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Bearer "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v4, v2

    const-string p0, "application/json"

    aput-object p0, v4, v1

    invoke-static {p1, v0, p2, p3, v4}, Lcom/nbasdws/zjsj/VoiceTask;->send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[B

    move-result-object p0

    .line 179
    if-nez p0, :cond_c7

    return-object v3

    .line 180
    :cond_c7
    new-instance p1, Lorg/json/JSONObject;

    new-instance p2, Ljava/lang/String;

    const-string p3, "UTF-8"

    invoke-direct {p2, p0, p3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 181
    const-string p0, "data"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 182
    if-nez p0, :cond_dc

    return-object v3

    .line 183
    :cond_dc
    const-string p1, "audio"

    const-string p2, ""

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 184
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p2, 0x10

    if-ge p1, p2, :cond_ed

    return-object v3

    .line 185
    :cond_ed
    invoke-static {p0}, Lcom/nbasdws/zjsj/VoiceTask;->hexToBytes(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static ttsSiliconflow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 283
    nop

    .line 284
    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 285
    :cond_1d
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 286
    const-string v1, "model"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 287
    const-string p2, "input"

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 288
    const-string p2, "voice"

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 289
    const-string p1, "response_format"

    const-string p2, "mp3"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 290
    const-string p1, "sample_rate"

    const p2, 0xac44

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 291
    const-string p1, "speed"

    const-wide/high16 p2, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 292
    const-string p1, "gain"

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 293
    const-string p1, "stream"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 294
    const-string p1, "POST"

    const-string p3, "https://api.siliconflow.cn/v1/audio/speech"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Authorization"

    const-string v2, "Content-Type"

    const-string v3, "Accept"

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bearer "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, p2

    const/4 p0, 0x1

    const-string p2, "application/json"

    aput-object p2, v2, p0

    const/4 p0, 0x2

    const-string p2, "audio/mpeg"

    aput-object p2, v2, p0

    invoke-static {p1, p3, v0, v1, v2}, Lcom/nbasdws/zjsj/VoiceTask;->send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static ttsVolc(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 238
    const-string v0, ""

    .line 239
    nop

    .line 240
    const/16 v1, 0x7c

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 241
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_1e

    .line 242
    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 243
    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 245
    :cond_1e
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 246
    const-string v4, "appid"

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 247
    const-string v0, "token"

    invoke-virtual {v1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 248
    const-string v0, "cluster"

    invoke-virtual {v1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 249
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 250
    const-string v0, "uid"

    const-string v4, "foxo"

    invoke-virtual {p2, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 251
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 252
    const-string v4, "voice_type"

    invoke-virtual {v0, v4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 253
    const-string p1, "encoding"

    const-string v4, "mp3"

    invoke-virtual {v0, p1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 254
    const-string p1, "speed_ratio"

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, p1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 255
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 256
    const-string v4, "reqid"

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 257
    const-string v4, "text"

    invoke-virtual {p1, v4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 258
    const-string p3, "operation"

    const-string v4, "query"

    invoke-virtual {p1, p3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 259
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    .line 260
    const-string v4, "app"

    invoke-virtual {p3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 261
    const-string v1, "user"

    invoke-virtual {p3, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 262
    const-string p2, "audio"

    invoke-virtual {p3, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 263
    const-string p2, "request"

    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 264
    const-string p1, "POST"

    const-string p2, "https://openspeech.bytedance.com/api/v1/tts"

    invoke-virtual {p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "Authorization"

    const-string v1, "Content-Type"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bearer;"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, v3

    const-string p0, "application/json"

    aput-object p0, v1, v2

    invoke-static {p1, p2, p3, v0, v1}, Lcom/nbasdws/zjsj/VoiceTask;->send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[B

    move-result-object p0

    .line 267
    const/4 p1, 0x0

    if-nez p0, :cond_bf

    return-object p1

    .line 268
    :cond_bf
    new-instance p2, Lorg/json/JSONObject;

    new-instance p3, Ljava/lang/String;

    const-string v0, "UTF-8"

    invoke-direct {p3, p0, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p2, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 269
    const-string p0, "data"

    const-string p3, ""

    invoke-virtual {p2, p0, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 270
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p3

    const/16 v0, 0x20

    if-ge p3, v0, :cond_109

    .line 271
    const-string p0, "FOXOVoice"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "volc resp "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "code"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "message"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    return-object p1

    .line 274
    :cond_109
    invoke-static {p0, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 51
    nop

    .line 52
    nop

    .line 54
    const/4 v0, 0x0

    :try_start_3
    iget-object v1, p0, Lcom/nbasdws/zjsj/VoiceTask;->ctx:Landroid/content/Context;

    if-eqz v1, :cond_17b

    iget-object v1, p0, Lcom/nbasdws/zjsj/VoiceTask;->owner:Lcom/nbasdws/zjsj/PetChat;

    if-nez v1, :cond_d

    goto/16 :goto_17b

    .line 55
    :cond_d
    sget-object v1, Lcom/nbasdws/zjsj/GatewayService;->ttsKey:Ljava/lang/String;

    .line 56
    sget-object v2, Lcom/nbasdws/zjsj/GatewayService;->ttsRef:Ljava/lang/String;

    .line 57
    sget-object v3, Lcom/nbasdws/zjsj/GatewayService;->ttsModel:Ljava/lang/String;

    .line 58
    if-eqz v1, :cond_178

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1d

    goto/16 :goto_178

    .line 59
    :cond_1d
    if-eqz v2, :cond_175

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_27

    goto/16 :goto_175

    .line 60
    :cond_27
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 61
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 62
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_172

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_3d

    goto/16 :goto_172

    .line 64
    :cond_3d
    const-string v4, "fishaudio"

    .line 65
    const-string v5, "s2.1-pro-free"

    .line 66
    if-eqz v3, :cond_5e

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_5e

    .line 67
    const/16 v5, 0x7c

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 68
    if-lez v5, :cond_5d

    .line 69
    const/4 v4, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 70
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_5f

    .line 72
    :cond_5d
    goto :goto_5f

    .line 75
    :cond_5e
    move-object v3, v5

    :goto_5f
    if-eqz v3, :cond_67

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_74

    .line 76
    :cond_67
    const-string v3, "siliconflow"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_72

    const-string v3, "FunAudioLLM/CosyVoice2-0.5B"

    goto :goto_74

    :cond_72
    const-string v3, "s2.1-pro-free"

    .line 79
    :cond_74
    :goto_74
    iget-object v5, p0, Lcom/nbasdws/zjsj/VoiceTask;->text:Ljava/lang/String;

    invoke-static {v5}, Lcom/nbasdws/zjsj/VoiceTask;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 80
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_83

    .line 120
    nop

    .line 126
    nop

    .line 80
    return-void

    .line 82
    :cond_83
    nop

    .line 83
    const-string v6, "minimax"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_91

    .line 84
    invoke-static {v1, v2, v3, v5}, Lcom/nbasdws/zjsj/VoiceTask;->ttsMinimax(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v1

    goto :goto_c9

    .line 85
    :cond_91
    const-string v6, "dashscope"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9e

    .line 86
    invoke-static {v1, v2, v3, v5}, Lcom/nbasdws/zjsj/VoiceTask;->ttsDashscope(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v1

    goto :goto_c9

    .line 87
    :cond_9e
    const-string v6, "elevenlabs"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_ab

    .line 88
    invoke-static {v1, v2, v3, v5}, Lcom/nbasdws/zjsj/VoiceTask;->ttsElevenlabs(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v1

    goto :goto_c9

    .line 89
    :cond_ab
    const-string v6, "volc"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b8

    .line 90
    invoke-static {v1, v2, v3, v5}, Lcom/nbasdws/zjsj/VoiceTask;->ttsVolc(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v1

    goto :goto_c9

    .line 91
    :cond_b8
    const-string v6, "siliconflow"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c5

    .line 92
    invoke-static {v1, v2, v3, v5}, Lcom/nbasdws/zjsj/VoiceTask;->ttsSiliconflow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v1

    goto :goto_c9

    .line 94
    :cond_c5
    invoke-static {v1, v2, v3, v5}, Lcom/nbasdws/zjsj/VoiceTask;->ttsFish(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v1

    .line 96
    :goto_c9
    if-eqz v1, :cond_16f

    array-length v2, v1

    const/16 v3, 0x200

    if-ge v2, v3, :cond_d2

    goto/16 :goto_16f

    .line 97
    :cond_d2
    const-string v2, "FOXOVoice"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "tts ok vendor="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " bytes="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/nbasdws/zjsj/VoiceTask;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "pet_tts.mp3"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_fe
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_fe} :catch_181
    .catchall {:try_start_3 .. :try_end_fe} :catchall_17e

    .line 100
    :try_start_fe
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 101
    invoke-virtual {v3, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 102
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    .line 103
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 105
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V
    :try_end_111
    .catch Ljava/lang/Throwable; {:try_start_fe .. :try_end_111} :catch_16d
    .catchall {:try_start_fe .. :try_end_111} :catchall_1a9

    .line 106
    :try_start_111
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 107
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepare()V

    .line 108
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    .line 109
    if-gtz v0, :cond_12f

    const/16 v0, 0x1f40

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    mul-int/lit16 v3, v3, 0x8c

    add-int/lit16 v3, v3, 0x384

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 110
    :cond_12f
    iget-object v3, p0, Lcom/nbasdws/zjsj/VoiceTask;->owner:Lcom/nbasdws/zjsj/PetChat;

    invoke-virtual {v3, v0}, Lcom/nbasdws/zjsj/PetChat;->postMouth(I)V

    .line 111
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V
    :try_end_137
    .catch Ljava/lang/Throwable; {:try_start_111 .. :try_end_137} :catch_168
    .catchall {:try_start_111 .. :try_end_137} :catchall_163

    .line 113
    int-to-long v3, v0

    const-wide/16 v5, 0x190

    add-long/2addr v3, v5

    :try_start_13b
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_13e
    .catch Ljava/lang/Throwable; {:try_start_13b .. :try_end_13e} :catch_13f
    .catchall {:try_start_13b .. :try_end_13e} :catchall_163

    .line 115
    goto :goto_140

    .line 114
    :catch_13f
    move-exception v3

    .line 116
    :goto_140
    :try_start_140
    const-string v3, "FOXOVoice"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "played ms="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_156
    .catch Ljava/lang/Throwable; {:try_start_140 .. :try_end_156} :catch_168
    .catchall {:try_start_140 .. :try_end_156} :catchall_163

    .line 120
    if-eqz v1, :cond_15d

    .line 122
    :try_start_158
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V
    :try_end_15b
    .catch Ljava/lang/Throwable; {:try_start_158 .. :try_end_15b} :catch_15c

    .line 124
    goto :goto_15d

    .line 123
    :catch_15c
    move-exception v0

    .line 126
    :cond_15d
    :goto_15d
    if-eqz v2, :cond_1a8

    .line 128
    :try_start_15f
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_162
    .catch Ljava/lang/Throwable; {:try_start_15f .. :try_end_162} :catch_1a6

    goto :goto_1a5

    .line 120
    :catchall_163
    move-exception v0

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    goto :goto_1aa

    .line 117
    :catch_168
    move-exception v0

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    goto :goto_183

    :catch_16d
    move-exception v1

    goto :goto_183

    .line 120
    :cond_16f
    :goto_16f
    nop

    .line 126
    nop

    .line 96
    return-void

    .line 120
    :cond_172
    :goto_172
    nop

    .line 126
    nop

    .line 62
    return-void

    .line 120
    :cond_175
    :goto_175
    nop

    .line 126
    nop

    .line 59
    return-void

    .line 120
    :cond_178
    :goto_178
    nop

    .line 126
    nop

    .line 58
    return-void

    .line 120
    :cond_17b
    :goto_17b
    nop

    .line 126
    nop

    .line 54
    return-void

    .line 120
    :catchall_17e
    move-exception v1

    move-object v2, v0

    goto :goto_1aa

    .line 117
    :catch_181
    move-exception v1

    move-object v2, v0

    .line 118
    :goto_183
    :try_start_183
    const-string v3, "FOXOVoice"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fail "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_199
    .catchall {:try_start_183 .. :try_end_199} :catchall_1a9

    .line 120
    if-eqz v0, :cond_1a0

    .line 122
    :try_start_19b
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_19e
    .catch Ljava/lang/Throwable; {:try_start_19b .. :try_end_19e} :catch_19f

    .line 124
    goto :goto_1a0

    .line 123
    :catch_19f
    move-exception v0

    .line 126
    :cond_1a0
    :goto_1a0
    if-eqz v2, :cond_1a8

    .line 128
    :try_start_1a2
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_1a5
    .catch Ljava/lang/Throwable; {:try_start_1a2 .. :try_end_1a5} :catch_1a6

    .line 130
    :goto_1a5
    goto :goto_1a8

    .line 129
    :catch_1a6
    move-exception v0

    goto :goto_1a5

    .line 133
    :cond_1a8
    :goto_1a8
    return-void

    .line 120
    :catchall_1a9
    move-exception v1

    :goto_1aa
    if-eqz v0, :cond_1b1

    .line 122
    :try_start_1ac
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_1af
    .catch Ljava/lang/Throwable; {:try_start_1ac .. :try_end_1af} :catch_1b0

    .line 124
    goto :goto_1b1

    .line 123
    :catch_1b0
    move-exception v0

    .line 126
    :cond_1b1
    :goto_1b1
    if-eqz v2, :cond_1b8

    .line 128
    :try_start_1b3
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_1b6
    .catch Ljava/lang/Throwable; {:try_start_1b3 .. :try_end_1b6} :catch_1b7

    .line 130
    goto :goto_1b8

    .line 129
    :catch_1b7
    move-exception v0

    .line 132
    :cond_1b8
    :goto_1b8
    throw v1
.end method
