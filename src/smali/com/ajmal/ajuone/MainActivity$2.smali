.class Lcom/ajmal/ajuone/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/ajmal/ajuone/ApiClient$ChatListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ajmal/ajuone/MainActivity;->runRequest(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ajmal/ajuone/MainActivity;

.field final synthetic val$payload:Ljava/util/List;

.field final synthetic val$retried:[Z

.field final synthetic val$route:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;[ZLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 547
    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    iput-object p2, p0, Lcom/ajmal/ajuone/MainActivity$2;->val$route:Ljava/lang/String;

    iput-object p3, p0, Lcom/ajmal/ajuone/MainActivity$2;->val$retried:[Z

    iput-object p4, p0, Lcom/ajmal/ajuone/MainActivity$2;->val$payload:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onDelta$0$com-ajmal-ajuone-MainActivity$2(Ljava/lang/String;)V
    .locals 9

    .line 551
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetcancelled(Lcom/ajmal/ajuone/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 552
    :cond_0
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstreamingView(Lcom/ajmal/ajuone/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_1

    .line 553
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mremoveTyping(Lcom/ajmal/ajuone/MainActivity;)V

    .line 554
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fputstreamingBuf(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/StringBuilder;)V

    .line 555
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    const-string v3, "a"

    const-string v4, ""

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v2, v0

    invoke-static/range {v2 .. v8}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$maddBubble(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fputstreamingView(Lcom/ajmal/ajuone/MainActivity;Landroid/widget/TextView;)V

    .line 557
    :cond_1
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstreamingBuf(Lcom/ajmal/ajuone/MainActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 558
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {p1}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstreamingView(Lcom/ajmal/ajuone/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstreamingBuf(Lcom/ajmal/ajuone/MainActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 559
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {p1}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mscrollToBottom(Lcom/ajmal/ajuone/MainActivity;)V

    .line 560
    return-void
.end method

.method synthetic lambda$onDone$1$com-ajmal-ajuone-MainActivity$2(Ljava/lang/String;[ZLjava/lang/String;Ljava/util/List;Lorg/json/JSONArray;)V
    .locals 2

    .line 566
    const-string v0, "lookup"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    aget-boolean v1, p2, v0

    if-nez v1, :cond_1

    invoke-static {p3}, Lcom/ajmal/ajuone/MainActivity;->looksLikeRefusal(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 567
    const/4 p1, 0x1

    aput-boolean p1, p2, v0

    .line 568
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {p1}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstreamingView(Lcom/ajmal/ajuone/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 569
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1, p2}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fputstreamingBuf(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/StringBuilder;)V

    .line 570
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {p1}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstreamingView(Lcom/ajmal/ajuone/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string p2, "\u0d12\u0d28\u0d4d\u0d28\u0d4d \u0d28\u0d4b\u0d15\u0d4d\u0d15\u0d1f\u0d4d\u0d1f\u0d46\u2026"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 572
    :cond_0
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {p1, p4}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mretryWithLookup(Lcom/ajmal/ajuone/MainActivity;Ljava/util/List;)V

    .line 573
    return-void

    .line 575
    :cond_1
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    const/4 p4, 0x0

    invoke-static {p2, p3, p5, p1, p4}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mfinishReply(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V

    .line 576
    return-void
.end method

.method synthetic lambda$onError$2$com-ajmal-ajuone-MainActivity$2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 582
    const-string v0, "cancelled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 583
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {p1}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstreamingBuf(Lcom/ajmal/ajuone/MainActivity;)Ljava/lang/StringBuilder;

    move-result-object p3

    if-nez p3, :cond_0

    const-string p3, ""

    goto :goto_0

    :cond_0
    iget-object p3, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {p3}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstreamingBuf(Lcom/ajmal/ajuone/MainActivity;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_0
    const-string v1, "stopped"

    invoke-static {p1, p3, v0, p2, v1}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mfinishReply(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V

    .line 584
    return-void

    .line 586
    :cond_1
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {p1, v0, v0, p2, p3}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mfinishReply(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V

    .line 587
    return-void
.end method

.method public onDelta(Ljava/lang/String;)V
    .locals 2

    .line 550
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    new-instance v1, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda0;-><init>(Lcom/ajmal/ajuone/MainActivity$2;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 561
    return-void
.end method

.method public onDone(Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 9

    .line 565
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    iget-object v3, p0, Lcom/ajmal/ajuone/MainActivity$2;->val$route:Ljava/lang/String;

    iget-object v4, p0, Lcom/ajmal/ajuone/MainActivity$2;->val$retried:[Z

    iget-object v6, p0, Lcom/ajmal/ajuone/MainActivity$2;->val$payload:Ljava/util/List;

    new-instance v8, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;

    move-object v1, v8

    move-object v2, p0

    move-object v5, p1

    move-object v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;-><init>(Lcom/ajmal/ajuone/MainActivity$2;Ljava/lang/String;[ZLjava/lang/String;Ljava/util/List;Lorg/json/JSONArray;)V

    invoke-virtual {v0, v8}, Lcom/ajmal/ajuone/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 577
    return-void
.end method

.method public onError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 581
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$2;->this$0:Lcom/ajmal/ajuone/MainActivity;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$2;->val$route:Ljava/lang/String;

    new-instance v2, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1, v1, p2}, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda2;-><init>(Lcom/ajmal/ajuone/MainActivity$2;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/ajmal/ajuone/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 588
    return-void
.end method
