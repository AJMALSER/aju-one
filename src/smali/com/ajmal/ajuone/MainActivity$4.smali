.class Lcom/ajmal/ajuone/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/ajmal/ajuone/ApiClient$ChatListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ajmal/ajuone/MainActivity;->retryWithLookup(Ljava/util/List;)V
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

    .line 1679
    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onDelta$0$com-ajmal-ajuone-MainActivity$4(Ljava/lang/String;)V
    .locals 1

    .line 1683
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstreamingView(Lcom/ajmal/ajuone/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetcancelled(Lcom/ajmal/ajuone/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1684
    :cond_0
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstreamingBuf(Lcom/ajmal/ajuone/MainActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1685
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {p1}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstreamingView(Lcom/ajmal/ajuone/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstreamingBuf(Lcom/ajmal/ajuone/MainActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1686
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {p1}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mscrollToBottom(Lcom/ajmal/ajuone/MainActivity;)V

    .line 1687
    return-void

    .line 1683
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onDone$1$com-ajmal-ajuone-MainActivity$4(Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 3

    .line 1693
    const/4 v0, 0x0

    const-string v1, "lookup"

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {p1}, Lcom/ajmal/ajuone/MainActivity;->looksLikeRefusal(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 1696
    :cond_0
    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v2, p1, p2, v1, v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mfinishReply(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1694
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {p1}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mrefusalLine(Lcom/ajmal/ajuone/MainActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, p2, v1, v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mfinishReply(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V

    .line 1698
    :goto_1
    return-void
.end method

.method synthetic lambda$onError$2$com-ajmal-ajuone-MainActivity$4()V
    .locals 4

    .line 1703
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mrefusalLine(Lcom/ajmal/ajuone/MainActivity;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "lookup"

    invoke-static {v0, v1, v2, v3, v2}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mfinishReply(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDelta(Ljava/lang/String;)V
    .locals 2

    .line 1682
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    new-instance v1, Lcom/ajmal/ajuone/MainActivity$4$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/ajmal/ajuone/MainActivity$4$$ExternalSyntheticLambda1;-><init>(Lcom/ajmal/ajuone/MainActivity$4;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1688
    return-void
.end method

.method public onDone(Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 2

    .line 1692
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    new-instance v1, Lcom/ajmal/ajuone/MainActivity$4$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/ajmal/ajuone/MainActivity$4$$ExternalSyntheticLambda2;-><init>(Lcom/ajmal/ajuone/MainActivity$4;Ljava/lang/String;Lorg/json/JSONArray;)V

    invoke-virtual {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1699
    return-void
.end method

.method public onError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1703
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity$4;->this$0:Lcom/ajmal/ajuone/MainActivity;

    new-instance p2, Lcom/ajmal/ajuone/MainActivity$4$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/ajmal/ajuone/MainActivity$4$$ExternalSyntheticLambda0;-><init>(Lcom/ajmal/ajuone/MainActivity$4;)V

    invoke-virtual {p1, p2}, Lcom/ajmal/ajuone/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1704
    return-void
.end method
