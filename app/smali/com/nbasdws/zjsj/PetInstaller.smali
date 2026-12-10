.class public final Lcom/nbasdws/zjsj/PetInstaller;
.super Ljava/lang/Object;
.source "PetInstaller.java"


# static fields
.field private static volatile sLive:Lcom/nbasdws/zjsj/PetBall;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    return-void
.end method

.method public static applySize(I)V
    .registers 4

    .line 29
    :try_start_0
    sget-object v0, Lcom/nbasdws/zjsj/PetInstaller;->sLive:Lcom/nbasdws/zjsj/PetBall;

    .line 30
    if-nez v0, :cond_5

    .line 31
    return-void

    .line 33
    :cond_5
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 34
    new-instance v2, Lcom/nbasdws/zjsj/PetInstaller$1;

    invoke-direct {v2, v0, p0}, Lcom/nbasdws/zjsj/PetInstaller$1;-><init>(Lcom/nbasdws/zjsj/PetBall;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_17

    .line 44
    goto :goto_18

    .line 43
    :catch_17
    move-exception p0

    .line 45
    :goto_18
    return-void
.end method

.method public static attachWindow(Lcom/nbasdws/zjsj/PetBall;Ljava/lang/Object;Ljava/lang/Object;Landroid/view/View;)V
    .registers 4

    .line 119
    if-eqz p0, :cond_13

    if-eqz p1, :cond_13

    if-eqz p2, :cond_13

    if-nez p3, :cond_9

    goto :goto_13

    .line 123
    :cond_9
    :try_start_9
    check-cast p1, Landroid/view/WindowManager;

    check-cast p2, Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {p0, p1, p2, p3}, Lcom/nbasdws/zjsj/PetBall;->attach(Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;Landroid/view/View;)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_10} :catch_11

    .line 127
    goto :goto_12

    .line 126
    :catch_11
    move-exception p0

    .line 128
    :goto_12
    return-void

    .line 120
    :cond_13
    :goto_13
    return-void
.end method

