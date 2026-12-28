.class Lcom/ajmal/ajuone/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/ajmal/ajuone/Weather$Cb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ajmal/ajuone/MainActivity;->handleWeather(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ajmal/ajuone/MainActivity;

.field final synthetic val$conv:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/ajmal/ajuone/MainActivity;Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1642
    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$3;->this$0:Lcom/ajmal/ajuone/MainActivity;

    iput-object p2, p0, Lcom/ajmal/ajuone/MainActivity$3;->val$conv:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 11

    .line 1653
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$3;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mremoveTyping(Lcom/ajmal/ajuone/MainActivity;)V

    .line 1654
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$3;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstore(Lcom/ajmal/ajuone/MainActivity;)Lcom/ajmal/ajuone/Store;

    move-result-object v0

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$3;->val$conv:Lorg/json/JSONObject;

    const-string v2, "a"

    const-string v3, "weather"

    invoke-virtual {v0, v1, v2, p1, v3}, Lcom/ajmal/ajuone/Store;->addMessage(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1655
    iget-object v4, p0, Lcom/ajmal/ajuone/MainActivity$3;->this$0:Lcom/ajmal/ajuone/MainActivity;

    const-string v5, "a"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/4 v9, 0x1

    const/4 v10, 0x1

    move-object v6, p1

    invoke-static/range {v4 .. v10}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$maddBubble(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 1656
    return-void
.end method

.method public onText(Ljava/lang/String;)V
    .locals 11

    .line 1645
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$3;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$mremoveTyping(Lcom/ajmal/ajuone/MainActivity;)V

    .line 1646
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$3;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstore(Lcom/ajmal/ajuone/MainActivity;)Lcom/ajmal/ajuone/Store;

    move-result-object v0

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$3;->val$conv:Lorg/json/JSONObject;

    const-string v2, "a"

    const-string v3, "weather"

    invoke-virtual {v0, v1, v2, p1, v3}, Lcom/ajmal/ajuone/Store;->addMessage(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1647
    iget-object v4, p0, Lcom/ajmal/ajuone/MainActivity$3;->this$0:Lcom/ajmal/ajuone/MainActivity;

    const-string v5, "a"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object v6, p1

    invoke-static/range {v4 .. v10}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$maddBubble(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 1648
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$3;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetstore(Lcom/ajmal/ajuone/MainActivity;)Lcom/ajmal/ajuone/Store;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->voiceOn()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$3;->this$0:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/MainActivity;->-$$Nest$fgetspeech(Lcom/ajmal/ajuone/MainActivity;)Lcom/ajmal/ajuone/SpeechHelper;

    move-result-object v0

    const-string v1, "ml"

    invoke-virtual {v0, p1, v1}, Lcom/ajmal/ajuone/SpeechHelper;->speak(Ljava/lang/String;Ljava/lang/String;)V

    .line 1649
    :cond_0
    return-void
.end method
