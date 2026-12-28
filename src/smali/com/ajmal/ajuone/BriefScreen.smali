.class public Lcom/ajmal/ajuone/BriefScreen;
.super Ljava/lang/Object;
.source "BriefScreen.java"


# instance fields
.field private final act:Lcom/ajmal/ajuone/MainActivity;

.field private newsMeta:Landroid/widget/TextView;

.field private newsRefresh:Landroid/view/View;

.field private newsText:Landroid/widget/TextView;

.field private place:Landroid/widget/EditText;

.field private final prefs:Landroid/content/SharedPreferences;

.field private final store:Lcom/ajmal/ajuone/Store;

.field private weatherMeta:Landroid/widget/TextView;

.field private weatherRefresh:Landroid/view/View;

.field private weatherText:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetnewsMeta(Lcom/ajmal/ajuone/BriefScreen;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/BriefScreen;->newsMeta:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetnewsText(Lcom/ajmal/ajuone/BriefScreen;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/BriefScreen;->newsText:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetprefs(Lcom/ajmal/ajuone/BriefScreen;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/BriefScreen;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetweatherMeta(Lcom/ajmal/ajuone/BriefScreen;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/BriefScreen;->weatherMeta:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetweatherText(Lcom/ajmal/ajuone/BriefScreen;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/BriefScreen;->weatherText:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrenderNews(Lcom/ajmal/ajuone/BriefScreen;)V
    .locals 0

    invoke-direct {p0}, Lcom/ajmal/ajuone/BriefScreen;->renderNews()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderWeather(Lcom/ajmal/ajuone/BriefScreen;)V
    .locals 0

    invoke-direct {p0}, Lcom/ajmal/ajuone/BriefScreen;->renderWeather()V

    return-void
.end method

.method public constructor <init>(Lcom/ajmal/ajuone/MainActivity;Lcom/ajmal/ajuone/Store;)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    .line 30
    iput-object p2, p0, Lcom/ajmal/ajuone/BriefScreen;->store:Lcom/ajmal/ajuone/Store;

    .line 31
    const-string p2, "brief"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/ajmal/ajuone/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/ajmal/ajuone/BriefScreen;->prefs:Landroid/content/SharedPreferences;

    .line 32
    return-void
.end method

.method private ago(J)Ljava/lang/String;
    .locals 5

    .line 174
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    const-string p1, "never"

    return-object p1

    .line 175
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    .line 176
    const-wide/32 p1, 0xea60

    cmp-long v2, v0, p1

    if-gez v2, :cond_1

    const-string p1, "just now"

    return-object p1

    .line 177
    :cond_1
    const-wide/32 v2, 0x36ee80

    cmp-long v4, v0, v2

    if-gez v4, :cond_2

    div-long/2addr v0, p1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " min ago"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 178
    :cond_2
    const-wide/32 p1, 0x5265c00

    cmp-long v4, v0, p1

    if-gez v4, :cond_3

    div-long/2addr v0, v2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " h ago"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 179
    :cond_3
    div-long/2addr v0, p1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " d ago"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private card()Landroid/widget/LinearLayout;
    .locals 7

    .line 121
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 122
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 123
    iget-object v2, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v2, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v5, 0x41700000    # 15.0f

    invoke-static {v4, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v5, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v5, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v5, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v2, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 124
    const/high16 v2, 0x41a00000    # 20.0f

    iget-object v3, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v4, -0xeeeae2

    const v5, -0xe1d9cc

    invoke-static {v4, v5, v2, v1, v3}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 125
    return-object v0
.end method

.method static synthetic lambda$refreshButton$2(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 139
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private loadNews(Z)V
    .locals 6

    .line 206
    iget-object p1, p0, Lcom/ajmal/ajuone/BriefScreen;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/Store;->hasKey()Z

    move-result p1

    if-nez p1, :cond_0

    .line 207
    iget-object p1, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string v0, "Add your device key in Settings first"

    invoke-virtual {p1, v0}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 208
    iget-object p1, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/MainActivity;->openSettings()V

    .line 209
    return-void

    .line 211
    :cond_0
    iget-object p1, p0, Lcom/ajmal/ajuone/BriefScreen;->newsText:Landroid/widget/TextView;

    const v0, -0x726450

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 212
    iget-object p1, p0, Lcom/ajmal/ajuone/BriefScreen;->newsText:Landroid/widget/TextView;

    const-string v0, "Fetching today\'s Kerala headlines\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 213
    iget-object p1, p0, Lcom/ajmal/ajuone/BriefScreen;->newsMeta:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    iget-object p1, p0, Lcom/ajmal/ajuone/BriefScreen;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/Store;->baseUrl()Ljava/lang/String;

    move-result-object v0

    iget-object p1, p0, Lcom/ajmal/ajuone/BriefScreen;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/Store;->apiKey()Ljava/lang/String;

    move-result-object v1

    const-string v2, "You are Aju One, a private assistant running on Ajmal\'s Android phone through his own API. Always answer in Malayalam, in 1-4 short sentences, plain text without markdown headings. Keep names, numbers and technical words readable. Never claim to have done something on the phone or online. If you are not sure, say so plainly in Malayalam."

    const-string v3, "Give today\'s Kerala news in Malayalam. Five short bullet points, each one line, no preamble, no sources list, no markdown headings. Use the latest headlines you can find."

    const/4 v4, 0x1

    new-instance v5, Lcom/ajmal/ajuone/BriefScreen$2;

    invoke-direct {v5, p0}, Lcom/ajmal/ajuone/BriefScreen$2;-><init>(Lcom/ajmal/ajuone/BriefScreen;)V

    invoke-static/range {v0 .. v5}, Lcom/ajmal/ajuone/ApiService;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/ajmal/ajuone/ApiService$Cb;)V

    .line 228
    return-void
.end method

.method private loadWeather(Z)V
    .locals 3

    .line 183
    iget-object p1, p0, Lcom/ajmal/ajuone/BriefScreen;->place:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 184
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "Kochi"

    .line 185
    :cond_0
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "place"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 186
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->weatherText:Landroid/widget/TextView;

    const v1, -0x726450

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 187
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->weatherText:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Looking up the weather in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 188
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->weatherMeta:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    new-instance v0, Lcom/ajmal/ajuone/BriefScreen$1;

    invoke-direct {v0, p0}, Lcom/ajmal/ajuone/BriefScreen$1;-><init>(Lcom/ajmal/ajuone/BriefScreen;)V

    invoke-static {p1, v0}, Lcom/ajmal/ajuone/Weather;->fetch(Ljava/lang/String;Lcom/ajmal/ajuone/Weather$Cb;)V

    .line 203
    return-void
.end method

.method private refreshButton(Ljava/lang/Runnable;)Landroid/view/View;
    .locals 9

    .line 129
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 130
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 131
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 132
    iget-object v2, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v6, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v6, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v6, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v6, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 133
    const/4 v2, 0x1

    iget-object v3, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v4, -0xe9e4da

    const v6, -0xe1d9cc

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v4, v6, v7, v2, v3}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const v3, 0x3e0f5c29    # 0.14f

    const v4, -0xb01c3f

    invoke-static {v4, v3}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v3

    invoke-static {v2, v3}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 134
    new-instance v2, Lcom/ajmal/ajuone/IconView;

    iget-object v3, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/16 v6, 0x11

    invoke-direct {v2, v3, v6, v4}, Lcom/ajmal/ajuone/IconView;-><init>(Landroid/content/Context;II)V

    .line 135
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v6, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v8, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v8, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    iget-object v2, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static {v2}, Lcom/ajmal/ajuone/Ui;->bodyMedium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    const-string v7, "Refresh"

    invoke-static {v2, v7, v3, v4, v6}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    .line 137
    iget-object v3, p0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v3, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 138
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    new-instance v1, Lcom/ajmal/ajuone/BriefScreen$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/ajmal/ajuone/BriefScreen$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    return-object v0
.end method

.method private renderNews()V
    .locals 6

    .line 160
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "news"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 161
    iget-object v1, p0, Lcom/ajmal/ajuone/BriefScreen;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "news_ts"

    const-wide/16 v4, 0x0

    invoke-interface {v1, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 162
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 163
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->newsText:Landroid/widget/TextView;

    const v1, -0xa49787

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 164
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->newsText:Landroid/widget/TextView;

    const-string v1, "Tap Refresh for today\'s Kerala headlines in Malayalam."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->newsMeta:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 167
    :cond_0
    iget-object v1, p0, Lcom/ajmal/ajuone/BriefScreen;->newsText:Landroid/widget/TextView;

    const v2, -0x161008

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 168
    iget-object v1, p0, Lcom/ajmal/ajuone/BriefScreen;->newsText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 169
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->newsMeta:Landroid/widget/TextView;

    invoke-direct {p0, v3, v4}, Lcom/ajmal/ajuone/BriefScreen;->ago(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updated "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 171
    :goto_0
    return-void
.end method

.method private renderWeather()V
    .locals 6

    .line 146
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "weather"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 147
    iget-object v1, p0, Lcom/ajmal/ajuone/BriefScreen;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "weather_ts"

    const-wide/16 v4, 0x0

    invoke-interface {v1, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 148
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 149
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->weatherText:Landroid/widget/TextView;

    const v1, -0xa49787

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 150
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->weatherText:Landroid/widget/TextView;

    const-string v1, "Tap Refresh to see today\'s weather."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->weatherMeta:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 153
    :cond_0
    iget-object v1, p0, Lcom/ajmal/ajuone/BriefScreen;->weatherText:Landroid/widget/TextView;

    const v2, -0x161008

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 154
    iget-object v1, p0, Lcom/ajmal/ajuone/BriefScreen;->weatherText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen;->weatherMeta:Landroid/widget/TextView;

    invoke-direct {p0, v3, v4}, Lcom/ajmal/ajuone/BriefScreen;->ago(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updated "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    :goto_0
    return-void
.end method


# virtual methods
.method public build()Landroid/view/View;
    .locals 16

    .line 35
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 36
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 37
    iget-object v3, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {v3, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v5, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iget-object v7, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v7, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v7, 0x0

    invoke-virtual {v1, v3, v5, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 39
    iget-object v3, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v3}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    const-string v5, "Brief"

    const/high16 v8, 0x41b00000    # 22.0f

    const v9, -0x161008

    invoke-static {v3, v5, v8, v9, v4}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 40
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 41
    iget-object v3, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v3}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    const-string v5, "Weather and Kerala news, Malayalam first"

    const/high16 v8, 0x41480000    # 12.5f

    const v10, -0xa49787

    invoke-static {v3, v5, v8, v10, v4}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 42
    iget-object v4, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {v4, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v5, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v7, v4, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 43
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 45
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v4, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v3, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 46
    invoke-virtual {v3, v7}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 47
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 48
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 49
    iget-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-static {v5, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v7, v7, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 50
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v11, -0x2

    invoke-direct {v5, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v5, v8, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    invoke-direct/range {p0 .. p0}, Lcom/ajmal/ajuone/BriefScreen;->card()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 55
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v5, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 56
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 57
    const/16 v13, 0x10

    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 58
    iget-object v14, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v14}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v15

    const-string v8, "Weather"

    const/high16 v6, 0x41780000    # 15.5f

    invoke-static {v14, v8, v6, v9, v15}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v8

    .line 59
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v7, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    new-instance v8, Lcom/ajmal/ajuone/BriefScreen$$ExternalSyntheticLambda1;

    invoke-direct {v8, v0}, Lcom/ajmal/ajuone/BriefScreen$$ExternalSyntheticLambda1;-><init>(Lcom/ajmal/ajuone/BriefScreen;)V

    invoke-direct {v0, v8}, Lcom/ajmal/ajuone/BriefScreen;->refreshButton(Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v8

    iput-object v8, v0, Lcom/ajmal/ajuone/BriefScreen;->weatherRefresh:Landroid/view/View;

    .line 61
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 64
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v5, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 65
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 66
    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 67
    iget-object v8, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v8, v14}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    iget-object v15, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v15, v14}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v5, v7, v8, v7, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 68
    new-instance v8, Landroid/widget/EditText;

    iget-object v15, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v8, v15}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/ajmal/ajuone/BriefScreen;->place:Landroid/widget/EditText;

    .line 69
    iget-object v15, v0, Lcom/ajmal/ajuone/BriefScreen;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "place"

    const-string v13, "Kochi"

    invoke-interface {v15, v6, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 70
    iget-object v6, v0, Lcom/ajmal/ajuone/BriefScreen;->place:Landroid/widget/EditText;

    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 71
    iget-object v6, v0, Lcom/ajmal/ajuone/BriefScreen;->place:Landroid/widget/EditText;

    invoke-virtual {v6, v9}, Landroid/widget/EditText;->setTextColor(I)V

    .line 72
    iget-object v6, v0, Lcom/ajmal/ajuone/BriefScreen;->place:Landroid/widget/EditText;

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v6, v8}, Landroid/widget/EditText;->setTextSize(F)V

    .line 73
    iget-object v6, v0, Lcom/ajmal/ajuone/BriefScreen;->place:Landroid/widget/EditText;

    iget-object v8, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v8}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 74
    iget-object v6, v0, Lcom/ajmal/ajuone/BriefScreen;->place:Landroid/widget/EditText;

    const-string v8, "Place"

    invoke-virtual {v6, v8}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 75
    iget-object v6, v0, Lcom/ajmal/ajuone/BriefScreen;->place:Landroid/widget/EditText;

    invoke-virtual {v6, v10}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 76
    iget-object v6, v0, Lcom/ajmal/ajuone/BriefScreen;->place:Landroid/widget/EditText;

    const/high16 v8, 0x41400000    # 12.0f

    iget-object v13, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v15, -0xe9e4da

    const v10, -0xe1d9cc

    invoke-static {v15, v10, v8, v2, v13}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 77
    iget-object v2, v0, Lcom/ajmal/ajuone/BriefScreen;->place:Landroid/widget/EditText;

    iget-object v6, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v6, v14}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v8, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v10, 0x40e00000    # 7.0f

    invoke-static {v8, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    iget-object v13, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v13, v14}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    iget-object v15, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v15, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v2, v6, v8, v13, v10}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 78
    iget-object v2, v0, Lcom/ajmal/ajuone/BriefScreen;->place:Landroid/widget/EditText;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    iget-object v2, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v2}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    const-string v6, ""

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v2, v6, v8, v9, v5}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/ajmal/ajuone/BriefScreen;->weatherText:Landroid/widget/TextView;

    .line 82
    iget-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v5, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 83
    iget-object v2, v0, Lcom/ajmal/ajuone/BriefScreen;->weatherText:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    iget-object v2, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v2}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    const/high16 v8, 0x41300000    # 11.0f

    const v10, -0xa49787

    invoke-static {v2, v6, v8, v10, v5}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/ajmal/ajuone/BriefScreen;->weatherMeta:Landroid/widget/TextView;

    .line 85
    iget-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v5, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v7, v5, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 86
    iget-object v2, v0, Lcom/ajmal/ajuone/BriefScreen;->weatherMeta:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 87
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 89
    new-instance v2, Landroid/view/View;

    iget-object v3, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v5, v14}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v13, -0x1

    invoke-direct {v3, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    invoke-direct/range {p0 .. p0}, Lcom/ajmal/ajuone/BriefScreen;->card()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 93
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 94
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 95
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 96
    iget-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string v13, "Kerala news"

    invoke-static {v5}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v15

    const/high16 v10, 0x41780000    # 15.5f

    invoke-static {v5, v13, v10, v9, v15}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v5

    .line 97
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v7, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    new-instance v5, Lcom/ajmal/ajuone/BriefScreen$$ExternalSyntheticLambda2;

    invoke-direct {v5, v0}, Lcom/ajmal/ajuone/BriefScreen$$ExternalSyntheticLambda2;-><init>(Lcom/ajmal/ajuone/BriefScreen;)V

    invoke-direct {v0, v5}, Lcom/ajmal/ajuone/BriefScreen;->refreshButton(Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v5

    iput-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->newsRefresh:Landroid/view/View;

    .line 99
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 101
    iget-object v3, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v3}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v3, v6, v10, v9, v5}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/ajmal/ajuone/BriefScreen;->newsText:Landroid/widget/TextView;

    .line 102
    iget-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-static {v5, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 103
    iget-object v3, v0, Lcom/ajmal/ajuone/BriefScreen;->newsText:Landroid/widget/TextView;

    iget-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v5, v14}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v7, v5, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 104
    iget-object v3, v0, Lcom/ajmal/ajuone/BriefScreen;->newsText:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 105
    iget-object v3, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v3}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    const v9, -0xa49787

    invoke-static {v3, v6, v8, v9, v5}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/ajmal/ajuone/BriefScreen;->newsMeta:Landroid/widget/TextView;

    .line 106
    iget-object v5, v0, Lcom/ajmal/ajuone/BriefScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v5, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v7, v5, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 107
    iget-object v3, v0, Lcom/ajmal/ajuone/BriefScreen;->newsMeta:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    invoke-direct/range {p0 .. p0}, Lcom/ajmal/ajuone/BriefScreen;->renderWeather()V

    .line 111
    invoke-direct/range {p0 .. p0}, Lcom/ajmal/ajuone/BriefScreen;->renderNews()V

    .line 112
    return-object v1
.end method

.method synthetic lambda$build$0$com-ajmal-ajuone-BriefScreen()V
    .locals 1

    .line 60
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ajmal/ajuone/BriefScreen;->loadWeather(Z)V

    return-void
.end method

.method synthetic lambda$build$1$com-ajmal-ajuone-BriefScreen()V
    .locals 1

    .line 98
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ajmal/ajuone/BriefScreen;->loadNews(Z)V

    return-void
.end method

.method public refresh()V
    .locals 0

    .line 116
    invoke-direct {p0}, Lcom/ajmal/ajuone/BriefScreen;->renderWeather()V

    .line 117
    invoke-direct {p0}, Lcom/ajmal/ajuone/BriefScreen;->renderNews()V

    .line 118
    return-void
.end method
