.class public final synthetic Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lcom/ajmal/ajuone/UpdateManager$Info;

.field public final synthetic f$2:Lcom/ajmal/ajuone/UpdateManager$DoneCb;

.field public final synthetic f$3:Lcom/ajmal/ajuone/UpdateManager$ProgressCb;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lcom/ajmal/ajuone/UpdateManager$Info;Lcom/ajmal/ajuone/UpdateManager$DoneCb;Lcom/ajmal/ajuone/UpdateManager$ProgressCb;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda0;->f$1:Lcom/ajmal/ajuone/UpdateManager$Info;

    iput-object p3, p0, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda0;->f$2:Lcom/ajmal/ajuone/UpdateManager$DoneCb;

    iput-object p4, p0, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda0;->f$3:Lcom/ajmal/ajuone/UpdateManager$ProgressCb;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda0;->f$1:Lcom/ajmal/ajuone/UpdateManager$Info;

    iget-object v2, p0, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda0;->f$2:Lcom/ajmal/ajuone/UpdateManager$DoneCb;

    iget-object v3, p0, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda0;->f$3:Lcom/ajmal/ajuone/UpdateManager$ProgressCb;

    invoke-static {v0, v1, v2, v3}, Lcom/ajmal/ajuone/UpdateManager;->lambda$download$1(Landroid/content/Context;Lcom/ajmal/ajuone/UpdateManager$Info;Lcom/ajmal/ajuone/UpdateManager$DoneCb;Lcom/ajmal/ajuone/UpdateManager$ProgressCb;)V

    return-void
.end method
