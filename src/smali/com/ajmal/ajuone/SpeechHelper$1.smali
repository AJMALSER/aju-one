.class Lcom/ajmal/ajuone/SpeechHelper$1;
.super Ljava/lang/Object;
.source "SpeechHelper.java"

# interfaces
.implements Landroid/speech/RecognitionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ajmal/ajuone/SpeechHelper;->start(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ajmal/ajuone/SpeechHelper;


# direct methods
.method constructor <init>(Lcom/ajmal/ajuone/SpeechHelper;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBeginningOfSpeech()V
    .locals 0

    .line 88
    return-void
.end method

.method public onBufferReceived([B)V
    .locals 0

    .line 97
    return-void
.end method

.method public onEndOfSpeech()V
    .locals 2

    .line 101
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fputlistening(Lcom/ajmal/ajuone/SpeechHelper;Z)V

    .line 102
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onListening(Z)V

    .line 103
    :cond_0
    return-void
.end method

.method public onError(I)V
    .locals 2

    .line 107
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fputlistening(Lcom/ajmal/ajuone/SpeechHelper;Z)V

    .line 108
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 109
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onListening(Z)V

    .line 110
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    iget-object v1, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v1, p1}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$mdescribe(Lcom/ajmal/ajuone/SpeechHelper;I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onError(Ljava/lang/String;)V

    .line 112
    :cond_0
    return-void
.end method

.method public onEvent(ILandroid/os/Bundle;)V
    .locals 0

    .line 136
    return-void
.end method

.method public onPartialResults(Landroid/os/Bundle;)V
    .locals 2

    .line 128
    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 129
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-interface {v0, p1}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onPartial(Ljava/lang/String;)V

    .line 132
    :cond_0
    return-void
.end method

.method public onReadyForSpeech(Landroid/os/Bundle;)V
    .locals 1

    .line 82
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fputlistening(Lcom/ajmal/ajuone/SpeechHelper;Z)V

    .line 83
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {p1}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {p1}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onListening(Z)V

    .line 84
    :cond_0
    return-void
.end method

.method public onResults(Landroid/os/Bundle;)V
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fputlistening(Lcom/ajmal/ajuone/SpeechHelper;Z)V

    .line 117
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onListening(Z)V

    .line 118
    :cond_0
    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 119
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 120
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-interface {v0, p1}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onFinal(Ljava/lang/String;)V

    goto :goto_0

    .line 121
    :cond_1
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {p1}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 122
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {p1}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object p1

    const-string v0, "Didn\'t catch that. Try again."

    invoke-interface {p1, v0}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onError(Ljava/lang/String;)V

    .line 124
    :cond_2
    :goto_0
    return-void
.end method

.method public onRmsChanged(F)V
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper$1;->this$0:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-static {v0}, Lcom/ajmal/ajuone/SpeechHelper;->-$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    add-float/2addr p1, v1

    const/high16 v1, 0x41400000    # 12.0f

    div-float/2addr p1, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-interface {v0, p1}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onLevel(F)V

    .line 93
    :cond_0
    return-void
.end method
