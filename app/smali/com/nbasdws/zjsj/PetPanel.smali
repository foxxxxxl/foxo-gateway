.class public final Lcom/nbasdws/zjsj/PetPanel;
.super Ljava/lang/Object;
.source "PetPanel.java"


# static fields
.field private static final BTN_CLOSE:I = -0xd4d4cd

.field private static final BTN_RESTART:I = -0xe0e0c

.field private static final BUBBLE_BG:I = -0x1

.field private static final TEXT_DARK:I = -0xe5e5e2

.field private static final TEXT_GRAY:I = -0x95958b


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    return-void
.end method

.method private static dp(FI)I
    .registers 2

    .line 149
    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static style(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .registers 16

    .line 35
    if-eqz p0, :cond_105

    if-nez p1, :cond_6

    goto/16 :goto_105

    .line 39
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 42
    const/16 v0, 0x10

    invoke-static {p0, v0}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v1

    const/16 v2, 0xc

    invoke-static {p0, v2}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v2

    invoke-static {p0, v0}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v3

    const/16 v4, 0xe

    invoke-static {p0, v4}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v4

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 43
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 44
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 45
    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v3, p0

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 46
    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 47
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/high16 v6, 0x14000000

    invoke-virtual {v1, v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 48
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 49
    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v1, p0

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 50
    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 52
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 53
    const/16 v6, 0xa

    invoke-static {p0, v6}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 54
    const/4 v7, 0x6

    invoke-static {p0, v7}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 55
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    .line 58
    move v7, v2

    :goto_73
    if-ge v7, v1, :cond_102

    .line 59
    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 60
    if-nez v8, :cond_7d

    .line 61
    goto/16 :goto_fe

    .line 63
    :cond_7d
    instance-of v9, v8, Landroid/widget/Button;

    if-eqz v9, :cond_88

    .line 64
    check-cast v8, Landroid/widget/Button;

    invoke-static {v8, p0, v2}, Lcom/nbasdws/zjsj/PetPanel;->styleButton(Landroid/widget/Button;FZ)V

    goto/16 :goto_fe

    .line 65
    :cond_88
    instance-of v9, v8, Landroid/widget/TextView;

    if-eqz v9, :cond_af

    .line 66
    check-cast v8, Landroid/widget/TextView;

    .line 67
    invoke-virtual {v8}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v9

    instance-of v9, v9, Ljava/lang/String;

    if-eqz v9, :cond_9d

    invoke-virtual {v8}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    goto :goto_9f

    :cond_9d
    const-string v9, ""

    .line 68
    :goto_9f
    const-string v10, "st"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ab

    .line 69
    invoke-static {v8, p0}, Lcom/nbasdws/zjsj/PetPanel;->styleStat(Landroid/widget/TextView;F)V

    goto :goto_ae

    .line 71
    :cond_ab
    invoke-static {v8, p0}, Lcom/nbasdws/zjsj/PetPanel;->styleTitle(Landroid/widget/TextView;F)V

    .line 73
    :goto_ae
    goto :goto_fe

    :cond_af
    instance-of v9, v8, Landroid/widget/LinearLayout;

    if-eqz v9, :cond_fe

    .line 74
    check-cast v8, Landroid/widget/LinearLayout;

    .line 75
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 76
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 77
    invoke-static {p0, v6}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 78
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    invoke-virtual {v8}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v9

    .line 81
    move v10, v2

    :goto_cb
    if-ge v10, v9, :cond_fe

    .line 82
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    .line 83
    instance-of v12, v11, Landroid/widget/Button;

    if-nez v12, :cond_d6

    .line 84
    goto :goto_fb

    .line 86
    :cond_d6
    check-cast v11, Landroid/widget/Button;

    .line 88
    if-lez v10, :cond_dc

    move v12, v5

    goto :goto_dd

    :cond_dc
    move v12, v2

    :goto_dd
    invoke-static {v11, p0, v12}, Lcom/nbasdws/zjsj/PetPanel;->styleButton(Landroid/widget/Button;FZ)V

    .line 89
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v12, v2, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 91
    const/16 v13, 0x8

    if-nez v10, :cond_f2

    .line 92
    invoke-static {p0, v13}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    goto :goto_f8

    .line 94
    :cond_f2
    invoke-static {p0, v13}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 96
    :goto_f8
    invoke-virtual {v11, v12}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_fb
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_fb} :catch_103

    .line 81
    :goto_fb
    add-int/lit8 v10, v10, 0x1

    goto :goto_cb

    .line 58
    :cond_fe
    :goto_fe
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_73

    .line 101
    :cond_102
    goto :goto_104

    .line 100
    :catch_103
    move-exception p0

    .line 102
    :goto_104
    return-void

    .line 36
    :cond_105
    :goto_105
    return-void
.end method

.method private static styleButton(Landroid/widget/Button;FZ)V
    .registers 8

    .line 129
    const/high16 v0, 0x41580000    # 13.5f

    :try_start_2
    invoke-virtual {p0, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 130
    if-eqz p2, :cond_9

    const/4 v0, -0x1

    goto :goto_c

    :cond_9
    const v0, -0xe5e5e2

    :goto_c
    invoke-virtual {p0, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 131
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 132
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 133
    const/16 v1, 0x11

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setGravity(I)V

    .line 134
    const/16 v1, 0xa

    invoke-static {p1, v1}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v2

    const/16 v3, 0x9

    invoke-static {p1, v3}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v4

    invoke-static {p1, v1}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v1

    invoke-static {p1, v3}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v3

    invoke-virtual {p0, v2, v4, v1, v3}, Landroid/widget/Button;->setPadding(IIII)V

    .line 135
    const/16 v1, 0x28

    invoke-static {p1, v1}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/widget/Button;->setMinHeight(I)V

    .line 136
    invoke-static {p1, v1}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 137
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 139
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 140
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 141
    const/high16 v0, 0x41400000    # 12.0f

    mul-float/2addr p1, v0

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 142
    if-eqz p2, :cond_5c

    const p1, -0xd4d4cd

    goto :goto_5f

    :cond_5c
    const p1, -0xe0e0c

    :goto_5f
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 143
    invoke-virtual {p0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_65
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_65} :catch_66

    .line 145
    goto :goto_67

    .line 144
    :catch_66
    move-exception p0

    .line 146
    :goto_67
    return-void
.end method

.method private static styleStat(Landroid/widget/TextView;F)V
    .registers 4

    .line 117
    const/high16 v0, 0x41500000    # 13.0f

    :try_start_2
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 118
    const v0, -0x95958b

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 119
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 120
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 121
    const/4 v1, 0x4

    invoke-static {p1, v1}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result v1

    invoke-virtual {p0, v0, v1, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 122
    const/4 v0, 0x2

    invoke-static {p1, v0}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_27} :catch_28

    .line 124
    goto :goto_29

    .line 123
    :catch_28
    move-exception p0

    .line 125
    :goto_29
    return-void
.end method

.method private static styleTitle(Landroid/widget/TextView;F)V
    .registers 3

    .line 106
    const/high16 v0, 0x41700000    # 15.0f

    :try_start_2
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 107
    const v0, -0xe5e5e2

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 108
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 109
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 110
    const/4 v0, 0x2

    invoke-static {p1, v0}, Lcom/nbasdws/zjsj/PetPanel;->dp(FI)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_1f} :catch_20

    .line 112
    goto :goto_21

    .line 111
    :catch_20
    move-exception p0

    .line 113
    :goto_21
    return-void
.end method
