.class public final synthetic Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/StudioScreen;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/app/Dialog;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/StudioScreen;Landroid/widget/EditText;Landroid/app/Dialog;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda1;->f$0:Lcom/ajmal/ajuone/StudioScreen;

    iput-object p2, p0, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda1;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda1;->f$2:Landroid/app/Dialog;

    iput-boolean p4, p0, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda1;->f$3:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda1;->f$0:Lcom/ajmal/ajuone/StudioScreen;

    iget-object v1, p0, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda1;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda1;->f$2:Landroid/app/Dialog;

    iget-boolean v3, p0, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda1;->f$3:Z

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/ajmal/ajuone/StudioScreen;->lambda$askIdea$4$com-ajmal-ajuone-StudioScreen(Landroid/widget/EditText;Landroid/app/Dialog;ZLandroid/view/View;)V

    return-void
.end method
