.class Lcom/ajmal/ajuone/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ajmal/ajuone/MainActivity;->buildChat()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ajmal/ajuone/MainActivity;


# direct methods
.method constructor <init>(Lcom/ajmal/ajuone/MainActivity;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$1;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    .line 249
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$1;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetsendButton(Lcom/ajmal/ajuone/MainActivity;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 250
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 251
    :goto_0
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$1;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetsendButton(Lcom/ajmal/ajuone/MainActivity;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$1;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v1}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetbusy(Lcom/ajmal/ajuone/MainActivity;)Z

    move-result v1

    if-nez v1, :cond_3

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const p1, 0x3ee66666    # 0.45f

    goto :goto_2

    :cond_3
    :goto_1
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_2
    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 252
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 241
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 245
    return-void
.end method
