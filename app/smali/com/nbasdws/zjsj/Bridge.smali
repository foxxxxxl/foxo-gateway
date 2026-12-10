.class Lcom/nbasdws/zjsj/Bridge;
.super Ljava/lang/Object;
.source "MainActivity.java"


# instance fields
.field private final activity:Lcom/nbasdws/zjsj/MainActivity;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/MainActivity;)V
    .registers 2

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    return-void
.end method


# virtual methods
.method public abortChat()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 152
    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/nbasdws/zjsj/MainActivity;->chatAborted:Z

    return-void
.end method

.method public fetchChat(Ljava/lang/String;Ljava/lang/String;)V
    .registers 13
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 146
    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/nbasdws/zjsj/MainActivity;->chatAborted:Z

    .line 147
    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v0, v0, Lcom/nbasdws/zjsj/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v9, Lcom/nbasdws/zjsj/PostChatRunnable;

    iget-object v2, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    const-string v3, "https://opencode.ai/inference/v1/chat/completions"

    iget-object v5, v2, Lcom/nbasdws/zjsj/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v6, v1, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    const/16 v8, 0x1000

    move-object v1, v9

    move-object v4, p2

    move-object v7, p1

    invoke-direct/range {v1 .. v8}, Lcom/nbasdws/zjsj/PostChatRunnable;-><init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;Landroid/webkit/WebView;Ljava/lang/String;I)V

    invoke-interface {v0, v9}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public fetchFeed(Ljava/lang/String;)V
    .registers 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 135
    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v0, v0, Lcom/nbasdws/zjsj/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/nbasdws/zjsj/FeedRunnable;

    iget-object v2, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v3, v2, Lcom/nbasdws/zjsj/MainActivity;->ui:Landroid/os/Handler;

    iget-object v4, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v4, v4, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    invoke-direct {v1, v2, p1, v3, v4}, Lcom/nbasdws/zjsj/FeedRunnable;-><init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;Landroid/os/Handler;Landroid/webkit/WebView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public fetchKiloChat(Ljava/lang/String;Ljava/lang/String;)V
    .registers 13
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 140
    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/nbasdws/zjsj/MainActivity;->chatAborted:Z

    .line 141
    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v0, v0, Lcom/nbasdws/zjsj/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v9, Lcom/nbasdws/zjsj/PostChatRunnable;

    iget-object v2, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    const-string v3, "https://api.kilo.ai/api/gateway/chat/completions"

    iget-object v5, v2, Lcom/nbasdws/zjsj/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v6, v1, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    const/16 v8, 0x2000

    move-object v1, v9

    move-object v4, p2

    move-object v7, p1

    invoke-direct/range {v1 .. v8}, Lcom/nbasdws/zjsj/PostChatRunnable;-><init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;Landroid/webkit/WebView;Ljava/lang/String;I)V

    invoke-interface {v0, v9}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public fetchKiloModels(Ljava/lang/String;)V
    .registers 10
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 130
    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v0, v0, Lcom/nbasdws/zjsj/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lcom/nbasdws/zjsj/HttpGetRunnable;

    iget-object v2, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    const-string v3, "https://api.kilo.ai/api/gateway/models"

    iget-object v5, v2, Lcom/nbasdws/zjsj/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v6, v1, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    move-object v1, v7

    move-object v4, p1

    invoke-direct/range {v1 .. v6}, Lcom/nbasdws/zjsj/HttpGetRunnable;-><init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;Landroid/webkit/WebView;)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public fetchModels(Ljava/lang/String;)V
    .registers 10
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 125
    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v0, v0, Lcom/nbasdws/zjsj/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lcom/nbasdws/zjsj/HttpGetRunnable;

    iget-object v2, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    const-string v3, "https://opencode.ai/inference/v1/models"

    iget-object v5, v2, Lcom/nbasdws/zjsj/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    iget-object v6, v1, Lcom/nbasdws/zjsj/MainActivity;->web:Landroid/webkit/WebView;

    move-object v1, v7

    move-object v4, p1

    invoke-direct/range {v1 .. v6}, Lcom/nbasdws/zjsj/HttpGetRunnable;-><init>(Lcom/nbasdws/zjsj/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;Landroid/webkit/WebView;)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public gwChatClear()V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-static {v0}, Lcom/nbasdws/zjsj/ChatLog;->clear(Landroid/content/Context;)V

    return-void
