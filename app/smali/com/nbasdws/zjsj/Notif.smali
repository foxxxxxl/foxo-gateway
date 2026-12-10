.class public final Lcom/nbasdws/zjsj/Notif;
.super Ljava/lang/Object;
.source "Notif.java"


# static fields
.field public static final CH:Ljava/lang/String; = "zjsj_gateway"

.field private static final ICON:I = 0x108007c

.field public static final ID:I = 0x1


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    return-void
.end method

.method private static ac(Landroid/content/Context;)Landroid/content/Context;
    .registers 2

    .line 25
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 26
    if-nez v0, :cond_7

    goto :goto_8

    :cond_7
    move-object p0, v0

    :goto_8
    return-object p0
.end method

.method public static allowed(Landroid/content/Context;)Z
    .registers 2

    .line 71
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->nm(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object p0

    .line 72
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_10

    if-eqz p0, :cond_e

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :cond_f
    :goto_f
    return v0

    .line 73
    :catchall_10
    move-exception p0

    .line 74
    return v0
.end method

.method private static appPi(Landroid/content/Context;)Landroid/app/PendingIntent;
    .registers 4

    .line 48
    new-instance v0, Landroid/content/Intent;

    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->ac(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/nbasdws/zjsj/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 49
    const/high16 v1, 0x30000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 50
    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->ac(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const/16 v1, 0x9

    invoke-static {}, Lcom/nbasdws/zjsj/Notif;->piFlags()I

    move-result v2

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method public static build(Landroid/content/Context;Z)Landroid/app/Notification;
    .registers 6

    .line 93
    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->ensureChannel(Landroid/content/Context;)V

    .line 95
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_15

    .line 96
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->ac(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    const-string v2, "zjsj_gateway"

    invoke-direct {v0, v1, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1e

    .line 98
    :cond_15
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->ac(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 100
    :goto_1e
    const v1, 0x108007c

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 101
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 102
    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    .line 103
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 104
    if-eqz p1, :cond_55

    .line 105
    const-string p1, "FOXO \u7f51\u5173 \u00b7 \u8fd0\u884c\u4e2d"

    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 106
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8f6c\u53d1\u4e2d: http://127.0.0.1:"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget v3, Lcom/nbasdws/zjsj/GatewayService;->port:I

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "/v1"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    goto :goto_5f

    .line 108
    :cond_55
    const-string p1, "FOXO \u7f51\u5173 \u00b7 \u672a\u542f\u52a8"

    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 109
    const-string p1, "\u70b9\u300c\u5f00\u542f\u7f51\u5173\u300d\u542f\u52a8\u672c\u5730\u8f6c\u53d1"

    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 111
    :goto_5f
    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->appPi(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 112
    const-string p1, "com.nbasdws.zjsj.START"

    invoke-static {p0, p1, v2}, Lcom/nbasdws/zjsj/Notif;->svcPi(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object p1

    const-string v2, "\u5f00\u542f\u7f51\u5173"

    invoke-virtual {v0, v1, v2, p1}, Landroid/app/Notification$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 113
    const-string p1, "com.nbasdws.zjsj.STOP"

    const/4 v2, 0x2

    invoke-static {p0, p1, v2}, Lcom/nbasdws/zjsj/Notif;->svcPi(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object p0

    const-string p1, "\u5173\u95ed\u7f51\u5173"

    invoke-virtual {v0, v1, p1, p0}, Landroid/app/Notification$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 114
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method private static ensureChannel(Landroid/content/Context;)V
    .registers 5

    .line 79
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_7

    .line 80
    return-void

    .line 82
    :cond_7
    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->nm(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object p0

    .line 83
    if-nez p0, :cond_e

    .line 84
    return-void

    .line 86
    :cond_e
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "\u672c\u5730\u7f51\u5173"

    const/4 v2, 0x2

    const-string v3, "zjsj_gateway"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 87
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 88
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 89
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 90
    return-void
.end method

.method public static hide(Landroid/content/Context;)V
    .registers 2

    .line 130
    :try_start_0
    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->nm(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object p0

    .line 131
    if-eqz p0, :cond_a

    .line 132
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 135
    :cond_a
    goto :goto_c

    .line 134
    :catchall_b
    move-exception p0

    .line 136
    :goto_c
    return-void
.end method

.method private static nm(Landroid/content/Context;)Landroid/app/NotificationManager;
    .registers 2

    .line 30
    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->ac(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    return-object p0
.end method

.method public static openSettings(Landroid/content/Context;)V
    .registers 5

    .line 140
    const/high16 v0, 0x10000000

    :try_start_2
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 141
    const-string v2, "android.provider.extra.APP_PACKAGE"

    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->ac(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 142
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 143
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1c
    .catchall {:try_start_2 .. :try_end_1c} :catchall_1d

    .line 144
    return-void

    .line 145
    :catchall_1d
    move-exception v1

    .line 148
    :try_start_1e
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 149
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->ac(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 150
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 151
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_4d
    .catchall {:try_start_1e .. :try_end_4d} :catchall_4e

    .line 153
    goto :goto_4f

    .line 152
    :catchall_4e
    move-exception p0

    .line 154
    :goto_4f
    return-void
.end method

.method private static piFlags()I
    .registers 1

    .line 34
    nop

    .line 35
    nop

    .line 36
    nop

    .line 38
    const/high16 v0, 0xc000000

    return v0
.end method

.method public static request(Landroid/app/Activity;)V
    .registers 3

    .line 56
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_a

    .line 57
    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->openSettings(Landroid/content/Context;)V

    .line 58
    return-void

    .line 60
    :cond_a
    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->allowed(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 61
    return-void

    .line 63
    :cond_11
    new-instance v0, Lcom/nbasdws/zjsj/NotifReq;

    invoke-direct {v0, p0}, Lcom/nbasdws/zjsj/NotifReq;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    .line 65
    goto :goto_1b

    .line 64
    :catchall_1a
    move-exception p0

    .line 66
    :goto_1b
    return-void
.end method

.method public static show(Landroid/content/Context;Z)V
    .registers 3

    .line 119
    :try_start_0
    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->nm(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v0

    .line 120
    if-nez v0, :cond_7

    .line 121
    return-void

    .line 123
    :cond_7
    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/Notif;->build(Landroid/content/Context;Z)Landroid/app/Notification;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 125
    goto :goto_11

    .line 124
    :catchall_10
    move-exception p0

    .line 126
    :goto_11
    return-void
.end method

.method private static svcPi(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;
    .registers 6

    .line 42
    new-instance v0, Landroid/content/Intent;

    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->ac(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/nbasdws/zjsj/GatewayService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 43
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 44
    invoke-static {p0}, Lcom/nbasdws/zjsj/Notif;->ac(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {}, Lcom/nbasdws/zjsj/Notif;->piFlags()I

    move-result p1

    invoke-static {p0, p2, v0, p1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method
