.class public final Lcom/nbasdws/zjsj/PetChat;
.super Ljava/lang/Object;
.source "PetChat.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/TextView$OnEditorActionListener;
.implements Landroid/content/DialogInterface$OnDismissListener;


# static fields
.field private static final SYS_PROMPT:Ljava/lang/String; = "\u4f60\u662f FOXO \u684c\u5ba0\uff0c\u4e00\u53ea\u4f4f\u5728\u624b\u673a\u5c4f\u5e55\u4e0a\u7684\u5c0f\u7cbe\u7075\u3002\u8bf4\u8bdd\u7b80\u77ed\u3001\u53e3\u8bed\u5316\u3001\u5e26\u70b9\u4fcf\u76ae\uff0c\u4e00\u822c\u4e0d\u8d85\u8fc7\u4e24\u53e5\u8bdd\u3002\u4e0d\u8981\u7528\u5217\u8868\u3001\u4e0d\u8981\u7528 markdown\u3001\u4e0d\u8981\u81ea\u79f0 AI\u3002"


# instance fields
.field private bubble:Landroid/widget/LinearLayout;

.field private bubbleBody:Landroid/widget/TextView;

.field private busy:Z

.field private final ctx:Landroid/content/Context;

.field private dialog:Landroid/app/Dialog;

.field private final history:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final host:Landroid/widget/LinearLayout;

.field private input:Landroid/widget/EditText;

.field private sendBtn:Landroid/widget/Button;

.field private final ui:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .registers 5

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->ui:Landroid/os/Handler;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->history:Ljava/util/List;

    .line 68
    iput-object p1, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    .line 69
    iput-object p2, p0, Lcom/nbasdws/zjsj/PetChat;->host:Landroid/widget/LinearLayout;

    .line 70
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetChat;->buildBubble()V

    .line 71
    return-void
.end method

.method private ask(Ljava/lang/String;)V
    .registers 7

    .line 424
    iget-boolean v0, p0, Lcom/nbasdws/zjsj/PetChat;->busy:Z

    if-eqz v0, :cond_a

    .line 425
    const-string p1, "\u6211\u8fd8\u5728\u60f3\u4e0a\u4e00\u4e2a\u95ee\u9898\u2026"

    invoke-virtual {p0, p1}, Lcom/nbasdws/zjsj/PetChat;->showBubbleText(Ljava/lang/String;)V

    .line 426
    return-void

    .line 428
    :cond_a
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/nbasdws/zjsj/PetChat;->busy:Z

    .line 429
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetChat;->history:Ljava/util/List;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "user"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    aput-object p1, v2, v0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 430
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x10

    if-le v0, v1, :cond_2b

    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->history:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 431
    :cond_2b
    const-string v0, "\u2026\u2026"

    invoke-virtual {p0, v0}, Lcom/nbasdws/zjsj/PetChat;->showBubbleText(Ljava/lang/String;)V

    .line 432
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/nbasdws/zjsj/ChatTask;

    invoke-direct {v1, p0, p1}, Lcom/nbasdws/zjsj/ChatTask;-><init>(Lcom/nbasdws/zjsj/PetChat;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 433
    return-void
.end method

.method private bubbleWidth()I
    .registers 4

    .line 80
    nop

    .line 82
    const/16 v0, 0x96

    :try_start_3
    sget v1, Lcom/nbasdws/zjsj/GatewayService;->petSizeDp:I
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_5} :catch_6

    .line 84
    goto :goto_8

    .line 83
    :catch_6
    move-exception v1

    .line 85
    move v1, v0

    :goto_8
    const/16 v2, 0x50

    if-ge v1, v2, :cond_d

    goto :goto_e

    .line 86
    :cond_d
    move v0, v1

    :goto_e
    int-to-float v0, v0

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v0, v1

    .line 87
    const/high16 v1, 0x43020000    # 130.0f

    cmpg-float v2, v0, v1

    if-gez v2, :cond_1a

    .line 88
    move v0, v1

    :cond_1a
    const/high16 v1, 0x43480000    # 200.0f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_21

    .line 89
    move v0, v1

    :cond_21
    invoke-direct {p0, v0}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v0

    return v0
.end method

