.class public final synthetic Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/MainActivity;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iput-object p2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;->f$4:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;->f$4:Lorg/json/JSONObject;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/ajmal/ajuone/MainActivity;->lambda$confirmCall$45$com-ajmal-ajuone-MainActivity(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V

    return-void
.end method
