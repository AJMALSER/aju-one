.class public final synthetic Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda34;->f$0:Lcom/ajmal/ajuone/MainActivity;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda34;->f$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ajmal/ajuone/MainActivity;->lambda$buildChat$5$com-ajmal-ajuone-MainActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
