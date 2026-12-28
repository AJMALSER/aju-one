.class public final synthetic Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/MainActivity;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/widget/ProgressBar;

.field public final synthetic f$4:Landroid/widget/TextView;

.field public final synthetic f$5:Lcom/ajmal/ajuone/UpdateManager$Info;

.field public final synthetic f$6:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/MainActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Lcom/ajmal/ajuone/UpdateManager$Info;Landroid/app/Dialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iput-object p2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$3:Landroid/widget/ProgressBar;

    iput-object p5, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$4:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$5:Lcom/ajmal/ajuone/UpdateManager$Info;

    iput-object p7, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$6:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 8

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$3:Landroid/widget/ProgressBar;

    iget-object v4, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$4:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$5:Lcom/ajmal/ajuone/UpdateManager$Info;

    iget-object v6, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;->f$6:Landroid/app/Dialog;

    move-object v7, p1

    invoke-virtual/range {v0 .. v7}, Lcom/ajmal/ajuone/MainActivity;->lambda$showUpdateDialog$39$com-ajmal-ajuone-MainActivity(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Lcom/ajmal/ajuone/UpdateManager$Info;Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