.method private buildBubble()V
    .registers 7

    .line 93
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->host:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 94
    :cond_5
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 95
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    const/high16 v2, 0x41500000    # 13.0f

    invoke-direct {p0, v2}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, v4}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v2

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 98
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 99
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 100
    const v3, -0xd000001

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 101
    const/high16 v3, 0x14000000

    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 102
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 104
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 105
    const-string v3, "FOXO"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    const v3, -0x758301

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 107
    const/high16 v3, 0x41280000    # 10.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 108
    const/4 v3, 0x0

    invoke-virtual {v2, v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 109
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 111
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/nbasdws/zjsj/PetChat;->bubbleBody:Landroid/widget/TextView;

    .line 112
    iget-object v2, p0, Lcom/nbasdws/zjsj/PetChat;->bubbleBody:Landroid/widget/TextView;

    const v3, -0xe5e5e2

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 113
    iget-object v2, p0, Lcom/nbasdws/zjsj/PetChat;->bubbleBody:Landroid/widget/TextView;

    const/high16 v3, 0x41480000    # 12.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 114
    iget-object v2, p0, Lcom/nbasdws/zjsj/PetChat;->bubbleBody:Landroid/widget/TextView;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {p0, v3}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 115
    iget-object v2, p0, Lcom/nbasdws/zjsj/PetChat;->bubbleBody:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetChat;->bubbleWidth()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 116
    iget-object v2, p0, Lcom/nbasdws/zjsj/PetChat;->bubbleBody:Landroid/widget/TextView;

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 117
    iget-object v2, p0, Lcom/nbasdws/zjsj/PetChat;->bubbleBody:Landroid/widget/TextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 118
    iget-object v2, p0, Lcom/nbasdws/zjsj/PetChat;->bubbleBody:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 121
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetChat;->bubbleWidth()I

    move-result v3

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 122
    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 123
    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 124
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 127
    iput-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    .line 128
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetChat;->host:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 129
    return-void
.end method

.method private createDialog()Landroid/app/Dialog;
    .registers 12

    .line 310
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 311
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 313
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 314
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 315
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {p0, v5}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v7

    invoke-virtual {v2, v4, v6, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 316
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 317
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 318
    const v4, -0x80806

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 319
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 321
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 322
    const-string v4, "\u548c\u5979\u8bf4\u70b9\u4ec0\u4e48"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 323
    const v4, -0xeeeeef

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 324
    const/high16 v4, 0x41580000    # 13.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 325
    const/4 v6, 0x0

    invoke-virtual {v3, v6, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 326
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 328
    new-instance v3, Landroid/widget/EditText;

    iget-object v7, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    invoke-direct {v3, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    .line 329
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    const-string v7, "\u804a\u4e24\u53e5\u2026"

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 330
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    const v7, -0xe5e5e2

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setTextColor(I)V

    .line 331
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    const v8, -0x65655a

    invoke-virtual {v3, v8}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 332
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setTextSize(F)V

    .line 333
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 334
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v3, v9, v6, v9, v8}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 335
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    const v6, 0x20001

    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setInputType(I)V

    .line 336
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    const/4 v6, 0x4

    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 337
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    invoke-virtual {v3, p0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 338
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v10, -0x1

    invoke-direct {v6, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 341
    new-instance v3, Landroid/widget/Button;

    iget-object v6, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    invoke-direct {v3, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->sendBtn:Landroid/widget/Button;

    .line 342
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->sendBtn:Landroid/widget/Button;

    const-string v6, "\u53d1\u9001"

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 343
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->sendBtn:Landroid/widget/Button;

    invoke-virtual {v3, v10}, Landroid/widget/Button;->setTextColor(I)V

    .line 344
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->sendBtn:Landroid/widget/Button;

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextSize(F)V

    .line 345
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 346
    const/high16 v4, 0x41500000    # 13.0f

    invoke-direct {p0, v4}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 347
    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 348
    iget-object v4, p0, Lcom/nbasdws/zjsj/PetChat;->sendBtn:Landroid/widget/Button;

    invoke-virtual {v4, v3}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 349
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->sendBtn:Landroid/widget/Button;

    invoke-direct {p0, v5}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v4

    invoke-direct {p0, v5}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v5

    invoke-virtual {v3, v9, v4, v9, v5}, Landroid/widget/Button;->setPadding(IIII)V

    .line 350
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->sendBtn:Landroid/widget/Button;

    invoke-virtual {v3, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 351
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 353
    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 354
    iget-object v4, p0, Lcom/nbasdws/zjsj/PetChat;->sendBtn:Landroid/widget/Button;

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 357
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 358
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 359
    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 361
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 362
    if-eqz v1, :cond_155

    .line 363
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v9}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 364
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_136

    .line 365
    const/16 v2, 0x7f6

    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    goto :goto_13b

    .line 367
    :cond_136
    const/16 v2, 0x7d2

    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    .line 369
    :goto_13b
    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 370
    const/16 v2, 0x24

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 372
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 373
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 374
    const v3, 0x3eb33333    # 0.35f

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 375
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 377
    :cond_155
    return-object v0
.end method

.method private deadAbovePet()I
    .registers 3

    .line 171
    :try_start_0
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->rect()[I

    move-result-object v0

    .line 172
    if-eqz v0, :cond_f

    const/4 v1, 0x3

    aget v1, v0, v1

    if-lez v1, :cond_f

    const/4 v1, 0x1

    aget v0, v0, v1
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_e} :catch_10

    return v0

    .line 174
    :cond_f
    goto :goto_11

    .line 173
    :catch_10
    move-exception v0

    .line 175
    :goto_11
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetChat;->petSizePx()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private dp(F)I
    .registers 3

    .line 74
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 75
    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 76
    if-gtz p1, :cond_14

    const/4 p1, 0x1

    :cond_14
    return p1
.end method

.method private petSizePx()I
    .registers 4

    .line 153
    nop

    .line 155
    const/16 v0, 0x96

    :try_start_3
    sget v1, Lcom/nbasdws/zjsj/GatewayService;->petSizeDp:I
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_5} :catch_6

    .line 157
    goto :goto_8

    .line 156
    :catch_6
    move-exception v1

    .line 158
    move v1, v0

    :goto_8
    const/16 v2, 0x50

    if-ge v1, v2, :cond_d

    goto :goto_e

    .line 159
    :cond_d
    move v0, v1

    :goto_e
    const/16 v1, 0x140

    if-le v0, v1, :cond_13

    .line 160
    move v0, v1

    :cond_13
    int-to-float v0, v0

    iget-object v1, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private placeDialog()V
    .registers 19

    .line 243
    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/nbasdws/zjsj/PetChat;->dialog:Landroid/app/Dialog;

    if-eqz v2, :cond_173

    iget-object v2, v1, Lcom/nbasdws/zjsj/PetChat;->host:Landroid/widget/LinearLayout;

    if-nez v2, :cond_c

    goto/16 :goto_173

    .line 244
    :cond_c
    iget-object v2, v1, Lcom/nbasdws/zjsj/PetChat;->dialog:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 245
    if-nez v2, :cond_15

    return-void

    .line 246
    :cond_15
    iget-object v3, v1, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    .line 247
    iget v4, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 248
    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 249
    invoke-direct/range {p0 .. p0}, Lcom/nbasdws/zjsj/PetChat;->petSizePx()I

    move-result v5

    .line 252
    nop

    .line 253
    nop

    .line 254
    nop

    .line 256
    const/4 v6, 0x1

    const/4 v7, 0x0

    :try_start_2c
    iget-object v8, v1, Lcom/nbasdws/zjsj/PetChat;->host:Landroid/widget/LinearLayout;

    invoke-virtual {v8}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    .line 257
    instance-of v9, v8, Landroid/view/WindowManager$LayoutParams;

    if-eqz v9, :cond_44

    .line 258
    check-cast v8, Landroid/view/WindowManager$LayoutParams;

    .line 259
    iget v9, v8, Landroid/view/WindowManager$LayoutParams;->x:I
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_2c .. :try_end_3a} :catch_48

    .line 260
    :try_start_3a
    iget v8, v8, Landroid/view/WindowManager$LayoutParams;->y:I
    :try_end_3c
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_3c} :catch_41

    .line 261
    nop

    .line 264
    move v10, v9

    move v9, v8

    move v8, v6

    goto :goto_47

    .line 263
    :catch_41
    move-exception v0

    move v10, v9

    goto :goto_4a

    .line 264
    :cond_44
    move v8, v7

    move v9, v8

    move v10, v9

    :goto_47
    goto :goto_4c

    .line 263
    :catch_48
    move-exception v0

    move v10, v7

    .line 265
    :goto_4a
    move v8, v7

    move v9, v8

    :goto_4c
    iget-object v11, v1, Lcom/nbasdws/zjsj/PetChat;->host:Landroid/widget/LinearLayout;

    invoke-virtual {v11}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v11

    .line 266
    if-ge v11, v5, :cond_55

    .line 267
    move v11, v5

    :cond_55
    const/4 v12, 0x2

    if-nez v8, :cond_63

    .line 268
    new-array v9, v12, [I

    .line 269
    iget-object v10, v1, Lcom/nbasdws/zjsj/PetChat;->host:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->getLocationOnScreen([I)V

    .line 270
    aget v10, v9, v7

    .line 271
    aget v9, v9, v6

    .line 273
    :cond_63
    const/4 v13, 0x0

    .line 275
    :try_start_64
    invoke-static {}, Lcom/nbasdws/zjsj/PetGeom;->rect()[I

    move-result-object v14
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_64 .. :try_end_68} :catch_6b

    .line 277
    nop

    .line 278
    move-object v13, v14

    goto :goto_6c

    .line 276
    :catch_6b
    move-exception v0

    .line 278
    :goto_6c
    add-int v14, v9, v11

    .line 279
    sub-int/2addr v14, v5

    .line 280
    int-to-float v15, v5

    const v16, 0x3f7a1cac    # 0.977f

    mul-float v15, v15, v16

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    add-int/2addr v14, v15

    .line 281
    div-int/lit8 v15, v5, 0x2

    add-int/2addr v15, v10

    .line 282
    if-eqz v13, :cond_93

    const/16 v16, 0x3

    aget v17, v13, v16

    if-lez v17, :cond_93

    .line 283
    aget v6, v13, v6

    add-int/2addr v6, v9

    .line 284
    aget v14, v13, v16

    add-int/2addr v14, v6

    .line 285
    aget v6, v13, v7

    add-int/2addr v6, v10

    aget v7, v13, v12

    div-int/2addr v7, v12

    add-int v15, v6, v7

    .line 288
    :cond_93
    const/high16 v6, 0x42200000    # 40.0f

    invoke-direct {v1, v6}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v6

    sub-int v6, v4, v6

    invoke-direct/range {p0 .. p0}, Lcom/nbasdws/zjsj/PetChat;->bubbleWidth()I

    move-result v7

    const/high16 v12, 0x41f00000    # 30.0f

    invoke-direct {v1, v12}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v12

    add-int/2addr v7, v12

    const/high16 v12, 0x43480000    # 200.0f

    invoke-direct {v1, v12}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v12

    invoke-static {v7, v12}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 289
    div-int/lit8 v7, v6, 0x2

    sub-int/2addr v15, v7

    .line 290
    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v1, v7}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v12

    if-ge v15, v12, :cond_c3

    invoke-direct {v1, v7}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v15

    .line 291
    :cond_c3
    add-int v12, v15, v6

    invoke-direct {v1, v7}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v13

    sub-int v13, v4, v13

    if-le v12, v13, :cond_d5

    invoke-direct {v1, v7}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v12

    sub-int v12, v4, v12

    sub-int v15, v12, v6

    .line 293
    :cond_d5
    const/high16 v12, 0x41c00000    # 24.0f

    invoke-direct {v1, v12}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v12

    sub-int v12, v3, v12

    const/high16 v13, 0x42f00000    # 120.0f

    invoke-direct {v1, v13}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v13

    sub-int/2addr v12, v13

    .line 294
    const/high16 v13, 0x40800000    # 4.0f

    invoke-direct {v1, v13}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v13

    add-int/2addr v13, v14

    .line 295
    if-le v13, v12, :cond_ee

    .line 296
    move v13, v12

    :cond_ee
    invoke-direct {v1, v7}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v12

    if-ge v13, v12, :cond_f8

    invoke-direct {v1, v7}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v13

    .line 298
    :cond_f8
    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 299
    const v7, 0x800033

    iput v7, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 300
    iput v15, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 301
    iput v13, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 302
    invoke-virtual {v2, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 303
    const/4 v1, -0x2

    invoke-virtual {v2, v6, v1}, Landroid/view/Window;->setLayout(II)V

    .line 304
    const-string v1, "FOXOChat"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "dialog place exact="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, " win="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ","

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " hostH="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " pet="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " visBottom="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " x="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " y="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " w="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " screen="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "x"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    return-void

    .line 243
    :cond_173
    :goto_173
    return-void
.end method

.method static post(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 465
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 466
    const-string v1, "model"

    invoke-static {p2, p0}, Lcom/nbasdws/zjsj/PetUpstream;->realModel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 467
    const-string p2, "stream"

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 468
    const-string p2, "max_tokens"

    const/16 v2, 0x320

    invoke-virtual {v0, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 469
    const-string p2, "temperature"

    const-wide v2, 0x3feb333333333333L    # 0.85

    invoke-virtual {v0, p2, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 471
    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    .line 472
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 473
    const-string v3, "role"

    const-string v4, "system"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 474
    sget-object v3, Lcom/nbasdws/zjsj/GatewayService;->petPrompt:Ljava/lang/String;

    .line 475
    if-eqz v3, :cond_3e

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 476
    :cond_3e
    if-eqz v3, :cond_46

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_48

    :cond_46
    const-string v3, "\u4f60\u662f FOXO \u684c\u5ba0\uff0c\u4e00\u53ea\u4f4f\u5728\u624b\u673a\u5c4f\u5e55\u4e0a\u7684\u5c0f\u7cbe\u7075\u3002\u8bf4\u8bdd\u7b80\u77ed\u3001\u53e3\u8bed\u5316\u3001\u5e26\u70b9\u4fcf\u76ae\uff0c\u4e00\u822c\u4e0d\u8d85\u8fc7\u4e24\u53e5\u8bdd\u3002\u4e0d\u8981\u7528\u5217\u8868\u3001\u4e0d\u8981\u7528 markdown\u3001\u4e0d\u8981\u81ea\u79f0 AI\u3002"

    .line 477
    :cond_48
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x640

    if-le v4, v5, :cond_54

    invoke-virtual {v3, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 478
    :cond_54
    const-string v4, "FOXOChat"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "sysPrompt len="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " h="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 479
    const-string v4, "content"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 480
    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 481
    move v2, v1

    :goto_83
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_a9

    .line 482
    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 483
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 484
    const-string v6, "role"

    aget-object v7, v3, v1

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 485
    const-string v6, "content"

    aget-object v3, v3, v4

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 486
    invoke-virtual {p2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 481
    add-int/lit8 v2, v2, 0x1

    goto :goto_83

    .line 488
    :cond_a9
    const-string p3, "messages"

    invoke-virtual {v0, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 490
    nop

    .line 491
    const-string p2, "/"

    invoke-virtual {p0, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_c0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr p2, v4

    invoke-virtual {p0, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 492
    :cond_c0
    const-string p2, "/chat/completions"

    invoke-virtual {p0, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_d9

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/chat/completions"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 494
    :cond_d9
    new-instance p2, Ljava/net/URL;

    invoke-direct {p2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 495
    const-string p2, "POST"

    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 496
    const/16 p2, 0x2ee0

    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 497
    const p2, 0xea60

    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 498
    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 499
    const-string p2, "content-type"

    const-string p3, "application/json"

    invoke-virtual {p0, p2, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 500
    const-string p2, "accept"

    const-string p3, "application/json"

    invoke-virtual {p0, p2, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 501
    if-eqz p1, :cond_123

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_123

    .line 502
    const-string p2, "authorization"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bearer "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 504
    :cond_123
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 505
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    .line 506
    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 507
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 508
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 510
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 511
    const/16 p2, 0x190

    if-lt p1, p2, :cond_147

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p3

    goto :goto_14b

    :cond_147
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p3

    .line 512
    :goto_14b
    invoke-static {p3}, Lcom/nbasdws/zjsj/PetChat;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p3

    .line 513
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 514
    if-lt p1, p2, :cond_177

    .line 515
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "HTTP "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Lcom/nbasdws/zjsj/PetChat;->shorten(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 518
    :cond_177
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 519
    const-string p1, "error"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_19f

    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u4e0a\u6e38\u62a5\u9519 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Lcom/nbasdws/zjsj/PetChat;->shorten(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 520
    :cond_19f
    const-string p1, "choices"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 521
    if-eqz p0, :cond_20d

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-nez p1, :cond_1ae

    goto :goto_20d

    .line 522
    :cond_1ae
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    .line 523
    const-string p1, "message"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 524
    if-eqz p1, :cond_1f6

    .line 525
    const-string p2, "content"

    const-string p3, ""

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 526
    if-eqz p2, :cond_1cf

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-lez p3, :cond_1cf

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 529
    :cond_1cf
    const-string p2, "reasoning_content"

    const-string p3, ""

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 530
    if-eqz p2, :cond_1df

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-nez p3, :cond_1e7

    :cond_1df
    const-string p2, "reasoning"

    const-string p3, ""

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 531
    :cond_1e7
    if-eqz p2, :cond_1f6

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_1f6

    const/16 p0, 0xb4

    invoke-static {p2, p0}, Lcom/nbasdws/zjsj/PetChat;->tail(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 533
    :cond_1f6
    const-string p1, "text"

    const-string p2, ""

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 534
    if-eqz p0, :cond_20b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_20b

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 535
    :cond_20b
    const/4 p0, 0x0

    return-object p0

    .line 521
    :cond_20d
    :goto_20d
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "\u65e0 choices"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 539
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 540
    :cond_5
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 541
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 543
    :goto_16
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_25

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_16

    .line 544
    :cond_25
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 545
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private refitBubble()V
    .registers 9

    .line 179
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 180
    :cond_5
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetChat;->deadAbovePet()I

    move-result v0

    .line 181
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v1

    sub-int v1, v0, v1

    .line 182
    const/4 v2, 0x0

    if-gez v1, :cond_15

    .line 183
    move v1, v2

    :cond_15
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetChat;->bubbleWidth()I

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v4, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 184
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 183
    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->measure(II)V

    .line 185
    iget-object v3, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v3

    .line 186
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 187
    invoke-direct {p0, v1}, Lcom/nbasdws/zjsj/PetChat;->setBubbleOverlap(I)V

    .line 188
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v5

    sub-int v5, v0, v5

    sub-int/2addr v5, v3

    .line 189
    if-gez v5, :cond_41

    .line 190
    move v5, v2

    .line 192
    :cond_41
    :try_start_41
    iget-object v6, p0, Lcom/nbasdws/zjsj/PetChat;->host:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v6
    :try_end_47
    .catch Ljava/lang/Throwable; {:try_start_41 .. :try_end_47} :catch_48

    .line 194
    goto :goto_4a

    .line 193
    :catch_48
    move-exception v6

    .line 195
    move v6, v2

    :goto_4a
    if-lez v6, :cond_5b

    .line 196
    sub-int v7, v6, v3

    invoke-direct {p0, v4}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v4

    sub-int v4, v7, v4

    .line 197
    if-gez v4, :cond_57

    goto :goto_58

    .line 198
    :cond_57
    move v2, v4

    :goto_58
    if-le v5, v2, :cond_5b

    goto :goto_5c

    .line 200
    :cond_5b
    move v2, v5

    :goto_5c
    iget-object v4, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    int-to-float v5, v2

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 201
    const-string v4, "FOXOChat"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "bubble refit headY="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " h="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " overlap="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " shift="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " hostH="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    return-void
.end method

.method private setBubbleOverlap(I)V
    .registers 4

    .line 206
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 207
    :cond_5
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 208
    instance-of v1, v0, Landroid/widget/LinearLayout$LayoutParams;

    if-nez v1, :cond_10

    return-void

    .line 209
    :cond_10
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 210
    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lcom/nbasdws/zjsj/PetChat;->dp(F)I

    move-result v1

    sub-int/2addr v1, p1

    .line 211
    iget p1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    if-eq p1, v1, :cond_24

    .line 212
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 213
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    :cond_24
    return-void
.end method

.method private static shorten(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 556
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 557
    :cond_5
    const/16 v0, 0xa

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 558
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x78

    if-le v0, v1, :cond_1e

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1e
    return-object p0
.end method

.method private submit()V
    .registers 4

    .line 399
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    if-nez v0, :cond_5

    return-void

    .line 400
    :cond_5
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 401
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 402
    :cond_15
    if-eqz v0, :cond_34

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1e

    goto :goto_34

    .line 403
    :cond_1e
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 404
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetChat;->dialog:Landroid/app/Dialog;

    if-eqz v1, :cond_30

    .line 406
    :try_start_29
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetChat;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V
    :try_end_2e
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_2e} :catch_2f

    .line 408
    goto :goto_30

    .line 407
    :catch_2f
    move-exception v1

    .line 410
    :cond_30
    :goto_30
    invoke-direct {p0, v0}, Lcom/nbasdws/zjsj/PetChat;->ask(Ljava/lang/String;)V

    .line 411
    return-void

    .line 402
    :cond_34
    :goto_34
    return-void
.end method

.method private static tail(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 549
    const/16 v0, 0xa

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 550
    :goto_c
    const-string v0, "  "

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1d

    const-string v0, "  "

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_c

    .line 551
    :cond_1d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_24

    return-object p0

    .line 552
    :cond_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, p1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 414
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_b

    .line 416
    :try_start_4
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_9} :catch_a

    .line 418
    goto :goto_b

    .line 417
    :catch_a
    move-exception v0

    .line 420
    :cond_b
    :goto_b
    invoke-virtual {p0}, Lcom/nbasdws/zjsj/PetChat;->doHideBubble()V

    .line 421
    return-void
.end method

.method public doHideBubble()V
    .registers 3

    .line 145
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 146
    :cond_5
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 147
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 148
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/nbasdws/zjsj/PetChat;->setBubbleOverlap(I)V

    .line 149
    return-void
.end method

.method public doSay(Ljava/lang/String;)V
    .registers 3

    .line 132
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 133
    :cond_5
    if-eqz p1, :cond_1d

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e

    goto :goto_1d

    .line 134
    :cond_e
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->bubbleBody:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetChat;->bubble:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 136
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetChat;->refitBubble()V

    .line 137
    return-void

    .line 133
    :cond_1d
    :goto_1d
    return-void
.end method

.method public doSayRefit()V
    .registers 1

    .line 141
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetChat;->refitBubble()V

    .line 142
    return-void
.end method

.method doShowDialog()V
    .registers 3

    .line 229
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->dialog:Landroid/app/Dialog;

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetChat;->createDialog()Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->dialog:Landroid/app/Dialog;

    .line 231
    :cond_a
    :try_start_a
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 232
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetChat;->placeDialog()V

    .line 233
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    if-eqz v0, :cond_22

    .line 234
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 235
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_22} :catch_23

    .line 238
    :cond_22
    goto :goto_24

    .line 237
    :catch_23
    move-exception v0

    .line 239
    :goto_24
    return-void
.end method

.method public doneFromThread(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 562
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/nbasdws/zjsj/DoneTask;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/nbasdws/zjsj/DoneTask;-><init>(Lcom/nbasdws/zjsj/PetChat;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 563
    return-void
.end method

.method public finishChat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 566
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nbasdws/zjsj/PetChat;->busy:Z

    .line 567
    const-string v1, "FOXOChat"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "done model="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/nbasdws/zjsj/GatewayService;->petChatModel:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " replyLen="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 568
    if-nez p2, :cond_1d

    move v3, v0

    goto :goto_21

    :cond_1d
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    :goto_21
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " err="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 567
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    :try_start_33
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    const-string v2, "u"

    invoke-static {v1, v2, p1}, Lcom/nbasdws/zjsj/ChatLog;->add(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_33 .. :try_end_3a} :catch_3b

    .line 572
    goto :goto_3c

    .line 571
    :catch_3b
    move-exception p1

    .line 574
    :goto_3c
    const/4 p1, 0x1

    if-eqz p3, :cond_5c

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5c

    .line 575
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5514\u2026\u8fde\u4e0d\u4e0a\u4e86\uff08"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff09"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_86

    .line 576
    :cond_5c
    if-eqz p2, :cond_84

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_65

    goto :goto_84

    .line 579
    :cond_65
    nop

    .line 580
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetChat;->history:Ljava/util/List;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "assistant"

    aput-object v3, v2, v0

    aput-object p2, v2, p1

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 581
    iget-object v1, p0, Lcom/nbasdws/zjsj/PetChat;->history:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x10

    if-le v1, v2, :cond_86

    iget-object v1, p0, Lcom/nbasdws/zjsj/PetChat;->history:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_86

    .line 577
    :cond_84
    :goto_84
    const-string p2, "\u5514\u2026\u6ca1\u542c\u5230\u56de\u8bdd"

    .line 584
    :cond_86
    :goto_86
    :try_start_86
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    const-string v1, "a"

    invoke-static {v0, v1, p2}, Lcom/nbasdws/zjsj/ChatLog;->add(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8d
    .catch Ljava/lang/Throwable; {:try_start_86 .. :try_end_8d} :catch_8e

    .line 586
    goto :goto_8f

    .line 585
    :catch_8e
    move-exception v0

    .line 587
    :goto_8f
    invoke-virtual {p0, p2}, Lcom/nbasdws/zjsj/PetChat;->showBubbleText(Ljava/lang/String;)V

    .line 589
    :try_start_92
    invoke-static {}, Lcom/nbasdws/zjsj/PetInstaller;->pokePet()V
    :try_end_95
    .catch Ljava/lang/Throwable; {:try_start_92 .. :try_end_95} :catch_96

    .line 591
    goto :goto_97

    .line 590
    :catch_96
    move-exception v0

    .line 592
    :goto_97
    if-eqz p3, :cond_9f

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    if-nez p3, :cond_c8

    .line 593
    :cond_9f
    sget-object p3, Lcom/nbasdws/zjsj/GatewayService;->ttsKey:Ljava/lang/String;

    .line 594
    sget-object v0, Lcom/nbasdws/zjsj/GatewayService;->ttsRef:Ljava/lang/String;

    .line 596
    sget-boolean v1, Lcom/nbasdws/zjsj/GatewayService;->voiceOn:Z

    if-eqz v1, :cond_c8

    if-eqz p3, :cond_c8

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    if-lt p3, p1, :cond_c8

    if-eqz v0, :cond_c8

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p3

    if-lt p3, p1, :cond_c8

    .line 598
    :try_start_b7
    new-instance p1, Ljava/lang/Thread;

    new-instance p3, Lcom/nbasdws/zjsj/VoiceTask;

    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->ctx:Landroid/content/Context;

    invoke-direct {p3, v0, p2, p0}, Lcom/nbasdws/zjsj/VoiceTask;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/nbasdws/zjsj/PetChat;)V

    invoke-direct {p1, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_c6
    .catch Ljava/lang/Throwable; {:try_start_b7 .. :try_end_c6} :catch_c7

    .line 600
    goto :goto_c8

    .line 599
    :catch_c7
    move-exception p1

    .line 603
    :cond_c8
    :goto_c8
    return-void
.end method

.method public isBusy()Z
    .registers 2

    .line 611
    iget-boolean v0, p0, Lcom/nbasdws/zjsj/PetChat;->busy:Z

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 381
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->sendBtn:Landroid/widget/Button;

    if-ne p1, v0, :cond_7

    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetChat;->submit()V

    .line 382
    :cond_7
    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 2

    .line 395
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/nbasdws/zjsj/PetChat;->input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    .line 396
    :cond_9
    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 385
    const/4 p1, 0x4

    if-eq p2, p1, :cond_16

    if-eqz p3, :cond_14

    .line 386
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_14

    .line 387
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 p2, 0x42

    if-ne p1, p2, :cond_14

    goto :goto_16

    .line 391
    :cond_14
    const/4 p1, 0x0

    return p1

    .line 388
    :cond_16
    :goto_16
    invoke-direct {p0}, Lcom/nbasdws/zjsj/PetChat;->submit()V

    .line 389
    const/4 p1, 0x1

    return p1
.end method

.method public open()V
    .registers 3

    .line 225
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/nbasdws/zjsj/ShowInputTask;

    invoke-direct {v1, p0}, Lcom/nbasdws/zjsj/ShowInputTask;-><init>(Lcom/nbasdws/zjsj/PetChat;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 226
    return-void
.end method

.method postMouth(I)V
    .registers 4

    .line 607
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/nbasdws/zjsj/MouthTask;

    invoke-direct {v1, p1}, Lcom/nbasdws/zjsj/MouthTask;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 608
    return-void
.end method

.method public showBubbleText(Ljava/lang/String;)V
    .registers 5

    .line 218
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 219
    iget-object v0, p0, Lcom/nbasdws/zjsj/PetChat;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/nbasdws/zjsj/SayTask;

    invoke-direct {v1, p0, p1}, Lcom/nbasdws/zjsj/SayTask;-><init>(Lcom/nbasdws/zjsj/PetChat;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 220
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetChat;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/nbasdws/zjsj/RefitTask;

    invoke-direct {v0, p0}, Lcom/nbasdws/zjsj/RefitTask;-><init>(Lcom/nbasdws/zjsj/PetChat;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 221
    iget-object p1, p0, Lcom/nbasdws/zjsj/PetChat;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/nbasdws/zjsj/HideBubbleTask;

    invoke-direct {v0, p0}, Lcom/nbasdws/zjsj/HideBubbleTask;-><init>(Lcom/nbasdws/zjsj/PetChat;)V

    const-wide/16 v1, 0x2710

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 222
    return-void
.end method

.method public streamChat(Ljava/lang/String;Ljava/lang/StringBuilder;)V
    .registers 11

    .line 436
    sget-object p1, Lcom/nbasdws/zjsj/GatewayService;->petChatModel:Ljava/lang/String;

    .line 437
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_c

    :cond_a
    const-string p1, "kilo-auto/free"

    .line 439
    :cond_c
    invoke-static {p1}, Lcom/nbasdws/zjsj/PetUpstream;->pool(Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object p1

    .line 440
    const/4 v0, 0x0

    .line 441
    const/4 v1, 0x0

    move-object v2, v0

    move v0, v1

    :goto_14
    array-length v3, p1

    if-ge v0, v3, :cond_bb

    .line 442
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_1e

    return-void

    .line 443
    :cond_1e
    aget-object v2, p1, v0

    aget-object v2, v2, v1

    .line 444
    aget-object v3, p1, v0

    const/4 v4, 0x1

    aget-object v3, v3, v4

    .line 445
    aget-object v4, p1, v0

    const/4 v5, 0x2

    aget-object v4, v4, v5

    .line 447
    :try_start_2c
    const-string v5, "FOXOChat"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "try "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " model="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    iget-object v5, p0, Lcom/nbasdws/zjsj/PetChat;->history:Ljava/util/List;

    invoke-static {v2, v3, v4, v5}, Lcom/nbasdws/zjsj/PetChat;->post(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    .line 449
    if-eqz v3, :cond_7e

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_7e

    .line 450
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 451
    const-string v4, "FOXOChat"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ok "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " len="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    return-void

    .line 454
    :cond_7e
    const-string v3, "\u7a7a\u56de\u590d"
    :try_end_80
    .catch Ljava/lang/Throwable; {:try_start_2c .. :try_end_80} :catch_83

    .line 459
    nop

    .line 441
    move-object v2, v3

    goto :goto_b7

    .line 455
    :catch_83
    move-exception v3

    .line 456
    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    .line 457
    if-eqz v4, :cond_90

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_98

    :cond_90
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    .line 458
    :cond_98
    const-string v3, "FOXOChat"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "fail "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 441
    move-object v2, v4

    :goto_b7
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_14

    .line 461
    :cond_bb
    if-eqz v2, :cond_c3

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 462
    :cond_c3
    return-void
.end method
