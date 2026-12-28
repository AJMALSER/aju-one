.class public final synthetic Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/ajmal/ajuone/UpdateManager$DoneCb;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/MainActivity;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/MainActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Dialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iput-object p2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;->f$4:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onDone(Ljava/io/File;Ljava/lang/String;)V
    .locals 7

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;->f$4:Landroid/app/Dialog;

    move-object v5, p1

    move-object v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/ajmal/ajuone/MainActivity;->lambda$showUpdateDialog$38$com-ajmal-ajuone-MainActivity(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Dialog;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method
