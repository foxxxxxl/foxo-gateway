.class Lcom/nbasdws/zjsj/WebLogin$9;
.super Ljava/lang/Object;
.source "WebLogin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/nbasdws/zjsj/WebLogin;->close()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 571
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .prologue
    .line 574
    # invokes: Lcom/nbasdws/zjsj/WebLogin;->closeInternal()V
    invoke-static {}, Lcom/nbasdws/zjsj/WebLogin;->access$100()V

    .line 575
    return-void
.end method
