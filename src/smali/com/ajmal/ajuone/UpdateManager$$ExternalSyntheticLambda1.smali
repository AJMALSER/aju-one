.class public final synthetic Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/UpdateManager$CheckCb;

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/UpdateManager$CheckCb;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda1;->f$0:Lcom/ajmal/ajuone/UpdateManager$CheckCb;

    iput-object p2, p0, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda1;->f$0:Lcom/ajmal/ajuone/UpdateManager$CheckCb;

    iget-object v1, p0, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/UpdateManager;->lambda$check$0(Lcom/ajmal/ajuone/UpdateManager$CheckCb;Landroid/content/Context;)V

    return-void
.end method
