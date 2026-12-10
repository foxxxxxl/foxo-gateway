.class Lcom/nbasdws/zjsj/CustomBridge$1;
.super Ljava/lang/Object;
.source "CustomBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/CustomBridge;->exec(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nbasdws/zjsj/CustomBridge;

.field final synthetic val$accept:Ljava/lang/String;

.field final synthetic val$apiKey:Ljava/lang/String;

.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$method:Ljava/lang/String;

.field final synthetic val$tag:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;

.field final synthetic val$userAgent:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/nbasdws/zjsj/CustomBridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->this$0:Lcom/nbasdws/zjsj/CustomBridge;

    iput-object p2, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$method:Ljava/lang/String;

    iput-object p4, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$accept:Ljava/lang/String;

    iput-object p5, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$userAgent:Ljava/lang/String;

    iput-object p6, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$apiKey:Ljava/lang/String;

    iput-object p7, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$body:Ljava/lang/String;

    iput-object p8, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$tag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 112
    nop

    .line 113
    nop

    .line 114
    nop

    .line 116
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_5
    new-instance v2, Ljava/net/URL;

    iget-object v3, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$url:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_c9

    .line 117
    :try_start_12
    iget-object v1, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$method:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 118
    const/16 v1, 0x4e20

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 119
    const v1, 0x1d4c0

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 120
    const-string v1, "Accept"

    iget-object v3, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$accept:Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    const-string v1, "User-Agent"

    iget-object v3, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$userAgent:Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    iget-object v1, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$apiKey:Ljava/lang/String;

    if-eqz v1, :cond_54

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_54

    .line 123
    const-string v1, "Authorization"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bearer "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$apiKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    :cond_54
    const-string v1, "POST"

    iget-object v3, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$method:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_5c
    .catchall {:try_start_12 .. :try_end_5c} :catchall_c7

    const-string v3, "UTF-8"

    if-eqz v1, :cond_87

    .line 126
    const/4 v1, 0x1

    :try_start_61
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 127
    const-string v1, "Content-Type"

    const-string v4, "application/json; charset=utf-8"

    invoke-virtual {v2, v1, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    iget-object v1, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$body:Ljava/lang/String;

    if-nez v1, :cond_72

    new-array v1, v0, [B

    goto :goto_76

    :cond_72
    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 129
    :goto_76
    array-length v4, v1

    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 130
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    .line 131
    invoke-virtual {v4, v1}, Ljava/io/OutputStream;->write([B)V

    .line 132
    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V

    .line 133
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 135
    :cond_87
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_8b
    .catchall {:try_start_61 .. :try_end_8b} :catchall_c7

    .line 136
    const/16 v4, 0x190

    if-lt v1, v4, :cond_94

    :try_start_8f
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v4

    goto :goto_98

    :cond_94
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    .line 137
    :goto_98
    if-eqz v4, :cond_ba

    .line 138
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 139
    const/16 v6, 0x2000

    new-array v6, v6, [B

    .line 141
    :goto_a3
    invoke-virtual {v4, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_ad

    .line 142
    invoke-virtual {v5, v6, v0, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_a3

    .line 144
    :cond_ad
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 145
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-direct {v0, v4, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_b9
    .catchall {:try_start_8f .. :try_end_b9} :catchall_c2

    goto :goto_bc

    .line 137
    :cond_ba
    const-string v0, ""

    .line 154
    :goto_bc
    if-eqz v2, :cond_e8

    .line 155
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_e8

    .line 147
    :catchall_c2
    move-exception v0

    move v8, v1

    move-object v1, v0

    move v0, v8

    goto :goto_cd

    :catchall_c7
    move-exception v1

    goto :goto_cd

    :catchall_c9
    move-exception v2

    move-object v8, v2

    move-object v2, v1

    move-object v1, v8

    .line 148
    :goto_cd
    if-nez v0, :cond_d0

    .line 149
    const/4 v0, -0x1

    .line 151
    :cond_d0
    :try_start_d0
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    .line 152
    if-nez v3, :cond_df

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1
    :try_end_de
    .catchall {:try_start_d0 .. :try_end_de} :catchall_f0

    goto :goto_e0

    :cond_df
    move-object v1, v3

    .line 154
    :goto_e0
    if-eqz v2, :cond_e5

    .line 155
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 158
    :cond_e5
    move-object v8, v1

    move v1, v0

    move-object v0, v8

    :cond_e8
    :goto_e8
    iget-object v2, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->this$0:Lcom/nbasdws/zjsj/CustomBridge;

    iget-object v3, p0, Lcom/nbasdws/zjsj/CustomBridge$1;->val$tag:Ljava/lang/String;

    # invokes: Lcom/nbasdws/zjsj/CustomBridge;->deliver(Ljava/lang/String;ILjava/lang/String;)V
    invoke-static {v2, v3, v1, v0}, Lcom/nbasdws/zjsj/CustomBridge;->access$000(Lcom/nbasdws/zjsj/CustomBridge;Ljava/lang/String;ILjava/lang/String;)V

    .line 159
    return-void

    .line 154
    :catchall_f0
    move-exception v0

    if-eqz v2, :cond_f6

    .line 155
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 157
    :cond_f6
    throw v0
.end method