.method public static install(Lcom/nbasdws/zjsj/GatewayService;Landroid/widget/LinearLayout;Landroid/view/View;)Lcom/nbasdws/zjsj/PetBall;
    .registers 8

    const-string v3, "FOXOPET"

    const-string v4, "install enter"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    const/4 v0, 0x0

    if-eqz p0, :cond_7a

    if-nez p1, :cond_d

    goto :goto_7a

    .line 61
    :cond_d
    :try_start_d
    new-instance v1, Lcom/nbasdws/zjsj/PetInstaller$2;

    invoke-direct {v1, p0}, Lcom/nbasdws/zjsj/PetInstaller$2;-><init>(Lcom/nbasdws/zjsj/GatewayService;)V

    .line 71
    new-instance v2, Lcom/nbasdws/zjsj/PetBall;

    invoke-direct {v2, p0, v1}, Lcom/nbasdws/zjsj/PetBall;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    const-string v3, "FOXOPET"

    const-string v4, "ball ctor ok"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    const-string v1, "ballX"

    const/16 v3, 0x28

    invoke-static {p0, v1, v3}, Lcom/nbasdws/zjsj/PetInstaller;->readInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v1

    .line 74
    const-string v3, "ballY"

    const/16 v4, 0x1f4

    invoke-static {p0, v3, v4}, Lcom/nbasdws/zjsj/PetInstaller;->readInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result p0

    .line 75
    const-string v3, "petSizeDp"

    const/16 v4, 0x96

    invoke-static {v3, v4}, Lcom/nbasdws/zjsj/PetInstaller;->readStaticInt(Ljava/lang/String;I)I

    move-result v3

    .line 77
    invoke-virtual {v2, v1, p0}, Lcom/nbasdws/zjsj/PetBall;->build(II)Landroid/widget/FrameLayout;

    move-result-object p0
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_3a} :catch_6f

    .line 78
    if-nez p0, :cond_3d

    .line 79
    return-object v0

    .line 84
    :cond_3d
    :try_start_3d
    invoke-virtual {v2, v3}, Lcom/nbasdws/zjsj/PetBall;->resize(I)V
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_3d .. :try_end_40} :catch_41

    .line 86
    goto :goto_42

    .line 85
    :catch_41
    move-exception v1

    .line 90
    :goto_42
    if-eqz p2, :cond_52

    .line 91
    :try_start_44
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 92
    if-eqz v1, :cond_52

    .line 93
    invoke-virtual {v1, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_4f
    .catch Ljava/lang/Throwable; {:try_start_44 .. :try_end_4f} :catch_50

    goto :goto_52

    .line 96
    :catch_50
    move-exception p2

    goto :goto_53

    .line 97
    :cond_52
    :goto_52
    nop

    .line 102
    :goto_53
    :try_start_53
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "FOXOPET"

    const-string v4, "install addView done"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5d
    .catch Ljava/lang/Throwable; {:try_start_53 .. :try_end_5d} :catch_64

    .line 105
    nop

    .line 107
    :try_start_5e
    invoke-virtual {v2}, Lcom/nbasdws/zjsj/PetBall;->bindGeometry()V

    sput-object v2, Lcom/nbasdws/zjsj/PetInstaller;->sLive:Lcom/nbasdws/zjsj/PetBall;
    :try_end_63
    .catch Ljava/lang/Throwable; {:try_start_5e .. :try_end_63} :catch_6f

    .line 108
    return-object v2

    .line 103
    :catch_64
    move-exception p0

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "FOXOPET"

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    return-object v0

    .line 109
    :catch_6f
    move-exception p0

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "FOXOPET"

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    return-object v0

    .line 57
    :cond_7a
    :goto_7a
    return-object v0
.end method

.method public static pokePet()V
    .registers 2

    sget-object v0, Lcom/nbasdws/zjsj/PetInstaller;->sLive:Lcom/nbasdws/zjsj/PetBall;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-string v1, "window.PetAPI&&window.PetAPI.poke&&window.PetAPI.poke()"

    invoke-virtual {v0, v1}, Lcom/nbasdws/zjsj/PetBall;->evalJsPublic(Ljava/lang/String;)V

    return-void
.end method

.method private static readInt(Ljava/lang/Object;Ljava/lang/String;I)I
    .registers 4

    .line 161
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 162
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 163
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 164
    instance-of p1, p0, Ljava/lang/Integer;

    if-eqz p1, :cond_1b

    .line 165
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1a} :catch_1c

    return p0

    .line 168
    :cond_1b
    goto :goto_1d

    .line 167
    :catch_1c
    move-exception p0

    .line 169
    :goto_1d
    return p2
.end method

.method private static readStaticInt(Ljava/lang/String;I)I
    .registers 3

    .line 147
    :try_start_0
    const-class v0, Lcom/nbasdws/zjsj/GatewayService;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 148
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 149
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 150
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_1a

    .line 151
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_19} :catch_1b

    return p0

    .line 154
    :cond_1a
    goto :goto_1c

    .line 153
    :catch_1b
    move-exception p0

    .line 155
    :goto_1c
    return p1
.end method

.method public static speak(I)V
    .registers 4

    sget-object v0, Lcom/nbasdws/zjsj/PetInstaller;->sLive:Lcom/nbasdws/zjsj/PetBall;

    if-nez v0, :cond_1d

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.PetAPI&&window.PetAPI.speakStart&&window.PetAPI.speakStart("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/nbasdws/zjsj/PetBall;->evalJsPublic(Ljava/lang/String;)V

    :cond_1d
    return-void
.end method

.method public static teardown(Lcom/nbasdws/zjsj/PetBall;)V
    .registers 2

    .line 132
    if-nez p0, :cond_3

    .line 133
    return-void

    .line 136
    :cond_3
    :try_start_3
    sget-object v0, Lcom/nbasdws/zjsj/PetInstaller;->sLive:Lcom/nbasdws/zjsj/PetBall;

    if-ne v0, p0, :cond_a

    .line 137
    const/4 v0, 0x0

    sput-object v0, Lcom/nbasdws/zjsj/PetInstaller;->sLive:Lcom/nbasdws/zjsj/PetBall;

    .line 139
    :cond_a
    invoke-virtual {p0}, Lcom/nbasdws/zjsj/PetBall;->destroy()V
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_d} :catch_e

    .line 141
    goto :goto_f

    .line 140
    :catch_e
    move-exception p0

    .line 142
    :goto_f
    return-void
.end method
