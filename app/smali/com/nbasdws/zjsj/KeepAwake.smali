.class public final Lcom/nbasdws/zjsj/KeepAwake;
.super Ljava/lang/Object;
.source "KeepAwake.java"


# static fields
.field private static wifi:Landroid/net/wifi/WifiManager$WifiLock;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method public static acquire(Landroid/content/Context;)V
    .registers 3

    .line 23
    :try_start_0
    sget-object v0, Lcom/nbasdws/zjsj/KeepAwake;->wifi:Landroid/net/wifi/WifiManager$WifiLock;

    if-nez v0, :cond_20

    .line 24
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "wifi"

    .line 25
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 26
    if-nez p0, :cond_13

    .line 27
    return-void

    .line 29
    :cond_13
    const-string v0, "zjsj:wifi"

    const/4 v1, 0x3

    invoke-virtual {p0, v1, v0}, Landroid/net/wifi/WifiManager;->createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object p0

    sput-object p0, Lcom/nbasdws/zjsj/KeepAwake;->wifi:Landroid/net/wifi/WifiManager$WifiLock;

    .line 30
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiManager$WifiLock;->setReferenceCounted(Z)V

    .line 32
    :cond_20
    sget-object p0, Lcom/nbasdws/zjsj/KeepAwake;->wifi:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result p0

    if-nez p0, :cond_2d

    .line 33
    sget-object p0, Lcom/nbasdws/zjsj/KeepAwake;->wifi:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2e

    .line 37
    :cond_2d
    goto :goto_4b

    .line 35
    :catchall_2e
    move-exception p0

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "wifi lock fail: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ZJSJGW"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    :goto_4b
    return-void
.end method

.method public static release()V
    .registers 3

    .line 42
    :try_start_0
    sget-object v0, Lcom/nbasdws/zjsj/KeepAwake;->wifi:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 43
    sget-object v0, Lcom/nbasdws/zjsj/KeepAwake;->wifi:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 47
    :cond_f
    goto :goto_2d

    .line 45
    :catchall_10
    move-exception v0

    .line 46
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "wifi unlock fail: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ZJSJGW"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    :goto_2d
    return-void
.end method
