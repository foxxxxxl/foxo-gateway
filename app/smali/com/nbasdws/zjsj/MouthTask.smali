.class public final Lcom/nbasdws/zjsj/MouthTask;
.super Ljava/lang/Object;
.source "MouthTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final ms:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput p1, p0, Lcom/nbasdws/zjsj/MouthTask;->ms:I

    .line 13
    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 17
    :try_start_0
    iget v0, p0, Lcom/nbasdws/zjsj/MouthTask;->ms:I

    invoke-static {v0}, Lcom/nbasdws/zjsj/PetInstaller;->speak(I)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_6

    .line 19
    goto :goto_7

    .line 18
    :catch_6
    move-exception v0

    .line 20
    :goto_7
    return-void
.end method
