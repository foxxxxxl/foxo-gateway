.class Lcom/nbasdws/zjsj/WebLogin$12;
.super Ljava/lang/Object;
.source "WebLogin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/WebLogin;->raw(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/webkit/WebView;

.field final synthetic val$cbTag:Ljava/lang/String;

.field final synthetic val$config:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 742
    iput-object p1, p0, Lcom/nbasdws/zjsj/WebLogin$12;->val$config:Ljava/lang/String;

    iput-object p2, p0, Lcom/nbasdws/zjsj/WebLogin$12;->val$app:Landroid/webkit/WebView;

    iput-object p3, p0, Lcom/nbasdws/zjsj/WebLogin$12;->val$cbTag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 745
    .line 748
    :try_start_2
    new-instance v4, Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/nbasdws/zjsj/WebLogin$12;->val$config:Ljava/lang/String;

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 749
    new-instance v0, Ljava/net/URL;

    const-string v1, "url"

    const-string v5, ""

    invoke-virtual {v4, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 750
    const-string v1, "method"

    const-string v5, "GET"

    invoke-virtual {v4, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 751
    const/16 v1, 0x4e20

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 752
    const/16 v1, 0x61a8

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 755
    const-string v1, "headers"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 757
    if-eqz v5, :cond_108

    .line 758
    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v6

    .line 759
    :cond_3d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_108

    .line 760
    const-string v7, "accept-encoding"

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    move v1, v3

    .line 766
    :goto_52
    if-nez v1, :cond_5b

    .line 767
    const-string v1, "Accept-Encoding"

    const-string v3, "identity"

    invoke-virtual {v0, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 769
    :cond_5b
    if-eqz v5, :cond_9e

    .line 770
    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 771
    :goto_61
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9e

    .line 772
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 773
    const-string v6, ""

    invoke-virtual {v5, v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v1, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_76
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_76} :catch_77

    goto :goto_61

    .line 790
    :catch_77
    move-exception v0

    move v1, v2

    .line 791
    :goto_79
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 792
    if-nez v1, :cond_80

    .line 793
    const/4 v1, -0x1

    .line 797
    :cond_80
    :goto_80
    :try_start_80
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 798
    const-string v3, "code"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 799
    const-string v1, "body"

    if-nez v0, :cond_90

    const-string v0, ""

    :cond_90
    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 801
    iget-object v0, p0, Lcom/nbasdws/zjsj/WebLogin$12;->val$app:Landroid/webkit/WebView;

    new-instance v1, Lcom/nbasdws/zjsj/WebLogin$12$1;

    invoke-direct {v1, p0, v2}, Lcom/nbasdws/zjsj/WebLogin$12$1;-><init>(Lcom/nbasdws/zjsj/WebLogin$12;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z
    :try_end_9d
    .catch Ljava/lang/Throwable; {:try_start_80 .. :try_end_9d} :catch_103

    .line 812
    :goto_9d
    return-void

    .line 776
    :cond_9e
    :try_start_9e
    const-string v1, "body"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_fc

    const-string v1, "body"

    const-string v3, ""

    invoke-virtual {v4, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 777
    :goto_ae
    const-string v3, "method"

    const-string v5, "GET"

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 778
    if-eqz v1, :cond_eb

    const-string v4, "POST"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_d0

    const-string v4, "PUT"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_d0

    const-string v4, "PATCH"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_eb

    .line 779
    :cond_d0
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 780
    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 781
    array-length v3, v1

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 782
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    .line 783
    invoke-virtual {v3, v1}, Ljava/io/OutputStream;->write([B)V

    .line 784
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V

    .line 785
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 787
    :cond_eb
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I
    :try_end_ee
    .catch Ljava/lang/Throwable; {:try_start_9e .. :try_end_ee} :catch_77

    move-result v1

    .line 788
    const/16 v2, 0x190

    if-lt v1, v2, :cond_fe

    :try_start_f3
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    .line 789
    :goto_f7
    # invokes: Lcom/nbasdws/zjsj/WebLogin;->readAll(Ljava/io/InputStream;)Ljava/lang/String;
    invoke-static {v0}, Lcom/nbasdws/zjsj/WebLogin;->access$500(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    goto :goto_80

    .line 776
    :cond_fc
    const/4 v1, 0x0

    goto :goto_ae

    .line 788
    :cond_fe
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    :try_end_101
    .catch Ljava/lang/Throwable; {:try_start_f3 .. :try_end_101} :catch_105

    move-result-object v0

    goto :goto_f7

    .line 810
    :catch_103
    move-exception v0

    goto :goto_9d

    .line 790
    :catch_105
    move-exception v0

    goto/16 :goto_79

    :cond_108
    move v1, v2

    goto/16 :goto_52
.end method
