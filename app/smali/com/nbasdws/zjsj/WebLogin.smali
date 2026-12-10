.class public final Lcom/nbasdws/zjsj/WebLogin;
.super Ljava/lang/Object;
.source "WebLogin.java"


# static fields
.field private static final UI:Landroid/os/Handler;

.field private static sApp:Landroid/webkit/WebView;

.field private static sDeadline:J

.field private static sDialog:Landroid/app/Dialog;

.field private static sHosts:Lorg/json/JSONArray;

.field private static sLastApp:Landroid/webkit/WebView;

.field private static sLastCookie:Ljava/lang/String;

.field private static sLastTag:Ljava/lang/String;

.field private static sPrefix:Ljava/lang/String;

.field private static sPrefix2:Ljava/lang/String;

.field private static sProbe:Ljava/lang/String;

.field private static sStatusBar:Landroid/widget/TextView;

.field private static sTag:Ljava/lang/String;

.field private static sTask:Ljava/lang/Runnable;

.field private static sWv:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 49
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->UI:Landroid/os/Handler;

    .line 53
    const-string v0, ""

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sTag:Ljava/lang/String;

    .line 54
    const-string v0, ""

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sLastTag:Ljava/lang/String;

    .line 55
    const/4 v0, 0x0

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sLastApp:Landroid/webkit/WebView;

    .line 56
    const-string v0, ""

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sPrefix:Ljava/lang/String;

    .line 57
    const-string v0, ""

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sPrefix2:Ljava/lang/String;

    .line 58
    const-string v0, ""

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sLastCookie:Ljava/lang/String;

    .line 61
    const-string v0, ""

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sProbe:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    return-void
.end method

