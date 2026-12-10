.class public final Lcom/nbasdws/zjsj/PermApi;
.super Ljava/lang/Object;
.source "PermApi.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    return-void
.end method

.method public static accessibility(Landroid/content/Context;)Z
    .registers 4

    .line 148
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "accessibility_enabled"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_f

    .line 149
    return v0

    .line 150
    :cond_f
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "enabled_accessibility_services"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 152
    if-nez v1, :cond_1c

    return v0

    .line 153
    :cond_1c
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_2c
    .catchall {:try_start_1 .. :try_end_2c} :catchall_2d

    return p0

    .line 154
    :catchall_2d
    move-exception p0

    .line 155
    return v0
.end method

.method public static allFiles(Landroid/content/Context;)Z
    .registers 2

    .line 58
    :try_start_0
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-ge p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 59
    :cond_8
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result p0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return p0

    .line 60
    :catchall_d
    move-exception p0

    .line 61
    const/4 p0, 0x0

    return p0
.end method

.method public static appList(Landroid/content/Context;)Z
    .registers 3

    .line 86
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_13

    const/16 v1, 0xa

    if-le p0, v1, :cond_12

    const/4 v0, 0x1

    :cond_12
    return v0

    .line 87
    :catchall_13
    move-exception p0

    .line 88
    return v0
.end method

.method public static battery(Landroid/content/Context;)Z
    .registers 5

    .line 67
    const/4 v0, 0x0

    :try_start_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    const/4 v3, 0x1

    if-ge v1, v2, :cond_9

    return v3

    .line 68
    :cond_9
    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 69
    if-eqz v1, :cond_1e

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result p0
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1f

    if-eqz p0, :cond_1e

    const/4 v0, 0x1

    :cond_1e
    return v0

    .line 70
    :catchall_1f
    move-exception p0

    .line 71
    return v0
.end method

.method public static dnd(Landroid/content/Context;)Z
    .registers 3

    .line 102
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 103
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Landroid/app/NotificationManager;->isNotificationPolicyAccessGranted()Z

    move-result p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_13

    if-eqz p0, :cond_12

    const/4 v0, 0x1

    :cond_12
    return v0

    .line 104
    :catchall_13
    move-exception p0

    .line 105
    return v0
.end method

.method private static flag(Z)I
    .registers 1

    .line 49
    return p0
.end method