.end method

.method public gwChatHistory()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-static {v0}, Lcom/nbasdws/zjsj/ChatLog;->json(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gwChatSend(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-static {v0, p1}, Lcom/nbasdws/zjsj/ChatPage;->send(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public gwGetSystemPrompt()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {}, Lcom/nbasdws/zjsj/PromptInject;->get()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gwLanKey()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    :try_start_0
    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->lanKey:Ljava/lang/String;

    if-nez v0, :cond_6

    const-string v0, ""
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_6} :catch_7

    :cond_6
    return-object v0

    :catch_7
    move-exception v0

    const-string v0, ""

    return-object v0
.end method

.method public gwLanUrl()Ljava/lang/String;
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, ""

    :try_start_2
    sget-boolean v1, Lcom/nbasdws/zjsj/GatewayService;->lanEnabled:Z

    if-eqz v1, :cond_c

    sget v1, Lcom/nbasdws/zjsj/GatewayService;->port:I

    invoke-static {v1}, Lcom/nbasdws/zjsj/LanInfo;->url(I)Ljava/lang/String;

    move-result-object v0
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_c} :catch_d

    :cond_c
    return-object v0

    :catch_d
    move-exception v1

    const-string v0, ""

    return-object v0
.end method

.method public gwOpenOverlaySettings()V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "package:"

    .line 215
    :try_start_2
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    .line 217
    invoke-virtual {v0}, Lcom/nbasdws/zjsj/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v0, 0x10000000

    .line 218
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 219
    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-virtual {v0, v1}, Lcom/nbasdws/zjsj/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2a
    .catchall {:try_start_2 .. :try_end_2a} :catchall_2a

    :catchall_2a
    return-void
.end method

.method public gwOverlayPermission()Z
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 209
    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public gwSetModels(Ljava/lang/String;)V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 189
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 190
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/nbasdws/zjsj/GatewayService;->modelsJson:Ljava/lang/String;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_b

    :catch_b
    return-void
.end method

.method public gwSetOverlay(Z)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 196
    sput-boolean p1, Lcom/nbasdws/zjsj/GatewayService;->overlayOn:Z

    .line 197
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    const-class v1, Lcom/nbasdws/zjsj/GatewayService;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "com.nbasdws.zjsj.OVERLAY"

    .line 198
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 199
    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-virtual {v0, p1}, Lcom/nbasdws/zjsj/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public gwSetPetMode(Ljava/lang/String;)V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-nez p1, :cond_4

    const-string p1, "gw"

    :cond_4
    sput-object p1, Lcom/nbasdws/zjsj/GatewayService;->petTapMode:Ljava/lang/String;

    return-void
.end method

.method public gwSetPetModel(Ljava/lang/String;)V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-nez p1, :cond_4

    const-string p1, "kilo-auto/free"

    :cond_4
    sput-object p1, Lcom/nbasdws/zjsj/GatewayService;->petChatModel:Ljava/lang/String;

    invoke-static {p1}, Lcom/nbasdws/zjsj/GatewayService;->notifyChatModel(Ljava/lang/String;)V

    return-void
.end method

.method public gwSetPetPrompt(Ljava/lang/String;)V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    sput-object p1, Lcom/nbasdws/zjsj/GatewayService;->petPrompt:Ljava/lang/String;

    return-void
.end method

.method public gwSetPetSize(I)V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/16 v0, 0x50

    if-ge p1, v0, :cond_5

    move p1, v0

    :cond_5
    const/16 v0, 0x140

    if-le p1, v0, :cond_a

    move p1, v0

    :cond_a
    sput p1, Lcom/nbasdws/zjsj/GatewayService;->petSizeDp:I

    invoke-static {p1}, Lcom/nbasdws/zjsj/PetInstaller;->applySize(I)V

    return-void
.end method

.method public gwSetSystemPrompt(Ljava/lang/String;)V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p1}, Lcom/nbasdws/zjsj/PromptInject;->set(Ljava/lang/String;)V

    return-void