.method static synthetic access$000(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 48
    invoke-static {p0, p1, p2}, Lcom/nbasdws/zjsj/WebLogin;->openInternal(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100()V
    .registers 0

    .prologue
    .line 48
    invoke-static {}, Lcom/nbasdws/zjsj/WebLogin;->closeInternal()V

    return-void
.end method

.method static synthetic access$200()Landroid/widget/TextView;
    .registers 1

    .prologue
    .line 48
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sStatusBar:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$300()Landroid/webkit/WebView;
    .registers 1

    .prologue
    .line 48
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sApp:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .registers 1

    .prologue
    .line 48
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sLastTag:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$402(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .prologue
    .line 48
    sput-object p0, Lcom/nbasdws/zjsj/WebLogin;->sLastTag:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 48
    invoke-static {p0}, Lcom/nbasdws/zjsj/WebLogin;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static close()V
    .registers 2

    .prologue
    .line 571
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->UI:Landroid/os/Handler;

    new-instance v1, Lcom/nbasdws/zjsj/WebLogin$9;

    invoke-direct {v1}, Lcom/nbasdws/zjsj/WebLogin$9;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 577
    return-void
.end method

.method private static closeInternal()V
    .registers 4

    .prologue
    const/4 v3, 0x0

    .line 581
    :try_start_1
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_c

    .line 582
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->UI:Landroid/os/Handler;

    sget-object v1, Lcom/nbasdws/zjsj/WebLogin;->sTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_c} :catch_59

    .line 586
    :cond_c
    :goto_c
    sput-object v3, Lcom/nbasdws/zjsj/WebLogin;->sTask:Ljava/lang/Runnable;

    .line 587
    sput-object v3, Lcom/nbasdws/zjsj/WebLogin;->sHosts:Lorg/json/JSONArray;

    .line 588
    const-string v0, ""

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sProbe:Ljava/lang/String;

    .line 589
    const-string v0, ""

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sPrefix:Ljava/lang/String;

    .line 590
    const-string v0, ""

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sPrefix2:Ljava/lang/String;

    .line 591
    const-string v0, ""

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sLastCookie:Ljava/lang/String;

    .line 593
    :try_start_20
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;

    if-eqz v0, :cond_2e

    .line 594
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 595
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_2e
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_2e} :catch_57

    .line 599
    :cond_2e
    :goto_2e
    sput-object v3, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;

    .line 601
    :try_start_30
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_39

    .line 602
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_30 .. :try_end_39} :catch_55

    .line 606
    :cond_39
    :goto_39
    sput-object v3, Lcom/nbasdws/zjsj/WebLogin;->sDialog:Landroid/app/Dialog;

    .line 608
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sApp:Landroid/webkit/WebView;

    .line 609
    sget-object v1, Lcom/nbasdws/zjsj/WebLogin;->sTag:Ljava/lang/String;

    .line 610
    sput-object v3, Lcom/nbasdws/zjsj/WebLogin;->sApp:Landroid/webkit/WebView;

    .line 611
    const-string v2, ""

    sput-object v2, Lcom/nbasdws/zjsj/WebLogin;->sTag:Ljava/lang/String;

    .line 612
    sput-object v3, Lcom/nbasdws/zjsj/WebLogin;->sStatusBar:Landroid/widget/TextView;

    .line 613
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/nbasdws/zjsj/WebLogin$10;

    invoke-direct {v3, v0, v1}, Lcom/nbasdws/zjsj/WebLogin$10;-><init>(Landroid/webkit/WebView;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 624
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 625
    return-void

    .line 604
    :catch_55
    move-exception v0

    goto :goto_39

    .line 597
    :catch_57
    move-exception v0

    goto :goto_2e

    .line 584
    :catch_59
    move-exception v0

    goto :goto_c
.end method

.method static deliver(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 517
    :try_start_0
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sApp:Landroid/webkit/WebView;

    if-eqz v0, :cond_20

    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sApp:Landroid/webkit/WebView;

    move-object v1, v0

    .line 518
    :goto_7
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sTag:Ljava/lang/String;

    if-eqz v0, :cond_24

    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sTag:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_24

    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sTag:Ljava/lang/String;

    .line 520
    :goto_15
    if-eqz v1, :cond_1f

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_27

    .line 534
    :cond_1f
    :goto_1f
    return-void

    .line 517
    :cond_20
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sLastApp:Landroid/webkit/WebView;

    move-object v1, v0

    goto :goto_7

    .line 518
    :cond_24
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sLastTag:Ljava/lang/String;

    goto :goto_15

    .line 523
    :cond_27
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->UI:Landroid/os/Handler;

    new-instance v3, Lcom/nbasdws/zjsj/WebLogin$6;

    invoke-direct {v3, v1, v0, p0}, Lcom/nbasdws/zjsj/WebLogin$6;-><init>(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_31} :catch_32

    goto :goto_1f

    .line 532
    :catch_32
    move-exception v0

    goto :goto_1f
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 4

    .prologue
    .line 922
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public static isOpen()Z
    .registers 1

    .prologue
    .line 567
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->sDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method static matchesCallback(Ljava/lang/String;)Z
    .registers 4

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 491
    if-nez p0, :cond_5

    .line 500
    :cond_4
    :goto_4
    return v0

    .line 494
    :cond_5
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sPrefix:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_17

    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sPrefix:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_17

    move v0, v1

    .line 495
    goto :goto_4

    .line 497
    :cond_17
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sPrefix2:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4

    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sPrefix2:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_4

    move v0, v1

    .line 498
    goto :goto_4
.end method

.method static md5hex(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .prologue
    .line 850
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 851
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v1

    .line 852
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 853
    array-length v3, v1

    const/4 v0, 0x0

    :goto_17
    if-ge v0, v3, :cond_36

    aget-byte v4, v1, v0

    .line 854
    and-int/lit16 v5, v4, 0xf0

    shr-int/lit8 v5, v5, 0x4

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 855
    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 853
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 857
    :cond_36
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_39} :catch_3b

    move-result-object v0

    .line 859
    :goto_3a
    return-object v0

    .line 858
    :catch_3b
    move-exception v0

    .line 859
    const-string v0, ""

    goto :goto_3a
.end method

.method static obfuscateBody(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 822
    :try_start_1
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    .line 823
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    .line 824
    div-int/lit8 v3, v2, 0x3

    .line 825
    sub-int/2addr v2, v3

    .line 826
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 827
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 828
    const/4 v5, 0x0

    invoke-virtual {v1, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 829
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 830
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 831
    :goto_3e
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_70

    .line 832
    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 833
    const-string v4, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 834
    const/16 v5, 0x3d

    if-ne v3, v5, :cond_5a

    .line 835
    const/16 v3, 0x24

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 831
    :goto_57
    add-int/lit8 v0, v0, 0x1

    goto :goto_3e

    .line 836
    :cond_5a
    if-ltz v4, :cond_6a

    .line 837
    const-string v3, "_doRTgHZBKcGVjlvpC,@aFSx#DPuNJme&i*MzLOEn)sUrthbf%Y^w.(kIQyXqWA!"

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_65
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_65} :catch_66

    goto :goto_57

    .line 843
    :catch_66
    move-exception v0

    .line 844
    const-string v0, ""

    :goto_69
    return-object v0

    .line 839
    :cond_6a
    const/16 v3, 0x24

    :try_start_6c
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_57

    .line 842
    :cond_70
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_73
    .catch Ljava/lang/Throwable; {:try_start_6c .. :try_end_73} :catch_66

    move-result-object v0

    goto :goto_69
.end method

.method static onCallbackUrl(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 505
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 506
    const-string v1, "type"

    const-string v2, "url"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 507
    const-string v1, "url"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 508
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/nbasdws/zjsj/WebLogin;->deliver(Ljava/lang/String;)V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_18} :catch_19

    .line 511
    :goto_18
    return-void

    .line 509
    :catch_19
    move-exception v0

    goto :goto_18
.end method

.method public static open(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .prologue
    .line 70
    .line 73
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->UI:Landroid/os/Handler;

    new-instance v1, Lcom/nbasdws/zjsj/WebLogin$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/nbasdws/zjsj/WebLogin$1;-><init>(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 90
    const/4 v0, 0x1

    return v0
.end method

.method private static openInternal(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .prologue
    .line 94
    invoke-static {}, Lcom/nbasdws/zjsj/WebLogin;->closeInternal()V

    .line 96
    :try_start_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 97
    invoke-virtual {p0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 98
    const/4 v1, 0x0

    .line 100
    :goto_d
    if-eqz v0, :cond_18

    if-nez v1, :cond_18

    .line 101
    instance-of v3, v0, Landroid/app/Activity;

    if-eqz v3, :cond_43

    .line 102
    check-cast v0, Landroid/app/Activity;

    move-object v1, v0

    .line 111
    :cond_18
    if-nez v1, :cond_4e

    .line 112
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u767b\u5f55\u5f39\u7a97\u9700\u8981 Activity \u73af\u5883"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_22} :catch_22

    .line 284
    :catch_22
    move-exception v0

    .line 285
    invoke-static {}, Lcom/nbasdws/zjsj/WebLogin;->closeInternal()V

    .line 286
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 288
    :try_start_2b
    const-string v2, "type"

    const-string v3, "error"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 289
    const-string v2, "message"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_3b} :catch_245

    .line 292
    :goto_3b
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/nbasdws/zjsj/WebLogin;->deliver(Ljava/lang/String;)V

    .line 294
    :goto_42
    return-void

    .line 105
    :cond_43
    :try_start_43
    instance-of v3, v0, Landroid/content/ContextWrapper;

    if-eqz v3, :cond_18

    .line 106
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_d

    .line 115
    :cond_4e
    sput-object p0, Lcom/nbasdws/zjsj/WebLogin;->sApp:Landroid/webkit/WebView;

    .line 116
    sput-object p2, Lcom/nbasdws/zjsj/WebLogin;->sTag:Ljava/lang/String;

    .line 117
    sput-object p2, Lcom/nbasdws/zjsj/WebLogin;->sLastTag:Ljava/lang/String;

    .line 118
    sput-object p0, Lcom/nbasdws/zjsj/WebLogin;->sLastApp:Landroid/webkit/WebView;

    .line 119
    const-string v0, "urlMatch"

    const-string v3, ""

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sPrefix:Ljava/lang/String;

    .line 120
    const-string v0, "urlMatch2"

    const-string v3, ""

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sPrefix2:Ljava/lang/String;

    .line 121
    const-string v0, "cookieHosts"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sHosts:Lorg/json/JSONArray;

    .line 122
    const-string v0, "lsProbe"

    const-string v3, ""

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sProbe:Ljava/lang/String;

    .line 123
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-string v0, "maxMs"

    const-wide/32 v6, 0x3a980

    invoke-virtual {v2, v0, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    add-long/2addr v4, v6

    sput-wide v4, Lcom/nbasdws/zjsj/WebLogin;->sDeadline:J

    .line 125
    new-instance v3, Landroid/app/Dialog;

    const v0, 0x103012c

    invoke-direct {v3, v1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 126
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 127
    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 128
    const v0, -0xb0803

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 129
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 130
    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 131
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v1, v0}, Lcom/nbasdws/zjsj/WebLogin;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v1, v6}, Lcom/nbasdws/zjsj/WebLogin;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41900000    # 18.0f

    invoke-static {v1, v7}, Lcom/nbasdws/zjsj/WebLogin;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v1, v8}, Lcom/nbasdws/zjsj/WebLogin;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v5, v0, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 132
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 133
    const-string v6, "title"

    const-string v7, "\u767b\u5f55"

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    const/high16 v6, 0x41980000    # 19.0f

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 135
    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-virtual {v0, v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 136
    const v6, -0xf0e8d6

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 137
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 138
    const-string v7, "note"

    const-string v8, "\u5728\u9875\u9762\u91cc\u5b8c\u6210\u767b\u5f55\uff0c\u51ed\u8bc1\u4f1a\u81ea\u52a8\u8bc6\u522b\u5e76\u4fdd\u5b58\u5230\u672c\u673a\u3002"

    invoke-virtual {v2, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 140
    const v7, -0x9b8b75

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 141
    const/4 v7, 0x0

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v1, v8}, Lcom/nbasdws/zjsj/WebLogin;->dp(Landroid/content/Context;F)I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual {v6, v7, v8, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 142
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    new-instance v6, Landroid/webkit/WebView;

    invoke-direct {v6, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 145
    invoke-virtual {v6}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v7

    .line 146
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 147
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 148
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V
    :try_end_129
    .catch Ljava/lang/Throwable; {:try_start_43 .. :try_end_129} :catch_22

    .line 150
    const/4 v0, 0x1

    :try_start_12a
    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V
    :try_end_12d
    .catch Ljava/lang/Throwable; {:try_start_12a .. :try_end_12d} :catch_240

    .line 153
    :goto_12d
    :try_start_12d
    const-string v0, "ua"

    const-string v8, ""

    invoke-virtual {v2, v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 155
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_143

    const-string v8, "desktop"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_234

    .line 156
    :cond_143
    const-string v0, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

    .line 160
    :cond_145
    :goto_145
    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V
    :try_end_148
    .catch Ljava/lang/Throwable; {:try_start_12d .. :try_end_148} :catch_22

    .line 163
    :try_start_148
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    .line 164
    const/4 v8, 0x1

    invoke-virtual {v0, v8}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 165
    const/4 v8, 0x1

    invoke-virtual {v0, v6, v8}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V
    :try_end_154
    .catch Ljava/lang/Throwable; {:try_start_148 .. :try_end_154} :catch_24b

    .line 169
    :goto_154
    const/4 v0, 0x1

    :try_start_155
    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    .line 170
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 171
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 172
    const/4 v0, -0x1

    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 173
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 174
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 175
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 176
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 177
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 178
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V
    :try_end_17c
    .catch Ljava/lang/Throwable; {:try_start_155 .. :try_end_17c} :catch_248

    .line 181
    :goto_17c
    :try_start_17c
    new-instance v0, Lcom/nbasdws/zjsj/WebLogin$2;

    invoke-direct {v0}, Lcom/nbasdws/zjsj/WebLogin$2;-><init>()V

    invoke-virtual {v6, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 241
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 242
    const-string v7, "\u5173\u95ed\u767b\u5f55\u9875"

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 243
    const/4 v7, 0x0

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 244
    new-instance v7, Lcom/nbasdws/zjsj/WebLogin$3;

    invoke-direct {v7}, Lcom/nbasdws/zjsj/WebLogin$3;-><init>()V

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 255
    const-string v7, "\u7b49\u5f85\u767b\u5f55\u2026 \u5df2\u8bfb\u5230 Cookie: \u65e0"

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 256
    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 257
    const v7, -0x9b8b75

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 258
    const v7, -0x110d06

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 259
    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v1, v7}, Lcom/nbasdws/zjsj/WebLogin;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v1, v8}, Lcom/nbasdws/zjsj/WebLogin;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {v1, v9}, Lcom/nbasdws/zjsj/WebLogin;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v1, v10}, Lcom/nbasdws/zjsj/WebLogin;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v5, v7, v8, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 260
    sput-object v5, Lcom/nbasdws/zjsj/WebLogin;->sStatusBar:Landroid/widget/TextView;

    .line 261
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 262
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v8, 0x42380000    # 46.0f

    invoke-static {v1, v8}, Lcom/nbasdws/zjsj/WebLogin;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v5, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1fa
    .catch Ljava/lang/Throwable; {:try_start_17c .. :try_end_1fa} :catch_22

    .line 264
    const/4 v0, 0x1

    :try_start_1fb
    invoke-virtual {v3, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z
    :try_end_1fe
    .catch Ljava/lang/Throwable; {:try_start_1fb .. :try_end_1fe} :catch_243

    .line 267
    :goto_1fe
    :try_start_1fe
    invoke-virtual {v3, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 268
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 269
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 270
    if-eqz v0, :cond_210

    .line 271
    const/4 v1, -0x1

    const/4 v4, -0x1

    invoke-virtual {v0, v1, v4}, Landroid/view/Window;->setLayout(II)V

    .line 273
    :cond_210
    sput-object v3, Lcom/nbasdws/zjsj/WebLogin;->sDialog:Landroid/app/Dialog;

    .line 274
    sput-object v6, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;

    .line 275
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    .line 276
    const-string v0, "url"

    const-string v1, ""

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 277
    new-instance v0, Lcom/nbasdws/zjsj/WebLogin$4;

    invoke-direct {v0}, Lcom/nbasdws/zjsj/WebLogin$4;-><init>()V

    sput-object v0, Lcom/nbasdws/zjsj/WebLogin;->sTask:Ljava/lang/Runnable;

    .line 283
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->UI:Landroid/os/Handler;

    sget-object v1, Lcom/nbasdws/zjsj/WebLogin;->sTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_42

    .line 157
    :cond_234
    const-string v8, "mobile"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_145

    .line 158
    const-string v0, "Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Mobile Safari/537.36"
    :try_end_23e
    .catch Ljava/lang/Throwable; {:try_start_1fe .. :try_end_23e} :catch_22

    goto/16 :goto_145

    .line 151
    :catch_240
    move-exception v0

    goto/16 :goto_12d

    .line 265
    :catch_243
    move-exception v0

    goto :goto_1fe

    .line 290
    :catch_245
    move-exception v0

    goto/16 :goto_3b

    .line 179
    :catch_248
    move-exception v0

    goto/16 :goto_17c

    .line 166
    :catch_24b
    move-exception v0

    goto/16 :goto_154
.end method

.method static poll()V
    .registers 20

    .prologue
    .line 297
    const/4 v5, 0x0

    .line 299
    :try_start_1
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sDialog:Landroid/app/Dialog;

    if-eqz v2, :cond_d

    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;

    if-eqz v2, :cond_d

    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sApp:Landroid/webkit/WebView;

    if-nez v2, :cond_e

    .line 488
    :cond_d
    :goto_d
    return-void

    .line 302
    :cond_e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v6, Lcom/nbasdws/zjsj/WebLogin;->sDeadline:J

    cmp-long v2, v2, v6

    if-lez v2, :cond_30

    .line 303
    const-string v2, "{\"type\":\"timeout\"}"

    invoke-static {v2}, Lcom/nbasdws/zjsj/WebLogin;->deliver(Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1d} :catch_1e

    goto :goto_d

    .line 483
    :catch_1e
    move-exception v2

    move v2, v5

    .line 485
    :goto_20
    if-eqz v2, :cond_d

    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sTask:Ljava/lang/Runnable;

    if-eqz v2, :cond_d

    .line 486
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->UI:Landroid/os/Handler;

    sget-object v3, Lcom/nbasdws/zjsj/WebLogin;->sTask:Ljava/lang/Runnable;

    const-wide/16 v4, 0x4b0

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_d

    .line 308
    :cond_30
    :try_start_30
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_30 .. :try_end_32} :catch_1e

    if-eqz v2, :cond_4c

    .line 310
    :try_start_34
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v2

    .line 311
    if-eqz v2, :cond_4c

    invoke-static {v2}, Lcom/nbasdws/zjsj/WebLogin;->matchesCallback(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4c

    .line 312
    sget-object v3, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->stopLoading()V

    .line 313
    invoke-static {v2}, Lcom/nbasdws/zjsj/WebLogin;->onCallbackUrl(Ljava/lang/String;)V
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_4a} :catch_4b

    goto :goto_d

    .line 316
    :catch_4b
    move-exception v2

    .line 319
    :cond_4c
    :try_start_4c
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sHosts:Lorg/json/JSONArray;

    if-eqz v2, :cond_2cb

    .line 321
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;
    :try_end_53
    .catch Ljava/lang/Throwable; {:try_start_4c .. :try_end_53} :catch_1e

    move-result-object v11

    .line 323
    :try_start_54
    invoke-virtual {v11}, Landroid/webkit/CookieManager;->flush()V
    :try_end_57
    .catch Ljava/lang/Throwable; {:try_start_54 .. :try_end_57} :catch_2c0

    .line 326
    :goto_57
    :try_start_57
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 327
    new-instance v13, Ljava/util/HashSet;

    invoke-direct {v13}, Ljava/util/HashSet;-><init>()V

    .line 328
    const-string v3, ""

    .line 329
    const-string v4, ""

    .line 330
    const/4 v2, 0x0

    move v6, v2

    :goto_67
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sHosts:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v6, v2, :cond_198

    .line 331
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sHosts:Lorg/json/JSONArray;

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 332
    if-nez v7, :cond_7c

    move-object v2, v4

    .line 330
    :cond_78
    :goto_78
    add-int/lit8 v6, v6, 0x1

    move-object v4, v2

    goto :goto_67

    .line 335
    :cond_7c
    const-string v2, "host"

    const-string v8, ""

    invoke-virtual {v7, v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 336
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_8c

    move-object v2, v4

    .line 337
    goto :goto_78

    .line 339
    :cond_8c
    invoke-virtual {v11, v9}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 340
    if-eqz v14, :cond_2cd

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_9a

    move-object v2, v4

    .line 341
    goto :goto_78

    .line 343
    :cond_9a
    const-string v2, ";"

    invoke-virtual {v14, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 344
    const/4 v2, 0x0

    :goto_a1
    array-length v10, v8

    if-ge v2, v10, :cond_f4

    .line 345
    aget-object v10, v8, v2

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 346
    const/16 v15, 0x3d

    invoke-virtual {v10, v15}, Ljava/lang/String;->indexOf(I)I

    move-result v15

    .line 347
    if-gtz v15, :cond_b5

    .line 344
    :cond_b2
    :goto_b2
    add-int/lit8 v2, v2, 0x1

    goto :goto_a1

    .line 350
    :cond_b5
    const/16 v16, 0x0

    move/from16 v0, v16

    invoke-virtual {v10, v0, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    .line 351
    add-int/lit8 v15, v15, 0x1

    invoke-virtual {v10, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 352
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v15

    if-eqz v15, :cond_b2

    .line 355
    move-object/from16 v0, v16

    invoke-virtual {v13, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_b2

    .line 358
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v15

    if-lez v15, :cond_e4

    .line 359
    const-string v15, "; "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 361
    :cond_e4
    move-object/from16 v0, v16

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    const/16 v16, 0x3d

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b2

    .line 363
    :cond_f4
    const-string v2, "keys"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    .line 364
    if-eqz v15, :cond_2cd

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2cd

    .line 365
    const/4 v7, 0x0

    move v8, v7

    move-object v2, v4

    :goto_105
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v8, v4, :cond_78

    .line 366
    const-string v4, ""

    invoke-virtual {v15, v8, v4}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    .line 367
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_11f

    .line 365
    :cond_11b
    add-int/lit8 v4, v8, 0x1

    move v8, v4

    goto :goto_105

    .line 371
    :cond_11f
    const-string v4, ";"

    invoke-virtual {v14, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v16

    .line 372
    const/4 v4, 0x0

    move v7, v4

    :goto_127
    move-object/from16 v0, v16

    array-length v4, v0

    if-ge v7, v4, :cond_17d

    .line 373
    aget-object v4, v16, v7

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v17

    .line 374
    const/16 v4, 0x3d

    move-object/from16 v0, v17

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v18

    .line 375
    if-gtz v18, :cond_140

    .line 372
    :cond_13c
    add-int/lit8 v4, v7, 0x1

    move v7, v4

    goto :goto_127

    .line 378
    :cond_140
    const/4 v4, 0x0

    move-object/from16 v0, v17

    move/from16 v1, v18

    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 379
    const-string v19, "__secure-"

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_185

    .line 380
    const/16 v19, 0x9

    move/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 384
    :cond_163
    :goto_163
    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13c

    add-int/lit8 v4, v18, 0x1

    move-object/from16 v0, v17

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_13c

    move-object v2, v9

    move-object v3, v10

    .line 390
    :cond_17d
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_11b

    goto/16 :goto_78

    .line 381
    :cond_185
    const-string v19, "__host-"

    move-object/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_163

    .line 382
    const/16 v19, 0x7

    move/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    :try_end_196
    .catch Ljava/lang/Throwable; {:try_start_57 .. :try_end_196} :catch_1e

    move-result-object v4

    goto :goto_163

    .line 398
    :cond_198
    :try_start_198
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sStatusBar:Landroid/widget/TextView;

    if-eqz v2, :cond_1f3

    .line 399
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_2b7

    .line 400
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 401
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v7, ";"

    invoke-virtual {v2, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    const/4 v2, 0x0

    :goto_1b3
    if-ge v2, v8, :cond_1ce

    aget-object v9, v7, v2

    .line 402
    const/16 v10, 0x3d

    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    .line 403
    if-lez v10, :cond_1cb

    .line 404
    const/4 v11, 0x0

    invoke-virtual {v9, v11, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 401
    :cond_1cb
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b3

    .line 407
    :cond_1ce
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 408
    invoke-virtual {v6}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1d7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 409
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_1ee

    .line 410
    const-string v9, ", "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 412
    :cond_1ee
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1f1
    .catch Ljava/lang/Throwable; {:try_start_198 .. :try_end_1f1} :catch_1f2

    goto :goto_1d7

    .line 419
    :catch_1f2
    move-exception v2

    .line 422
    :cond_1f3
    :goto_1f3
    :try_start_1f3
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_21d

    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sLastCookie:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I
    :try_end_1fe
    .catch Ljava/lang/Throwable; {:try_start_1f3 .. :try_end_1fe} :catch_1e

    move-result v2

    if-nez v2, :cond_21d

    .line 424
    :try_start_201
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 425
    const-string v6, "type"

    const-string v7, "debug"

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 426
    const-string v6, "cookie"

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 427
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/WebLogin;->deliver(Ljava/lang/String;)V
    :try_end_21d
    .catch Ljava/lang/Throwable; {:try_start_201 .. :try_end_21d} :catch_2c8

    .line 432
    :cond_21d
    :goto_21d
    :try_start_21d
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_2cb

    .line 433
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 434
    sget-object v6, Lcom/nbasdws/zjsj/WebLogin;->sLastCookie:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_253

    .line 435
    sput-object v2, Lcom/nbasdws/zjsj/WebLogin;->sLastCookie:Ljava/lang/String;

    .line 436
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 437
    const-string v7, "type"

    const-string v8, "cookie"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 438
    const-string v7, "host"

    invoke-virtual {v6, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 439
    const-string v4, "hit"

    invoke-virtual {v6, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 440
    const-string v3, "cookie"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 441
    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/WebLogin;->deliver(Ljava/lang/String;)V
    :try_end_253
    .catch Ljava/lang/Throwable; {:try_start_21d .. :try_end_253} :catch_1e

    .line 443
    :cond_253
    const/4 v5, 0x1

    move v2, v5

    .line 447
    :goto_255
    if-nez v2, :cond_272

    :try_start_257
    sget-object v3, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;
    :try_end_259
    .catch Ljava/lang/Throwable; {:try_start_257 .. :try_end_259} :catch_2c3

    if-eqz v3, :cond_272

    .line 449
    :try_start_25b
    sget-object v3, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v3

    .line 450
    if-eqz v3, :cond_272

    invoke-static {v3}, Lcom/nbasdws/zjsj/WebLogin;->matchesCallback(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_272

    .line 451
    sget-object v4, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;

    invoke-virtual {v4}, Landroid/webkit/WebView;->stopLoading()V

    .line 452
    invoke-static {v3}, Lcom/nbasdws/zjsj/WebLogin;->onCallbackUrl(Ljava/lang/String;)V
    :try_end_271
    .catch Ljava/lang/Throwable; {:try_start_25b .. :try_end_271} :catch_2c6

    .line 453
    const/4 v2, 0x1

    .line 458
    :cond_272
    :goto_272
    if-nez v2, :cond_28c

    :try_start_274
    sget-object v3, Lcom/nbasdws/zjsj/WebLogin;->sProbe:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_28c

    sget-object v3, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;

    if-eqz v3, :cond_28c

    .line 459
    sget-object v3, Lcom/nbasdws/zjsj/WebLogin;->sProbe:Ljava/lang/String;

    .line 460
    sget-object v4, Lcom/nbasdws/zjsj/WebLogin;->sWv:Landroid/webkit/WebView;

    new-instance v5, Lcom/nbasdws/zjsj/WebLogin$5;

    invoke-direct {v5}, Lcom/nbasdws/zjsj/WebLogin$5;-><init>()V

    invoke-virtual {v4, v3, v5}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_28c
    .catch Ljava/lang/Throwable; {:try_start_274 .. :try_end_28c} :catch_2c3

    .line 482
    :cond_28c
    const/4 v2, 0x1

    goto/16 :goto_20

    .line 414
    :cond_28f
    :try_start_28f
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sStatusBar:Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u5df2\u8bfb\u5230 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v6}, Ljava/util/HashSet;->size()I

    move-result v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " \u4e2a Cookie: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1f3

    .line 416
    :cond_2b7
    sget-object v2, Lcom/nbasdws/zjsj/WebLogin;->sStatusBar:Landroid/widget/TextView;

    const-string v6, "\u7b49\u5f85\u767b\u5f55\u2026 \u5df2\u8bfb\u5230 Cookie: \u65e0\uff08\u8bf7\u5728\u4e0b\u65b9\u9875\u9762\u5b8c\u6210\u767b\u5f55\uff09"

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_2be
    .catch Ljava/lang/Throwable; {:try_start_28f .. :try_end_2be} :catch_1f2

    goto/16 :goto_1f3

    .line 324
    :catch_2c0
    move-exception v2

    goto/16 :goto_57

    .line 483
    :catch_2c3
    move-exception v3

    goto/16 :goto_20

    .line 455
    :catch_2c6
    move-exception v3

    goto :goto_272

    .line 428
    :catch_2c8
    move-exception v2

    goto/16 :goto_21d

    :cond_2cb
    move v2, v5

    goto :goto_255

    :cond_2cd
    move-object v2, v4

    goto/16 :goto_78
.end method

.method public static qoderModels(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 629
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/nbasdws/zjsj/WebLogin$11;

    invoke-direct {v1, p1, p0, p2}, Lcom/nbasdws/zjsj/WebLogin$11;-><init>(Ljava/lang/String;Landroid/webkit/WebView;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 737
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 738
    return-void
.end method

.method public static raw(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 742
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/nbasdws/zjsj/WebLogin$12;

    invoke-direct {v1, p1, p0, p2}, Lcom/nbasdws/zjsj/WebLogin$12;-><init>(Ljava/lang/String;Landroid/webkit/WebView;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 813
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 814
    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 864
    if-nez p0, :cond_6

    .line 865
    const-string v0, ""

    .line 917
    :goto_5
    return-object v0

    .line 868
    :cond_6
    :try_start_6
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 869
    const/16 v0, 0x2000

    new-array v4, v0, [B

    move v0, v1

    move v2, v1

    .line 873
    :goto_11
    invoke-virtual {p0, v4}, Ljava/io/InputStream;->read([B)I
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_14} :catch_59

    move-result v5

    .line 874
    if-gtz v5, :cond_5d

    .line 893
    :cond_17
    :try_start_17
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_1a} :catch_88

    .line 896
    :goto_1a
    :try_start_1a
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 898
    array-length v1, v0

    const/4 v2, 0x2

    if-le v1, v2, :cond_8a

    const/4 v1, 0x0

    aget-byte v1, v0, v1

    const/16 v2, 0x1f

    if-ne v1, v2, :cond_8a

    const/4 v1, 0x1

    aget-byte v1, v0, v1
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_2c} :catch_59

    const/16 v2, -0x75

    if-ne v1, v2, :cond_8a

    .line 900
    :try_start_30
    new-instance v1, Ljava/util/zip/GZIPInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .line 901
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 902
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 904
    :goto_43
    invoke-virtual {v1, v3}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v4

    .line 905
    if-gtz v4, :cond_80

    .line 910
    invoke-virtual {v1}, Ljava/util/zip/GZIPInputStream;->close()V

    .line 911
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_4f
    .catch Ljava/lang/Throwable; {:try_start_30 .. :try_end_4f} :catch_85

    move-result-object v0

    move-object v1, v0

    .line 915
    :goto_51
    :try_start_51
    new-instance v0, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_58
    .catch Ljava/lang/Throwable; {:try_start_51 .. :try_end_58} :catch_59

    goto :goto_5

    .line 916
    :catch_59
    move-exception v0

    .line 917
    const-string v0, ""

    goto :goto_5

    .line 877
    :cond_5d
    const/4 v1, 0x0

    :try_start_5e
    invoke-virtual {v3, v4, v1, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 878
    add-int v1, v2, v5

    .line 880
    if-lez v5, :cond_7a

    sub-int v2, v1, v0

    if-lez v2, :cond_7a

    .line 881
    new-instance v0, Ljava/lang/String;

    const/4 v2, 0x0

    const-string v6, "UTF-8"

    invoke-direct {v0, v4, v2, v5, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 883
    const-string v2, "[DONE]"

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    :try_end_76
    .catch Ljava/lang/Throwable; {:try_start_5e .. :try_end_76} :catch_59

    move-result v0

    if-gez v0, :cond_17

    move v0, v1

    .line 888
    :cond_7a
    const/high16 v2, 0x800000

    if-gt v1, v2, :cond_17

    move v2, v1

    .line 891
    goto :goto_11

    .line 908
    :cond_80
    const/4 v5, 0x0

    :try_start_81
    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_84
    .catch Ljava/lang/Throwable; {:try_start_81 .. :try_end_84} :catch_85

    goto :goto_43

    .line 912
    :catch_85
    move-exception v1

    move-object v1, v0

    goto :goto_51

    .line 894
    :catch_88
    move-exception v0

    goto :goto_1a

    :cond_8a
    move-object v1, v0

    goto :goto_51
.end method

.method public static showCookieNames(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 553
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->UI:Landroid/os/Handler;

    new-instance v1, Lcom/nbasdws/zjsj/WebLogin$8;

    invoke-direct {v1, p0}, Lcom/nbasdws/zjsj/WebLogin$8;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 564
    return-void
.end method

.method public static updateStatus(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 538
    sget-object v0, Lcom/nbasdws/zjsj/WebLogin;->UI:Landroid/os/Handler;

    new-instance v1, Lcom/nbasdws/zjsj/WebLogin$7;

    invoke-direct {v1, p0}, Lcom/nbasdws/zjsj/WebLogin$7;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 549
    return-void
.end method
