.class public final synthetic Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/ajmal/ajuone/UpdateManager$CheckCb;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/MainActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/MainActivity;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda6;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iput-boolean p2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda6;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onResult(Lcom/ajmal/ajuone/UpdateManager$Info;)V
    .locals 2

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda6;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iget-boolean v1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda6;->f$1:Z

    invoke-virtual {v0, v1, p1}, Lcom/ajmal/ajuone/MainActivity;->lambda$checkUpdates$33$com-ajmal-ajuone-MainActivity(ZLcom/ajmal/ajuone/UpdateManager$Info;)V

    return-void
.end method
