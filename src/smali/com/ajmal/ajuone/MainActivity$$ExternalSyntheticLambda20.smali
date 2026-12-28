.class public final synthetic Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/MainActivity;

.field public final synthetic f$1:Lcom/ajmal/ajuone/UpdateManager$Info;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/MainActivity;Lcom/ajmal/ajuone/UpdateManager$Info;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda20;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iput-object p2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda20;->f$1:Lcom/ajmal/ajuone/UpdateManager$Info;

    iput-boolean p3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda20;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda20;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda20;->f$1:Lcom/ajmal/ajuone/UpdateManager$Info;

    iget-boolean v2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda20;->f$2:Z

    invoke-virtual {v0, v1, v2}, Lcom/ajmal/ajuone/MainActivity;->lambda$checkUpdates$32$com-ajmal-ajuone-MainActivity(Lcom/ajmal/ajuone/UpdateManager$Info;Z)V

    return-void
.end method