.method private static go(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 235
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 236
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 237
    return-void
.end method

.method private static goAppDetail(Landroid/content/Context;)V
    .registers 4

    .line 229
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 230
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 231
    invoke-static {p0, v0}, Lcom/nbasdws/zjsj/PermApi;->go(Landroid/content/Context;Landroid/content/Intent;)V

    .line 232
    return-void
.end method

.method private static level(I)I
    .registers 1

    .line 53
    return p0
.end method

.method public static location(Landroid/content/Context;)I
    .registers 4

    .line 112
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {p0, v1}, Lcom/nbasdws/zjsj/PermApi;->perm(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    .line 113
    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {p0, v2}, Lcom/nbasdws/zjsj/PermApi;->perm(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    .line 114
    if-nez v1, :cond_12

    if-nez v2, :cond_12

    return v0

    .line 115
    :cond_12
    const-string v1, "location"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/location/LocationManager;

    .line 116
    const/4 v1, 0x1

    if-eqz p0, :cond_26

    const-string v2, "gps"

    invoke-virtual {p0, v2}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p0
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_2b

    if-eqz p0, :cond_26

    const/4 v0, 0x1

    .line 117
    :cond_26
    if-eqz v0, :cond_29

    goto :goto_2a

    :cond_29
    const/4 v1, 0x2

    :goto_2a
    return v1

    .line 118
    :catchall_2b
    move-exception p0

    .line 119
    return v0
.end method

.method public static notifListener(Landroid/content/Context;)Z
    .registers 4

    .line 125
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "enabled_notification_listeners"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 127
    if-eqz v1, :cond_20

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_21

    if-eqz p0, :cond_20

    const/4 v0, 0x1

    :cond_20
    return v0

    .line 128
    :catchall_21
    move-exception p0

    .line 129
    return v0
.end method

.method public static notifications(Landroid/content/Context;)Z
    .registers 4

    .line 161
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 162
    if-nez p0, :cond_c

    return v0

    .line 163
    :cond_c
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_17

    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result p0
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_19

    return p0

    .line 164
    :cond_17
    const/4 p0, 0x1

    return p0

    .line 165
    :catchall_19
    move-exception p0

    .line 166
    return v0
.end method

.method public static open(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 184
    if-nez p1, :cond_4

    const-string p1, ""

    .line 186
    :cond_4
    :try_start_4
    const-string v0, "background"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 187
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/PermApi;->go(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_125

    .line 188
    :cond_18
    const-string v0, "overlay"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_126

    const-string v1, "package:"

    if-eqz v0, :cond_47

    .line 189
    :try_start_22
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 190
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 191
    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/PermApi;->go(Landroid/content/Context;Landroid/content/Intent;)V

    .line 192
    goto/16 :goto_125

    :cond_47
    const-string v0, "all_files"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_4d
    .catchall {:try_start_22 .. :try_end_4d} :catchall_126

    if-eqz v0, :cond_80

    .line 194
    :try_start_4f
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 195
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 196
    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/PermApi;->go(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_72
    .catchall {:try_start_4f .. :try_end_72} :catchall_73

    goto :goto_7e

    .line 197
    :catchall_73
    move-exception p1

    .line 198
    :try_start_74
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/PermApi;->go(Landroid/content/Context;Landroid/content/Intent;)V

    .line 199
    :goto_7e
    goto/16 :goto_125

    .line 200
    :cond_80
    const-string v0, "app_list"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_122

    const-string v0, "calendar"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_122

    const-string v0, "root"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_122

    const-string v0, "local_network"

    .line 201
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a2

    goto/16 :goto_122

    .line 203
    :cond_a2
    const-string v0, "notification_policy"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    .line 204
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.NOTIFICATION_POLICY_ACCESS_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/PermApi;->go(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_125

    .line 205
    :cond_b6
    const-string v0, "location"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    .line 206
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.LOCATION_SOURCE_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/PermApi;->go(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_125

    .line 207
    :cond_c9
    const-string v0, "notification_history"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_dc

    .line 208
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/PermApi;->go(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_125

    .line 209
    :cond_dc
    const-string v0, "usage_access"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ef

    .line 210
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/PermApi;->go(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_125

    .line 211
    :cond_ef
    const-string v0, "accessibility"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_102

    .line 212
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/PermApi;->go(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_125

    .line 213
    :cond_102
    const-string v0, "notifications"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11e

    .line 214
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 215
    const-string v0, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 216
    invoke-static {p0, p1}, Lcom/nbasdws/zjsj/PermApi;->go(Landroid/content/Context;Landroid/content/Intent;)V

    .line 217
    goto :goto_125

    .line 218
    :cond_11e
    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->goAppDetail(Landroid/content/Context;)V

    goto :goto_125

    .line 202
    :cond_122
    :goto_122
    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->goAppDetail(Landroid/content/Context;)V
    :try_end_125
    .catchall {:try_start_74 .. :try_end_125} :catchall_126

    .line 225
    :goto_125
    goto :goto_12c

    .line 220
    :catchall_126
    move-exception p1

    .line 222
    :try_start_127
    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->goAppDetail(Landroid/content/Context;)V
    :try_end_12a
    .catchall {:try_start_127 .. :try_end_12a} :catchall_12b

    .line 224
    goto :goto_12c

    .line 223
    :catchall_12b
    move-exception p0

    .line 226
    :goto_12c
    return-void
.end method

.method public static overlay(Landroid/content/Context;)Z
    .registers 3

    .line 77
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_8

    const/4 p0, 0x1

    return p0

    .line 78
    :cond_8
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return p0

    .line 79
    :catchall_d
    move-exception p0

    .line 80
    const/4 p0, 0x0

    return p0
.end method

.method private static perm(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 94
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_9

    if-nez p0, :cond_8

    const/4 v0, 0x1

    :cond_8
    return v0

    .line 95
    :catchall_9
    move-exception p0

    .line 96
    return v0
.end method

.method public static root()Z
    .registers 5

    .line 171
    const-string v0, "/sbin/su"

    const-string v1, "/su/bin/su"

    const-string v2, "/system/bin/su"

    const-string v3, "/system/xbin/su"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 172
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_e
    const/4 v3, 0x4

    if-ge v2, v3, :cond_25

    .line 174
    :try_start_11
    new-instance v3, Ljava/io/File;

    aget-object v4, v0, v2

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3
    :try_end_1c
    .catchall {:try_start_11 .. :try_end_1c} :catchall_21

    if-eqz v3, :cond_20

    const/4 v0, 0x1

    return v0

    .line 176
    :cond_20
    goto :goto_22

    .line 175
    :catchall_21
    move-exception v3

    .line 172
    :goto_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 178
    :cond_25
    return v1
.end method

.method public static status(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 29
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 30
    const-string v1, "{\"ok\":true"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 31
    const-string v1, ",\"background\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->battery(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/PermApi;->flag(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 32
    const-string v1, ",\"overlay\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->overlay(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/PermApi;->flag(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 33
    const-string v1, ",\"app_list\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->appList(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/PermApi;->flag(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 34
    const-string v1, ",\"calendar\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "android.permission.READ_CALENDAR"

    invoke-static {p0, v2}, Lcom/nbasdws/zjsj/PermApi;->perm(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/PermApi;->flag(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 35
    const-string v1, ",\"notification_policy\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->dnd(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/PermApi;->flag(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 36
    const-string v1, ",\"location\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->location(Landroid/content/Context;)I

    move-result v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/PermApi;->level(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 37
    const-string v1, ",\"notification_history\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->notifListener(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/PermApi;->flag(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 38
    const-string v1, ",\"usage_access\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->usage(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/PermApi;->flag(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 39
    const-string v1, ",\"accessibility\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->accessibility(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/PermApi;->flag(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 40
    const-string v1, ",\"notifications\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->notifications(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/PermApi;->flag(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 41
    const-string v1, ",\"root\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {}, Lcom/nbasdws/zjsj/PermApi;->root()Z

    move-result v2

    invoke-static {v2}, Lcom/nbasdws/zjsj/PermApi;->flag(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 42
    const-string v1, ",\"all_files\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->allFiles(Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Lcom/nbasdws/zjsj/PermApi;->flag(Z)I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 43
    const-string p0, ",\"local_network\":-1"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 44
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 45
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static usage(Landroid/content/Context;)Z
    .registers 5

    .line 135
    nop

    .line 136
    const/4 v0, 0x0

    :try_start_2
    const-string v1, "appops"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager;

    .line 137
    if-nez v1, :cond_d

    return v0

    .line 138
    :cond_d
    const-string v2, "android:get_usage_stats"

    .line 139
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 138
    invoke-virtual {v1, v2, v3, p0}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result p0
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_1f

    .line 140
    if-nez p0, :cond_1e

    const/4 v0, 0x1

    :cond_1e
    return v0

    .line 141
    :catchall_1f
    move-exception p0

    .line 142
    return v0
.end method
