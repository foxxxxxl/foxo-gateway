.class public final Lcom/nbasdws/zjsj/LanInfo;
.super Ljava/lang/Object;
.source "LanInfo.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ipv4()Ljava/lang/String;
    .registers 8

    .line 20
    :try_start_0
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v0

    .line 21
    const/4 v1, 0x0

    .line 22
    const/4 v2, 0x0

    move-object v3, v1

    move v1, v2

    :goto_c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_a5

    .line 23
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/NetworkInterface;

    .line 24
    if-eqz v4, :cond_a1

    invoke-virtual {v4}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v5

    if-eqz v5, :cond_a1

    invoke-virtual {v4}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v5

    if-eqz v5, :cond_28

    goto/16 :goto_a1

    .line 25
    :cond_28
    invoke-virtual {v4}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_31

    const-string v5, ""

    goto :goto_35

    :cond_31
    invoke-virtual {v4}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v5

    .line 26
    :goto_35
    const-string v6, "rmnet"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_a1

    const-string v6, "dummy"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_a1

    const-string v6, "tun"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4e

    goto :goto_a1

    .line 27
    :cond_4e
    invoke-virtual {v4}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v4

    .line 28
    move-object v5, v3

    move v3, v2

    :goto_58
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_a0

    .line 29
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/net/InetAddress;

    .line 30
    instance-of v7, v6, Ljava/net/Inet4Address;

    if-nez v7, :cond_69

    goto :goto_9d

    .line 31
    :cond_69
    invoke-virtual {v6}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v7

    if-eqz v7, :cond_70

    goto :goto_9d

    .line 32
    :cond_70
    invoke-virtual {v6}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    .line 33
    if-eqz v6, :cond_9d

    const-string v7, "169.254."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7f

    goto :goto_9d

    .line 34
    :cond_7f
    const-string v7, "192.168."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_9c

    const-string v7, "10."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_9c

    const-string v7, "172."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_98

    goto :goto_9c

    .line 35
    :cond_98
    if-nez v5, :cond_9d

    .line 28
    move-object v5, v6

    goto :goto_9d

    .line 34
    :cond_9c
    :goto_9c
    return-object v6

    .line 28
    :cond_9d
    :goto_9d
    add-int/lit8 v3, v3, 0x1

    goto :goto_58

    .line 22
    :cond_a0
    move-object v3, v5

    :cond_a1
    :goto_a1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_c

    .line 38
    :cond_a5
    if-nez v3, :cond_a9

    const-string v3, ""
    :try_end_a9
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_a9} :catch_aa

    :cond_a9
    return-object v3

    .line 39
    :catch_aa
    move-exception v0

    .line 40
    const-string v0, ""

    return-object v0
.end method

.method public static url(I)Ljava/lang/String;
    .registers 4

    .line 13
    invoke-static {}, Lcom/nbasdws/zjsj/LanInfo;->ipv4()Ljava/lang/String;

    move-result-object v0

    .line 14
    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_d

    goto :goto_2c

    .line 15
    :cond_d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http://"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "/v1"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 14
    :cond_2c
    :goto_2c
    const-string p0, ""

    return-object p0
.end method