.end method

.method public gwSetTts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    sput-object p1, Lcom/nbasdws/zjsj/GatewayService;->ttsKey:Ljava/lang/String;

    sput-object p2, Lcom/nbasdws/zjsj/GatewayService;->ttsRef:Ljava/lang/String;

    sput-object p3, Lcom/nbasdws/zjsj/GatewayService;->ttsModel:Ljava/lang/String;

    return-void
.end method

.method public gwSetVoice(Z)V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    sput-boolean p1, Lcom/nbasdws/zjsj/GatewayService;->voiceOn:Z

    return-void
.end method

.method public gwStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 157
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    sput p1, Lcom/nbasdws/zjsj/GatewayService;->port:I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_6

    :catch_6
    if-eqz p2, :cond_18

    .line 158
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/nbasdws/zjsj/GatewayService;->localKey:Ljava/lang/String;

    :cond_18
    if-nez p3, :cond_1d

    const-string p1, ""

    goto :goto_21

    .line 159
    :cond_1d
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_21
    sput-object p1, Lcom/nbasdws/zjsj/GatewayService;->lanKey:Ljava/lang/String;

    .line 160
    sput-boolean p4, Lcom/nbasdws/zjsj/GatewayService;->lanEnabled:Z

    .line 161
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    const-class p3, Lcom/nbasdws/zjsj/GatewayService;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "com.nbasdws.zjsj.START"

    .line 162
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    iget-object p2, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-virtual {p2, p1}, Lcom/nbasdws/zjsj/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public gwState()Ljava/lang/String;
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"running\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcom/nbasdws/zjsj/GatewayService;->running:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"port\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/nbasdws/zjsj/GatewayService;->port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"localKey\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/nbasdws/zjsj/GatewayService;->localKey:Ljava/lang/String;

    .line 176
    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"lanKey\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/nbasdws/zjsj/GatewayService;->lanKey:Ljava/lang/String;

    .line 177
    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"lanEnabled\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/nbasdws/zjsj/GatewayService;->lanEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gwStats()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 183
    invoke-static {}, Lcom/nbasdws/zjsj/GatewayService;->gwStatsJson()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gwStop()V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 168
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    const-class v2, Lcom/nbasdws/zjsj/GatewayService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.nbasdws.zjsj.STOP"

    .line 169
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 170
    iget-object v1, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-virtual {v1, v0}, Lcom/nbasdws/zjsj/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public listDir(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p1}, Lcom/nbasdws/zjsj/FileApi;->listDir(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public notifAllowed()Z
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-static {v0}, Lcom/nbasdws/zjsj/Notif;->allowed(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public notifRequest()V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-static {v0}, Lcom/nbasdws/zjsj/Notif;->request(Landroid/app/Activity;)V

    return-void
.end method

.method public notifSync(Z)V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-static {v0, p1}, Lcom/nbasdws/zjsj/Notif;->show(Landroid/content/Context;Z)V

    return-void
.end method

.method public openNotifSettings()V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-static {v0}, Lcom/nbasdws/zjsj/Notif;->openSettings(Landroid/content/Context;)V

    return-void
.end method

.method public openPerm(Ljava/lang/String;)V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-static {v0, p1}, Lcom/nbasdws/zjsj/PermApi;->open(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public openUrl(Ljava/lang/String;)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_17

    :try_start_2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-virtual {v1, v0}, Lcom/nbasdws/zjsj/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_17} :catch_17

    :catch_17
    :cond_17
    return-void
.end method

.method public permStatus()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-static {v0}, Lcom/nbasdws/zjsj/PermApi;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public pickImage()V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 204
    iget-object v0, p0, Lcom/nbasdws/zjsj/Bridge;->activity:Lcom/nbasdws/zjsj/MainActivity;

    invoke-virtual {v0}, Lcom/nbasdws/zjsj/MainActivity;->pickImage()V

    return-void
.end method

.method public readFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p1}, Lcom/nbasdws/zjsj/FileApi;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
