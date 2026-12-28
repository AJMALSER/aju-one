.class public Lcom/ajmal/ajuone/SpeechHelper;
.super Ljava/lang/Object;
.source "SpeechHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ajmal/ajuone/SpeechHelper$Listener;
    }
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private listener:Lcom/ajmal/ajuone/SpeechHelper$Listener;

.field private listening:Z

.field private final main:Landroid/os/Handler;

.field private recognizer:Landroid/speech/SpeechRecognizer;

.field private tts:Landroid/speech/tts/TextToSpeech;

.field private ttsReady:Z


# direct methods
.method public static synthetic $r8$lambda$k9TB_vkmW01DL1LreKXgR2sgIn0(Lcom/ajmal/ajuone/SpeechHelper;)V
    .locals 0

    invoke-direct {p0}, Lcom/ajmal/ajuone/SpeechHelper;->stopInternal()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetlistener(Lcom/ajmal/ajuone/SpeechHelper;)Lcom/ajmal/ajuone/SpeechHelper$Listener;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/SpeechHelper;->listener:Lcom/ajmal/ajuone/SpeechHelper$Listener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputlistening(Lcom/ajmal/ajuone/SpeechHelper;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->listening:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mdescribe(Lcom/ajmal/ajuone/SpeechHelper;I)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/ajmal/ajuone/SpeechHelper;->describe(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->main:Landroid/os/Handler;

    .line 37
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->ctx:Landroid/content/Context;

    .line 38
    invoke-direct {p0}, Lcom/ajmal/ajuone/SpeechHelper;->initTts()V

    .line 39
    return-void
.end method

.method private describe(I)Ljava/lang/String;
    .locals 0

    .line 160
    packed-switch p1, :pswitch_data_0

    .line 179
    const-string p1, "Speech recognition failed. Try again."

    return-object p1

    .line 166
    :pswitch_0
    const-string p1, "Microphone permission is needed for voice input."

    return-object p1

    .line 173
    :pswitch_1
    const-string p1, "The recogniser is busy. Wait a second and try again."

    return-object p1

    .line 171
    :pswitch_2
    const-string p1, "Didn\'t catch that. Try again."

    return-object p1

    .line 177
    :pswitch_3
    const-string p1, "No speech heard. Tap the mic and speak."

    return-object p1

    .line 164
    :pswitch_4
    const-string p1, "Speech was interrupted. Try again."

    return-object p1

    .line 175
    :pswitch_5
    const-string p1, "The speech service did not answer. Try again."

    return-object p1

    .line 162
    :pswitch_6
    const-string p1, "Microphone problem. Try again."

    return-object p1

    .line 169
    :pswitch_7
    const-string p1, "Speech recognition needs a network connection."

    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static forSpeech(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 261
    nop

    .line 262
    const-string v0, "```[\\s\\S]*?```"

    const-string v1, " code block. "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 263
    const-string v0, "`([^`]*)`"

    const-string v1, "$1"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 264
    const-string v0, "\\*\\*([^*]*)\\*\\*"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 265
    const-string v0, "(?m)^\\s*[-*]\\s+"

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 266
    const-string v0, "(?m)^\\s*#+\\s*"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 267
    const-string v0, "\\[([^\\]]*)\\]\\(([^)]*)\\)"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 268
    const-string v0, "https?://\\S+"

    const-string v1, "link"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 269
    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 270
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x384

    if-le v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 271
    :cond_0
    return-object p0
.end method

.method public static hasMalayalam(Ljava/lang/String;)Z
    .locals 4

    .line 251
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 252
    :cond_0
    move v1, v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 253
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 254
    const/16 v3, 0xd00

    if-lt v2, v3, :cond_1

    const/16 v3, 0xd7f

    if-gt v2, v3, :cond_1

    const/4 p0, 0x1

    return p0

    .line 252
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 256
    :cond_2
    return v0
.end method

.method private initTts()V
    .locals 3

    .line 46
    new-instance v0, Landroid/speech/tts/TextToSpeech;

    iget-object v1, p0, Lcom/ajmal/ajuone/SpeechHelper;->ctx:Landroid/content/Context;

    new-instance v2, Lcom/ajmal/ajuone/SpeechHelper$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/ajmal/ajuone/SpeechHelper$$ExternalSyntheticLambda2;-><init>(Lcom/ajmal/ajuone/SpeechHelper;)V

    invoke-direct {v0, v1, v2}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->tts:Landroid/speech/tts/TextToSpeech;

    .line 56
    return-void
.end method

.method private stopInternal()V
    .locals 1

    .line 188
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->listening:Z

    .line 189
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->recognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    .line 191
    :try_start_0
    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->stopListening()V

    .line 192
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->recognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 194
    goto :goto_0

    .line 193
    :catch_0
    move-exception v0

    .line 196
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->recognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 198
    goto :goto_1

    .line 197
    :catch_1
    move-exception v0

    .line 199
    :goto_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->recognizer:Landroid/speech/SpeechRecognizer;

    .line 201
    :cond_0
    return-void
.end method


# virtual methods
.method public isListening()Z
    .locals 1

    .line 67
    iget-boolean v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->listening:Z

    return v0
.end method

.method synthetic lambda$initTts$0$com-ajmal-ajuone-SpeechHelper(I)V
    .locals 1

    .line 47
    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->ttsReady:Z

    .line 48
    if-eqz p1, :cond_1

    .line 50
    :try_start_0
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->tts:Landroid/speech/tts/TextToSpeech;

    const v0, 0x3f7ae148    # 0.98f

    invoke-virtual {p1, v0}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I

    .line 51
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->tts:Landroid/speech/tts/TextToSpeech;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/speech/tts/TextToSpeech;->setPitch(F)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    goto :goto_1

    .line 52
    :catch_0
    move-exception p1

    .line 55
    :cond_1
    :goto_1
    return-void
.end method

.method synthetic lambda$start$1$com-ajmal-ajuone-SpeechHelper(Ljava/lang/String;)V
    .locals 3

    .line 77
    invoke-direct {p0}, Lcom/ajmal/ajuone/SpeechHelper;->stopInternal()V

    .line 78
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->ctx:Landroid/content/Context;

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->createSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    iput-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->recognizer:Landroid/speech/SpeechRecognizer;

    .line 79
    new-instance v1, Lcom/ajmal/ajuone/SpeechHelper$1;

    invoke-direct {v1, p0}, Lcom/ajmal/ajuone/SpeechHelper$1;-><init>(Lcom/ajmal/ajuone/SpeechHelper;)V

    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V

    .line 138
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 139
    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 140
    const-string v1, "android.speech.extra.LANGUAGE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 141
    const-string v1, "android.speech.extra.LANGUAGE_PREFERENCE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 142
    const-string p1, "android.speech.extra.PARTIAL_RESULTS"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 143
    const-string p1, "android.speech.extra.MAX_RESULTS"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 144
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v2, "calling_package"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 146
    :try_start_0
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->recognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {p1, v0}, Landroid/speech/SpeechRecognizer;->startListening(Landroid/content/Intent;)V

    .line 147
    iput-boolean v1, p0, Lcom/ajmal/ajuone/SpeechHelper;->listening:Z

    .line 148
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->listener:Lcom/ajmal/ajuone/SpeechHelper$Listener;

    if-eqz p1, :cond_0

    invoke-interface {p1, v1}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onListening(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 155
    :cond_0
    goto :goto_0

    .line 149
    :catch_0
    move-exception p1

    .line 150
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->listening:Z

    .line 151
    iget-object v1, p0, Lcom/ajmal/ajuone/SpeechHelper;->listener:Lcom/ajmal/ajuone/SpeechHelper$Listener;

    if-eqz v1, :cond_1

    .line 152
    invoke-interface {v1, v0}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onListening(Z)V

    .line 153
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->listener:Lcom/ajmal/ajuone/SpeechHelper$Listener;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not start the microphone: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onError(Ljava/lang/String;)V

    .line 156
    :cond_1
    :goto_0
    return-void
.end method

.method public recognitionAvailable()Z
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->ctx:Landroid/content/Context;

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->isRecognitionAvailable(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public setListener(Lcom/ajmal/ajuone/SpeechHelper$Listener;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->listener:Lcom/ajmal/ajuone/SpeechHelper$Listener;

    .line 64
    return-void
.end method

.method public shutdown()V
    .locals 1

    .line 239
    invoke-direct {p0}, Lcom/ajmal/ajuone/SpeechHelper;->stopInternal()V

    .line 240
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    .line 242
    :try_start_0
    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 243
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 245
    goto :goto_0

    .line 244
    :catch_0
    move-exception v0

    .line 246
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->tts:Landroid/speech/tts/TextToSpeech;

    .line 248
    :cond_0
    return-void
.end method

.method public speak(Ljava/lang/String;)V
    .locals 1

    .line 206
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ajmal/ajuone/SpeechHelper;->speak(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    return-void
.end method

.method public speak(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 211
    iget-boolean v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->ttsReady:Z

    if-eqz v0, :cond_8

    if-nez p1, :cond_0

    goto :goto_4

    .line 212
    :cond_0
    invoke-static {p1}, Lcom/ajmal/ajuone/SpeechHelper;->forSpeech(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 213
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 214
    :cond_1
    const-string v1, "ml"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_3

    if-nez p2, :cond_2

    invoke-static {p1}, Lcom/ajmal/ajuone/SpeechHelper;->hasMalayalam(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    move p1, v3

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, 0x1

    .line 215
    :goto_1
    const-string p2, "en"

    const-string v2, "IN"

    if-eqz p1, :cond_4

    new-instance p1, Ljava/util/Locale;

    invoke-direct {p1, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    new-instance p1, Ljava/util/Locale;

    invoke-direct {p1, p2, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    :goto_2
    iget-object v1, p0, Lcom/ajmal/ajuone/SpeechHelper;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1, p1}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    move-result p1

    .line 217
    const/4 v1, -0x2

    const/4 v4, -0x1

    if-eq p1, v4, :cond_5

    if-ne p1, v1, :cond_7

    .line 218
    :cond_5
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->tts:Landroid/speech/tts/TextToSpeech;

    new-instance v5, Ljava/util/Locale;

    invoke-direct {v5, p2, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    move-result p1

    .line 219
    if-eq p1, v4, :cond_6

    if-ne p1, v1, :cond_7

    .line 220
    :cond_6
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->tts:Landroid/speech/tts/TextToSpeech;

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 224
    :cond_7
    :try_start_0
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->tts:Landroid/speech/tts/TextToSpeech;

    const-string p2, "ajuone"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v3, v1, p2}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 226
    goto :goto_3

    .line 225
    :catch_0
    move-exception p1

    .line 227
    :goto_3
    return-void

    .line 211
    :cond_8
    :goto_4
    return-void
.end method

.method public start(Ljava/lang/String;)V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->listener:Lcom/ajmal/ajuone/SpeechHelper$Listener;

    if-nez v0, :cond_0

    return-void

    .line 72
    :cond_0
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->ctx:Landroid/content/Context;

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->isRecognitionAvailable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 73
    iget-object p1, p0, Lcom/ajmal/ajuone/SpeechHelper;->listener:Lcom/ajmal/ajuone/SpeechHelper$Listener;

    const-string v0, "Speech recognition is not available on this phone. Install or enable the Google app."

    invoke-interface {p1, v0}, Lcom/ajmal/ajuone/SpeechHelper$Listener;->onError(Ljava/lang/String;)V

    .line 74
    return-void

    .line 76
    :cond_1
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->main:Landroid/os/Handler;

    new-instance v1, Lcom/ajmal/ajuone/SpeechHelper$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/ajmal/ajuone/SpeechHelper$$ExternalSyntheticLambda0;-><init>(Lcom/ajmal/ajuone/SpeechHelper;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 157
    return-void
.end method

.method public stop()V
    .locals 2

    .line 184
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->main:Landroid/os/Handler;

    new-instance v1, Lcom/ajmal/ajuone/SpeechHelper$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/ajmal/ajuone/SpeechHelper$$ExternalSyntheticLambda1;-><init>(Lcom/ajmal/ajuone/SpeechHelper;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 185
    return-void
.end method

.method public stopSpeaking()V
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    .line 232
    :try_start_0
    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 234
    goto :goto_0

    .line 233
    :catch_0
    move-exception v0

    .line 236
    :cond_0
    :goto_0
    return-void
.end method

.method public ttsReady()Z
    .locals 1

    .line 59
    iget-boolean v0, p0, Lcom/ajmal/ajuone/SpeechHelper;->ttsReady:Z

    return v0
.end method
