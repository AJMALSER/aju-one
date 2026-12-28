.class public Lcom/ajmal/ajuone/StudioScreen;
.super Ljava/lang/Object;
.source "StudioScreen.java"


# instance fields
.field private final act:Lcom/ajmal/ajuone/MainActivity;

.field private lastKind:Ljava/lang/String;

.field private lastText:Ljava/lang/String;

.field private final prefs:Landroid/content/SharedPreferences;

.field private resultCard:Landroid/widget/LinearLayout;

.field private resultMeta:Landroid/widget/TextView;

.field private resultText:Landroid/widget/TextView;

.field private resultTitle:Landroid/widget/TextView;

.field private savedList:Landroid/widget/LinearLayout;

.field private final store:Lcom/ajmal/ajuone/Store;


# direct methods
.method public static synthetic $r8$lambda$5PXiXYfoitx-FnbDQuV16r9zzE0(Lcom/ajmal/ajuone/StudioScreen;)V
    .locals 0

    invoke-direct {p0}, Lcom/ajmal/ajuone/StudioScreen;->shareLast()V

    return-void
.end method

.method public static synthetic $r8$lambda$nVHYWtOc2dkt2a_lmQSd5C4gnnY(Lcom/ajmal/ajuone/StudioScreen;)V
    .locals 0

    invoke-direct {p0}, Lcom/ajmal/ajuone/StudioScreen;->saveLast()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetresultMeta(Lcom/ajmal/ajuone/StudioScreen;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/StudioScreen;->resultMeta:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetresultText(Lcom/ajmal/ajuone/StudioScreen;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/StudioScreen;->resultText:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputlastText(Lcom/ajmal/ajuone/StudioScreen;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ajmal/ajuone/StudioScreen;->lastText:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/ajmal/ajuone/MainActivity;Lcom/ajmal/ajuone/Store;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    const-string v0, ""

    iput-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->lastText:Ljava/lang/String;

    .line 37
    iput-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->lastKind:Ljava/lang/String;

    .line 40
    iput-object p1, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    .line 41
    iput-object p2, p0, Lcom/ajmal/ajuone/StudioScreen;->store:Lcom/ajmal/ajuone/Store;

    .line 42
    const-string p2, "studio"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/ajmal/ajuone/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/ajmal/ajuone/StudioScreen;->prefs:Landroid/content/SharedPreferences;

    .line 43
    return-void
.end method

.method private askIdea(Z)V
    .locals 16

    .line 158
    move-object/from16 v0, p0

    move/from16 v1, p1

    new-instance v2, Landroid/app/Dialog;

    iget-object v3, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 159
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 160
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 161
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 162
    iget-object v5, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v5, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iget-object v7, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v7, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v8, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v8, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v8, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v9, 0x41800000    # 16.0f

    invoke-static {v8, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v4, v5, v7, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 163
    const/high16 v5, 0x41b00000    # 22.0f

    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v7, -0xe9e4da

    const v8, -0xe1d9cc

    invoke-static {v7, v8, v5, v3, v6}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 165
    iget-object v5, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    if-eqz v1, :cond_0

    const-string v6, "Caption idea"

    goto :goto_0

    :cond_0
    const-string v6, "One-line idea"

    :goto_0
    const/high16 v7, 0x41900000    # 18.0f

    invoke-static {v5}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v10

    const v11, -0x161008

    invoke-static {v5, v6, v7, v11, v10}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 166
    iget-object v5, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    if-eqz v1, :cond_1

    .line 167
    const-string v6, "For example: rain, a scooter and a borrowed umbrella."

    goto :goto_1

    .line 168
    :cond_1
    const-string v6, "For example: a boy waits for a bus that never comes."

    :goto_1
    invoke-static {v5}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    .line 166
    const/high16 v10, 0x41400000    # 12.0f

    const v12, -0xa49787

    invoke-static {v5, v6, v10, v12, v7}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v5

    .line 169
    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v6, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v6, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 170
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 172
    new-instance v5, Landroid/widget/EditText;

    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v5, v6}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 173
    const-string v6, "Type the idea"

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 174
    invoke-virtual {v5, v12}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 175
    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setTextColor(I)V

    .line 176
    const/high16 v6, 0x41680000    # 14.5f

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 177
    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v6}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 178
    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v12, -0xeeeae2

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {v12, v8, v13, v3, v6}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 179
    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v6, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v14, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v14, v15}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    iget-object v3, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v3, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v8, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v8, v15}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v5, v6, v14, v3, v8}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 180
    const/4 v3, 0x2

    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setMinLines(I)V

    .line 181
    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 182
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v14, -0x2

    invoke-direct {v6, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 183
    iget-object v3, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v3, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 184
    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v3, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 187
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 188
    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v6, v13}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v3, v7, v6, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 189
    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string v10, "Cancel"

    invoke-static {v6}, Lcom/ajmal/ajuone/Ui;->bodyMedium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v13

    const/high16 v15, 0x41580000    # 13.5f

    invoke-static {v6, v10, v15, v11, v13}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    .line 190
    const/16 v10, 0x11

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 191
    iget-object v11, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v11, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    iget-object v13, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v8, 0x41300000    # 11.0f

    invoke-static {v13, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    iget-object v10, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v10, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    iget-object v15, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v15, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v6, v11, v13, v10, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 192
    iget-object v10, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/4 v11, 0x1

    const v13, -0xe1d9cc

    invoke-static {v12, v13, v9, v11, v10}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    const v11, 0x3df5c28f    # 0.12f

    const v12, -0xb01c3f

    invoke-static {v12, v11}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v11

    invoke-static {v10, v11}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 193
    new-instance v10, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda0;

    invoke-direct {v10, v2}, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v7, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v10, -0xf9ece6

    invoke-static {v6}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v13

    const-string v15, "Write"

    const/high16 v7, 0x41580000    # 13.5f

    invoke-static {v6, v15, v7, v10, v13}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    .line 196
    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 197
    iget-object v7, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v7, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v10, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v10, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    iget-object v13, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v13, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    iget-object v15, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v15, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v6, v7, v10, v13, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 198
    const v7, -0xdd2c12

    iget-object v8, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v12, v7, v9, v8}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    const v8, 0x3e99999a    # 0.3f

    const/4 v9, -0x1

    invoke-static {v9, v8}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v8

    invoke-static {v7, v8}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 199
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, 0x0

    invoke-direct {v7, v8, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 200
    iget-object v8, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v8, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 201
    new-instance v8, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda1;

    invoke-direct {v8, v0, v5, v2, v1}, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda1;-><init>(Lcom/ajmal/ajuone/StudioScreen;Landroid/widget/EditText;Landroid/app/Dialog;Z)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 210
    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 213
    invoke-virtual {v2, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 214
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 215
    if-eqz v1, :cond_2

    .line 216
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 217
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/view/Window;->addFlags(I)V

    .line 218
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    .line 219
    const v4, 0x3f28f5c3    # 0.66f

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 220
    invoke-virtual {v1, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 222
    :cond_2
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 223
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 224
    if-eqz v1, :cond_3

    .line 225
    iget-object v2, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-virtual {v2}, Lcom/ajmal/ajuone/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v3, 0x3f6b851f    # 0.92f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v1, v2, v14}, Landroid/view/Window;->setLayout(II)V

    .line 227
    :cond_3
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda2;

    invoke-direct {v1, v5}, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda2;-><init>(Landroid/widget/EditText;)V

    const-wide/16 v2, 0xb4

    invoke-virtual {v5, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 228
    return-void
.end method

.method private generate(Ljava/lang/String;Z)V
    .locals 6

    .line 231
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->hasKey()Z

    move-result v0

    if-nez v0, :cond_0

    .line 232
    iget-object p1, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string p2, "Add your device key in Settings first"

    invoke-virtual {p1, p2}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 233
    iget-object p1, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/MainActivity;->openSettings()V

    .line 234
    return-void

    .line 236
    :cond_0
    if-eqz p2, :cond_1

    const-string v0, "caption"

    goto :goto_0

    :cond_1
    const-string v0, "script"

    :goto_0
    iput-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->lastKind:Ljava/lang/String;

    .line 237
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->resultCard:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 238
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->resultTitle:Landroid/widget/TextView;

    if-eqz p2, :cond_2

    const-string v1, "Reel caption"

    goto :goto_1

    :cond_2
    const-string v1, "Short film script"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->resultMeta:Landroid/widget/TextView;

    const-string v1, "writing\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 240
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->resultText:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 241
    if-eqz p2, :cond_3

    const-string p2, "Write three Instagram reel captions in Malayalam script, not Manglish, for this idea. Each caption is one or two lines, followed by a short set of relevant hashtags in Malayalam and English. Plain text, no markdown asterisks. Idea: "

    goto :goto_2

    :cond_3
    const-string p2, "Write a short film script from this one-line idea. Write every line of the script in Malayalam script, not Manglish; only scene headings may stay in English capitals. Format: title, logline, three scenes with scene headings and dialogue, then a closing beat. Keep it shootable in one location with two or three characters. Plain text, no markdown asterisks. Idea: "

    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 242
    iget-object p1, p0, Lcom/ajmal/ajuone/StudioScreen;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/Store;->baseUrl()Ljava/lang/String;

    move-result-object v0

    iget-object p1, p0, Lcom/ajmal/ajuone/StudioScreen;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/Store;->apiKey()Ljava/lang/String;

    move-result-object v1

    const-string v2, "You are Aju One, a private assistant running on Ajmal\'s Android phone through his own API. Always answer in Malayalam, in 1-4 short sentences, plain text without markdown headings. Keep names, numbers and technical words readable. Never claim to have done something on the phone or online. If you are not sure, say so plainly in Malayalam."

    const/4 v4, 0x0

    new-instance v5, Lcom/ajmal/ajuone/StudioScreen$1;

    invoke-direct {v5, p0}, Lcom/ajmal/ajuone/StudioScreen$1;-><init>(Lcom/ajmal/ajuone/StudioScreen;)V

    invoke-static/range {v0 .. v5}, Lcom/ajmal/ajuone/ApiService;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/ajmal/ajuone/ApiService$Cb;)V

    .line 257
    return-void
.end method

.method static synthetic lambda$askIdea$3(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 193
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$smallButton$2(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 150
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private readSaved()Lorg/json/JSONArray;
    .locals 4

    .line 296
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    iget-object v1, p0, Lcom/ajmal/ajuone/StudioScreen;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "saved"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 297
    :catch_0
    move-exception v0

    .line 298
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    return-object v0
.end method

.method private renderSaved()V
    .locals 14

    .line 303
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->savedList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 304
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 305
    invoke-direct {p0}, Lcom/ajmal/ajuone/StudioScreen;->readSaved()Lorg/json/JSONArray;

    move-result-object v0

    .line 306
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const v2, -0xa49787

    const/4 v3, 0x0

    if-nez v1, :cond_1

    .line 307
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v1, 0x41480000    # 12.5f

    invoke-static {v0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    const-string v5, "Nothing saved yet. Write something and tap Save."

    invoke-static {v0, v5, v1, v2, v4}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 308
    iget-object v1, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v1, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v3, v1, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 309
    iget-object v1, p0, Lcom/ajmal/ajuone/StudioScreen;->savedList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 310
    return-void

    .line 312
    :cond_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v4, 0x1

    sub-int/2addr v1, v4

    :goto_0
    if-ltz v1, :cond_5

    .line 313
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 314
    if-nez v5, :cond_2

    goto/16 :goto_3

    .line 315
    :cond_2
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 316
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 317
    iget-object v7, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v7, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v9, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v9, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    iget-object v11, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v11, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    iget-object v11, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v11, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v6, v7, v9, v8, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 318
    const/high16 v7, 0x41800000    # 16.0f

    iget-object v8, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v9, -0xeeeae2

    const v10, -0xe1d9cc

    invoke-static {v9, v10, v7, v4, v8}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 319
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v9, -0x1

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 320
    iget-object v8, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v8, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 321
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    const-string v7, "text"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 324
    iget-object v8, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0xb4

    if-le v9, v10, :cond_3

    invoke-virtual {v7, v3, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\u2026"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_1

    :cond_3
    move-object v9, v7

    :goto_1
    iget-object v10, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v10}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v10

    const/high16 v11, 0x41500000    # 13.0f

    const v12, -0x161008

    invoke-static {v8, v9, v11, v12, v10}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v8

    .line 325
    iget-object v9, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {v9, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v8, v9, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 326
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 327
    iget-object v8, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string v9, "kind"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "caption"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    const-string v9, "Caption"

    goto :goto_2

    :cond_4
    const-string v9, "Script"

    :goto_2
    new-instance v10, Ljava/text/SimpleDateFormat;

    .line 328
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    const-string v12, "d MMM, h:mm a"

    invoke-direct {v10, v12, v11}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v11, Ljava/util/Date;

    const-string v12, "ts"

    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v12

    invoke-direct {v11, v12, v13}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v10, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " \u00b7 "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    .line 329
    invoke-static {v10}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v10

    .line 327
    const/high16 v11, 0x41300000    # 11.0f

    invoke-static {v8, v9, v11, v2, v10}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v8

    .line 330
    iget-object v9, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v9, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v8, v3, v9, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 331
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 332
    new-instance v8, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda7;

    invoke-direct {v8, p0, v7, v5}, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda7;-><init>(Lcom/ajmal/ajuone/StudioScreen;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 340
    iget-object v5, p0, Lcom/ajmal/ajuone/StudioScreen;->savedList:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 312
    :goto_3
    add-int/lit8 v1, v1, -0x1

    goto/16 :goto_0

    .line 342
    :cond_5
    return-void
.end method

.method private saveLast()V
    .locals 5

    .line 271
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->lastText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 272
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string v1, "Nothing to save yet"

    invoke-virtual {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 273
    return-void

    .line 275
    :cond_0
    invoke-direct {p0}, Lcom/ajmal/ajuone/StudioScreen;->readSaved()Lorg/json/JSONArray;

    move-result-object v0

    .line 276
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 278
    :try_start_0
    const-string v2, "kind"

    iget-object v3, p0, Lcom/ajmal/ajuone/StudioScreen;->lastKind:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 279
    const-string v2, "text"

    iget-object v3, p0, Lcom/ajmal/ajuone/StudioScreen;->lastText:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 280
    const-string v2, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 281
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 283
    goto :goto_0

    .line 282
    :catch_0
    move-exception v1

    .line 284
    :goto_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 285
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x14

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 286
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 287
    if-eqz v3, :cond_1

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 285
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 289
    :cond_2
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "saved"

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 290
    invoke-direct {p0}, Lcom/ajmal/ajuone/StudioScreen;->renderSaved()V

    .line 291
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string v1, "Saved"

    invoke-virtual {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 292
    return-void
.end method

.method private shareLast()V
    .locals 3

    .line 260
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->lastText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 261
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string v1, "Nothing to share yet"

    invoke-virtual {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 262
    return-void

    .line 264
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 265
    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 266
    const-string v1, "android.intent.extra.TEXT"

    iget-object v2, p0, Lcom/ajmal/ajuone/StudioScreen;->lastText:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 267
    iget-object v1, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string v2, "Share"

    invoke-static {v0, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/ajmal/ajuone/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 268
    return-void
.end method

.method private smallButton(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 6

    .line 146
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v1, -0x161008

    invoke-static {v0}, Lcom/ajmal/ajuone/Ui;->bodyMedium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const/high16 v3, 0x41480000    # 12.5f

    invoke-static {v0, p1, v3, v1, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 147
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 148
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v3, 0x41100000    # 9.0f

    invoke-static {v2, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v4, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v5, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v5, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, v0, v2, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 149
    const/4 v0, 0x1

    iget-object v2, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v3, -0xe9e4da

    const v4, -0xe1d9cc

    invoke-static {v3, v4, v1, v0, v2}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    const v1, -0xb01c3f

    const v2, 0x3e0f5c29    # 0.14f

    invoke-static {v1, v2}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v1

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 150
    new-instance v0, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda6;

    invoke-direct {v0, p2}, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p2, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 152
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 153
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    return-object p1
.end method

.method private toolCard(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;
    .locals 14

    .line 113
    move-object v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 114
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 115
    iget-object v3, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v3, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v5, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v6, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v7, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v7, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v1, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 116
    const/high16 v3, 0x41a00000    # 20.0f

    iget-object v5, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v6, -0xeeeae2

    const v7, -0xe1d9cc

    invoke-static {v6, v7, v3, v2, v5}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 118
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 119
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 120
    const/16 v6, 0x10

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 121
    new-instance v6, Landroid/widget/FrameLayout;

    iget-object v7, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v6, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 122
    const v7, 0x3dcccccd    # 0.1f

    const v9, -0xb01c3f

    invoke-static {v9, v7}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v7

    const v10, 0x3e8f5c29    # 0.28f

    invoke-static {v9, v10}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v10

    iget-object v11, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v7, v10, v8, v2, v11}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 123
    new-instance v2, Lcom/ajmal/ajuone/IconView;

    iget-object v7, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    move v8, p1

    invoke-direct {v2, v7, p1, v9}, Lcom/ajmal/ajuone/IconView;-><init>(Landroid/content/Context;II)V

    .line 124
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v8, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v10, 0x41b00000    # 22.0f

    invoke-static {v8, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    iget-object v11, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v11, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    const/16 v11, 0x11

    invoke-direct {v7, v8, v10, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v6, v2, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v8, 0x42180000    # 38.0f

    invoke-static {v7, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v10, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v10, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    iget-object v2, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v6, -0x161008

    invoke-static {v2}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    const/high16 v8, 0x41780000    # 15.5f

    move-object/from16 v10, p2

    invoke-static {v2, v10, v8, v6, v7}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    .line 127
    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v6, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v6, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 128
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v6, v5, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    iget-object v2, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v3, -0x726450

    invoke-static {v2}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    const/high16 v12, 0x41480000    # 12.5f

    move-object/from16 v13, p3

    invoke-static {v2, v13, v12, v3, v6}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    .line 132
    iget-object v3, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v6, 0x40400000    # 3.0f

    invoke-static {v3, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 133
    iget-object v3, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v3, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v6, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v6, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v5, v3, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 134
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 136
    iget-object v2, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v3, -0xf9ece6

    invoke-static {v2}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    const/high16 v6, 0x41500000    # 13.0f

    move-object/from16 v7, p4

    invoke-static {v2, v7, v6, v3, v5}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    .line 137
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 138
    iget-object v3, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v3, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {v5, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iget-object v7, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v7, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v10, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v10, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v3, v5, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 139
    const v3, -0xdd2c12

    iget-object v5, v0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v9, v3, v4, v5}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    const v4, 0x3e99999a    # 0.3f

    const/4 v5, -0x1

    invoke-static {v5, v4}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v4

    invoke-static {v3, v4}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 140
    new-instance v3, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda8;

    move/from16 v4, p5

    invoke-direct {v3, p0, v4}, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda8;-><init>(Lcom/ajmal/ajuone/StudioScreen;Z)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    return-object v1
.end method


# virtual methods
.method public build()Landroid/view/View;
    .locals 19

    .line 46
    move-object/from16 v6, p0

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 47
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 48
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {v2, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v3, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v10, 0x0

    invoke-virtual {v7, v0, v2, v1, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 50
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    const-string v2, "Studio"

    const/high16 v3, 0x41b00000    # 22.0f

    const v11, -0x161008

    invoke-static {v0, v2, v3, v11, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 51
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 52
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    const-string v2, "Scripts and captions for your content work"

    const/high16 v3, 0x41480000    # 12.5f

    const v12, -0xa49787

    invoke-static {v0, v2, v3, v12, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 53
    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v13, 0x40400000    # 3.0f

    invoke-static {v1, v13}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v2, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v10, v1, v10, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 54
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 56
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 57
    invoke-virtual {v0, v10}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 58
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 59
    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 60
    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v15, 0x41c00000    # 24.0f

    invoke-static {v1, v15}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v14, v10, v10, v10, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 61
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v14, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v5, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    const/16 v1, 0xf

    const-string v2, "Short film script"

    const-string v16, "Give a one-line idea. You get a Malayalam script with scenes and dialogue."

    const-string v17, "Write a script"

    const/16 v18, 0x0

    move-object/from16 v0, p0

    move v15, v3

    move-object/from16 v3, v16

    move v15, v4

    move-object/from16 v4, v17

    move v10, v5

    move/from16 v5, v18

    invoke-direct/range {v0 .. v5}, Lcom/ajmal/ajuone/StudioScreen;->toolCard(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 67
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v10, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 68
    new-instance v1, Landroid/view/View;

    iget-object v2, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    const/16 v1, 0xd

    const-string v2, "Reel caption"

    const-string v3, "Three Malayalam captions with hashtags for an Instagram reel."

    const-string v4, "Write captions"

    const/4 v5, 0x1

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/ajmal/ajuone/StudioScreen;->toolCard(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->resultCard:Landroid/widget/LinearLayout;

    .line 74
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 75
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->resultCard:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v1, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v3, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v4, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v4, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v3, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 76
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->resultCard:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41a00000    # 20.0f

    iget-object v2, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v3, -0xeeeae2

    const v4, -0xe1d9cc

    invoke-static {v3, v4, v1, v8, v2}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 77
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->resultCard:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 78
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 79
    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v1, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 80
    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->resultCard:Landroid/widget/LinearLayout;

    invoke-virtual {v14, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {v0}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const-string v3, ""

    invoke-static {v0, v3, v1, v11, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->resultTitle:Landroid/widget/TextView;

    .line 83
    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->resultCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v1, 0x41300000    # 11.0f

    invoke-static {v0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-static {v0, v3, v1, v12, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->resultMeta:Landroid/widget/TextView;

    .line 85
    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v1, v13}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v2, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v10, 0x0

    invoke-virtual {v0, v10, v1, v10, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 86
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->resultCard:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->resultMeta:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 87
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-static {v0, v3, v9, v11, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->resultText:Landroid/widget/TextView;

    .line 88
    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v1, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 89
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->resultText:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 90
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->resultCard:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->resultText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 93
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 94
    iget-object v2, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v2, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 95
    new-instance v1, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda3;

    invoke-direct {v1, v6}, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda3;-><init>(Lcom/ajmal/ajuone/StudioScreen;)V

    const-string v2, "Copy"

    invoke-direct {v6, v2, v1}, Lcom/ajmal/ajuone/StudioScreen;->smallButton(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    new-instance v1, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda4;

    invoke-direct {v1, v6}, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda4;-><init>(Lcom/ajmal/ajuone/StudioScreen;)V

    const-string v2, "Share"

    invoke-direct {v6, v2, v1}, Lcom/ajmal/ajuone/StudioScreen;->smallButton(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 97
    new-instance v1, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda5;

    invoke-direct {v1, v6}, Lcom/ajmal/ajuone/StudioScreen$$ExternalSyntheticLambda5;-><init>(Lcom/ajmal/ajuone/StudioScreen;)V

    const-string v2, "Save"

    invoke-direct {v6, v2, v1}, Lcom/ajmal/ajuone/StudioScreen;->smallButton(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->resultCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v1, 0x41280000    # 10.5f

    invoke-static {v0}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const-string v3, "SAVED"

    invoke-static {v0, v3, v1, v12, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 101
    const v1, 0x3e23d70a    # 0.16f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 102
    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v1, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v2, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 103
    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->savedList:Landroid/widget/LinearLayout;

    .line 105
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 106
    iget-object v0, v6, Lcom/ajmal/ajuone/StudioScreen;->savedList:Landroid/widget/LinearLayout;

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    invoke-direct/range {p0 .. p0}, Lcom/ajmal/ajuone/StudioScreen;->renderSaved()V

    .line 109
    return-object v7
.end method

.method synthetic lambda$askIdea$4$com-ajmal-ajuone-StudioScreen(Landroid/widget/EditText;Landroid/app/Dialog;ZLandroid/view/View;)V
    .locals 0

    .line 202
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 203
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_0

    .line 204
    iget-object p1, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string p2, "Type the idea first"

    invoke-virtual {p1, p2}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 205
    return-void

    .line 207
    :cond_0
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    .line 208
    invoke-direct {p0, p1, p3}, Lcom/ajmal/ajuone/StudioScreen;->generate(Ljava/lang/String;Z)V

    .line 209
    return-void
.end method

.method synthetic lambda$build$0$com-ajmal-ajuone-StudioScreen()V
    .locals 2

    .line 95
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    iget-object v1, p0, Lcom/ajmal/ajuone/StudioScreen;->lastText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->copy(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$renderSaved$5$com-ajmal-ajuone-StudioScreen(Ljava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 1

    .line 333
    iput-object p1, p0, Lcom/ajmal/ajuone/StudioScreen;->lastText:Ljava/lang/String;

    .line 334
    const-string p3, "kind"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/ajmal/ajuone/StudioScreen;->lastKind:Ljava/lang/String;

    .line 335
    iget-object p2, p0, Lcom/ajmal/ajuone/StudioScreen;->resultCard:Landroid/widget/LinearLayout;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 336
    iget-object p2, p0, Lcom/ajmal/ajuone/StudioScreen;->resultTitle:Landroid/widget/TextView;

    const-string p3, "caption"

    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen;->lastKind:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    const-string p3, "Reel caption"

    goto :goto_0

    :cond_0
    const-string p3, "Short film script"

    :goto_0
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 337
    iget-object p2, p0, Lcom/ajmal/ajuone/StudioScreen;->resultMeta:Landroid/widget/TextView;

    const-string p3, "saved"

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 338
    iget-object p2, p0, Lcom/ajmal/ajuone/StudioScreen;->resultText:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 339
    return-void
.end method

.method synthetic lambda$toolCard$1$com-ajmal-ajuone-StudioScreen(ZLandroid/view/View;)V
    .locals 0

    .line 140
    invoke-direct {p0, p1}, Lcom/ajmal/ajuone/StudioScreen;->askIdea(Z)V

    return-void
.end method
