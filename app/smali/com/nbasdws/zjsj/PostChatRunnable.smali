.class Lcom/nbasdws/zjsj/PostChatRunnable;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Lcom/nbasdws/zjsj/MainActivity;

.field private final cbName:Ljava/lang/String;

.field private final maxTokens:I

.field private final payloadJson:Ljava/lang/String;

.field private final ui:Landroid/os/Handler;

.field private final url:Ljava/lang/String;

.field private final web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;Landroid/webkit/WebView;Ljava/lang/String;I)V
    .registers 8

    .line 318
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 319
    iput-object p1, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iput-object p2, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->url:Ljava/lang/String;

    iput-object p3, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->cbName:Ljava/lang/String;

    iput-object p4, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->ui:Landroid/os/Handler;

    iput-object p5, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->web:Landroid/webkit/WebView;

    .line 320
    iput-object p6, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->payloadJson:Ljava/lang/String;

    iput p7, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->maxTokens:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    const-string v0, "content"

    const-string v1, "reasoning_content"

    const-string v2, "tool_choice"

    const-string v3, "max_tokens"

    const/4 v4, 0x0

    .line 326
    :try_start_9
    new-instance v5, Lorg/json/JSONObject;

    iget-object v6, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->payloadJson:Ljava/lang/String;

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v6, "stream"

    const/4 v7, 0x1

    .line 327
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 328
    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_21

    iget v6, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->maxTokens:I

    invoke-virtual {v5, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_21
    const-string v3, "tools"

    .line 329
    invoke-static {}, Lcom/nbasdws/zjsj/Api;->fingerprintTools()Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 330
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_35

    const-string v3, "auto"

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 331
    :cond_35
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    const-string v3, "chat"

    .line 332
    invoke-static {v3}, Lcom/nbasdws/zjsj/Api;->sessionId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 333
    new-instance v5, Ljava/net/URL;

    iget-object v6, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->url:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    check-cast v5, Ljava/net/HttpURLConnection;
    :try_end_52
    .catchall {:try_start_9 .. :try_end_52} :catchall_186

    :try_start_52
    const-string v4, "POST"

    .line 334
    invoke-virtual {v5, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v4, 0x4e20

    .line 335
    invoke-virtual {v5, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v4, 0x493e0

    .line 336
    invoke-virtual {v5, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 337
    invoke-virtual {v5, v7}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 338
    array-length v4, v2

    invoke-virtual {v5, v4}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    const-string v4, "content-type"

    const-string v6, "application/json"

    .line 339
    invoke-virtual {v5, v4, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "authorization"

    const-string v6, "Bearer public"

    .line 340
    invoke-virtual {v5, v4, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "user-agent"

    const-string v6, "opencode/latest/2.0.26/cli"

    .line 341
    invoke-virtual {v5, v4, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "x-opencode-client"

    const-string v6, "cli"

    .line 342
    invoke-virtual {v5, v4, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "x-opencode-session"

    .line 343
    invoke-virtual {v5, v4, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "x-opencode-session-id"

    .line 344
    invoke-virtual {v5, v4, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "x-session-affinity"

    .line 345
    invoke-virtual {v5, v4, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "x-session-id"

    .line 346
    invoke-virtual {v5, v4, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "x-opencode-project"

    const-string v4, "global"

    .line 347
    invoke-virtual {v5, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "accept"

    const-string v4, "text/event-stream"

    .line 348
    invoke-virtual {v5, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    .line 350
    invoke-virtual {v3, v2}, Ljava/io/OutputStream;->write([B)V

    .line 351
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V

    .line 352
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 353
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 354
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 355
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v6, 0x190

    if-lt v2, v6, :cond_d3

    .line 357
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/nbasdws/zjsj/MainActivity;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_15d

    .line 359
    :cond_d3
    new-instance v6, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v8, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 361
    :catch_e3
    :cond_e3
    :goto_e3
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_15a

    .line 362
    iget-object v8, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-boolean v8, v8, Lcom/nbasdws/zjsj/MainActivity;->chatAborted:Z

    if-eqz v8, :cond_f0

    goto :goto_15a

    :cond_f0
    const-string v8, "data:"

    .line 363
    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_f9

    goto :goto_e3

    :cond_f9
    const/4 v8, 0x5

    .line 364
    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 365
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_e3

    const-string v8, "[DONE]"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_10e
    .catchall {:try_start_52 .. :try_end_10e} :catchall_183

    if-eqz v8, :cond_111

    goto :goto_e3

    .line 367
    :cond_111
    :try_start_111
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v7, "choices"

    .line 368
    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    if-eqz v7, :cond_e3

    .line 369
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lez v8, :cond_e3

    const/4 v8, 0x0

    .line 370
    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "delta"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_e3

    .line 372
    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8
    :try_end_135
    .catch Ljava/lang/Exception; {:try_start_111 .. :try_end_135} :catch_e3
    .catchall {:try_start_111 .. :try_end_135} :catchall_183

    const-string v9, ""

    if-nez v8, :cond_146

    .line 373
    :try_start_139
    invoke-virtual {v7, v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 374
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_146

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 376
    :cond_146
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_e3

    .line 377
    invoke-virtual {v7, v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 378
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_e3

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_159
    .catch Ljava/lang/Exception; {:try_start_139 .. :try_end_159} :catch_e3
    .catchall {:try_start_139 .. :try_end_159} :catchall_183

    goto :goto_e3

    .line 384
    :cond_15a
    :goto_15a
    :try_start_15a
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V

    .line 386
    :goto_15d
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "code"

    .line 387
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "body"

    .line 388
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "reasoning"

    .line 389
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 390
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_17d
    .catchall {:try_start_15a .. :try_end_17d} :catchall_183

    if-eqz v5, :cond_1ad

    .line 394
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_1ad

    :catchall_183
    move-exception v0

    move-object v4, v5

    goto :goto_187

    :catchall_186
    move-exception v0

    .line 392
    :goto_187
    :try_start_187
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"code\":-1,\"body\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1a8
    .catchall {:try_start_187 .. :try_end_1a8} :catchall_1be

    if-eqz v4, :cond_1ad

    .line 394
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 396
    :cond_1ad
    :goto_1ad
    iget-object v1, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/nbasdws/zjsj/CallbackRunnable;

    iget-object v3, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v4, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->cbName:Ljava/lang/String;

    iget-object v5, p0, Lcom/nbasdws/zjsj/PostChatRunnable;->web:Landroid/webkit/WebView;

    invoke-direct {v2, v3, v4, v0, v5}, Lcom/nbasdws/zjsj/CallbackRunnable;-><init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/WebView;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_1be
    move-exception v0

    if-eqz v4, :cond_1c4

    .line 394
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 395
    :cond_1c4
    throw v0
.end method
