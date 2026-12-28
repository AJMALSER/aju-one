.class public final synthetic Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/widget/ProgressBar;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:J

.field public final synthetic f$4:J


# direct methods
.method public synthetic constructor <init>(ILandroid/widget/ProgressBar;Landroid/widget/TextView;JJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;->f$0:I

    iput-object p2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;->f$1:Landroid/widget/ProgressBar;

    iput-object p3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;->f$2:Landroid/widget/TextView;

    iput-wide p4, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;->f$3:J

    iput-wide p6, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;->f$4:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget v0, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;->f$0:I

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;->f$1:Landroid/widget/ProgressBar;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;->f$2:Landroid/widget/TextView;

    iget-wide v3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;->f$3:J

    iget-wide v5, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;->f$4:J

    invoke-static/range {v0 .. v6}, Lcom/ajmal/ajuone/MainActivity;->lambda$showUpdateDialog$35(ILandroid/widget/ProgressBar;Landroid/widget/TextView;JJ)V

    return-void
.end method
