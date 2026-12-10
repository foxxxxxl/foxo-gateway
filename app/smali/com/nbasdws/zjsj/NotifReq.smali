.class final Lcom/nbasdws/zjsj/NotifReq;
.super Ljava/lang/Object;
.source "NotifReq.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/nbasdws/zjsj/NotifReq;->act:Landroid/app/Activity;

    .line 12
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 16
    :try_start_0
    iget-object v0, p0, Lcom/nbasdws/zjsj/NotifReq;->act:Landroid/app/Activity;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/16 v2, 0x773

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 18
    goto :goto_11

    .line 17
    :catchall_10
    move-exception v0

    .line 19
    :goto_11
    return-void
.end method
