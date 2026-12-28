.class public Lcom/ajmal/ajuone/NotesScreen;
.super Ljava/lang/Object;
.source "NotesScreen.java"


# instance fields
.field private final act:Lcom/ajmal/ajuone/MainActivity;

.field private list:Landroid/widget/LinearLayout;

.field private final notes:Lcom/ajmal/ajuone/NotesStore;

.field private root:Landroid/view/View;

.field private showingReminders:Z

.field private tabNotes:Landroid/widget/TextView;

.field private tabReminders:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/ajmal/ajuone/MainActivity;Lcom/ajmal/ajuone/NotesStore;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    .line 39
    iput-object p2, p0, Lcom/ajmal/ajuone/NotesScreen;->notes:Lcom/ajmal/ajuone/NotesStore;

    .line 40
    return-void
.end method

.method private addDialog()V
    .locals 17

    .line 206
    move-object/from16 v0, p0

    new-instance v1, Landroid/app/Dialog;

    iget-object v2, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 207
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 208
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 209
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 210
    iget-object v4, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {v4, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v6, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v6, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v7, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v7, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iget-object v7, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v8, 0x41800000    # 16.0f

    invoke-static {v7, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v3, v4, v6, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 211
    const/high16 v4, 0x41b00000    # 22.0f

    iget-object v5, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v6, -0xe9e4da

    const v7, -0xe1d9cc

    invoke-static {v6, v7, v4, v2, v5}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 213
    iget-object v4, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    iget-boolean v5, v0, Lcom/ajmal/ajuone/NotesScreen;->showingReminders:Z

    if-eqz v5, :cond_0

    const-string v5, "New reminder"

    goto :goto_0

    :cond_0
    const-string v5, "New note"

    :goto_0
    const/high16 v6, 0x41900000    # 18.0f

    invoke-static {v4}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    const v10, -0x161008

    invoke-static {v4, v5, v6, v10, v9}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 214
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 216
    new-instance v4, Landroid/widget/EditText;

    iget-object v5, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 217
    iget-boolean v5, v0, Lcom/ajmal/ajuone/NotesScreen;->showingReminders:Z

    if-eqz v5, :cond_1

    const-string v5, "What should I remind you about?"

    goto :goto_1

    :cond_1
    const-string v5, "Write a note"

    :goto_1
    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 218
    const v5, -0xa49787

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 219
    invoke-virtual {v4, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 220
    const/high16 v5, 0x41680000    # 14.5f

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextSize(F)V

    .line 221
    iget-object v5, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v5}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 222
    const/high16 v5, 0x41600000    # 14.0f

    iget-object v6, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v9, -0xeeeae2

    invoke-static {v9, v7, v5, v2, v6}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 223
    iget-object v5, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v5, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iget-object v11, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v11, v12}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    iget-object v13, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v13, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    iget-object v14, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v14, v12}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v4, v5, v11, v13, v14}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 224
    const v5, 0x24001

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setInputType(I)V

    .line 225
    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setMinLines(I)V

    .line 226
    const/4 v11, 0x5

    invoke-virtual {v4, v11}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 227
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-direct {v11, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 228
    iget-object v15, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v15, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 229
    invoke-virtual {v3, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    new-array v11, v2, [J

    const-wide/16 v15, 0x0

    const/4 v5, 0x0

    aput-wide v15, v11, v5

    .line 232
    nop

    .line 233
    iget-boolean v15, v0, Lcom/ajmal/ajuone/NotesScreen;->showingReminders:Z

    const v12, -0xb01c3f

    if-eqz v15, :cond_2

    .line 234
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v15

    .line 235
    const/16 v13, 0xc

    const/16 v14, 0x1e

    invoke-virtual {v15, v13, v14}, Ljava/util/Calendar;->add(II)V

    .line 236
    invoke-virtual {v15}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v13

    aput-wide v13, v11, v5

    .line 237
    iget-object v13, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    new-instance v14, Ljava/text/SimpleDateFormat;

    const-string v2, "h:mm a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-direct {v14, v2, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v15}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Remind me at "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v7, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    .line 238
    invoke-static {v7}, Lcom/ajmal/ajuone/Ui;->bodyMedium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    .line 237
    const/high16 v14, 0x41500000    # 13.0f

    invoke-static {v13, v2, v14, v12, v7}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    .line 239
    iget-object v7, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v13, 0x40000000    # 2.0f

    invoke-static {v7, v13}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v13, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v13, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v13, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v14, 0x40800000    # 4.0f

    invoke-static {v13, v14}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v2, v7, v6, v5, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 240
    nop

    .line 241
    new-instance v6, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda0;

    invoke-direct {v6, v0, v11, v2}, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda0;-><init>(Lcom/ajmal/ajuone/NotesScreen;[JLandroid/widget/TextView;)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 262
    :cond_2
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 263
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 264
    iget-object v6, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v6, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v5, v6, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 265
    iget-object v6, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string v7, "Cancel"

    invoke-static {v6}, Lcom/ajmal/ajuone/Ui;->bodyMedium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v13

    const/high16 v14, 0x41580000    # 13.5f

    invoke-static {v6, v7, v14, v10, v13}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    .line 266
    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 267
    iget-object v10, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v10, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    iget-object v13, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v15, 0x41300000    # 11.0f

    invoke-static {v13, v15}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    iget-object v7, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v7, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v14, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v14, v15}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v6, v10, v13, v7, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 268
    iget-object v7, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/4 v10, 0x1

    const v13, -0xe1d9cc

    invoke-static {v9, v13, v8, v10, v7}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    const v9, 0x3df5c28f    # 0.12f

    invoke-static {v12, v9}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v9

    invoke-static {v7, v9}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 269
    new-instance v7, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda1;

    invoke-direct {v7, v1}, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 270
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v7, v5, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    iget-object v6, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v7, -0xf9ece6

    invoke-static {v6}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v10

    const-string v13, "Save"

    const/high16 v14, 0x41580000    # 13.5f

    invoke-static {v6, v13, v14, v7, v10}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    .line 273
    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 274
    iget-object v7, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v7, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v10, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v10, v15}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    iget-object v13, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v13, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    iget-object v14, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v14, v15}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v6, v7, v10, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 275
    const v7, -0xdd2c12

    iget-object v10, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v12, v7, v8, v10}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    const v8, 0x3e99999a    # 0.3f

    const/4 v10, -0x1

    invoke-static {v10, v8}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v8

    invoke-static {v7, v8}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 276
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v5, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 277
    iget-object v8, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v8, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 278
    new-instance v8, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda2;

    invoke-direct {v8, v0, v4, v11, v1}, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda2;-><init>(Lcom/ajmal/ajuone/NotesScreen;Landroid/widget/EditText;[JLandroid/app/Dialog;)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 301
    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 302
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    .line 303
    if-eqz v2, :cond_3

    .line 304
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 305
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/view/Window;->addFlags(I)V

    .line 306
    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    .line 307
    const v5, 0x3f28f5c3    # 0.66f

    iput v5, v3, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 308
    invoke-virtual {v2, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 310
    :cond_3
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 311
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 312
    if-eqz v1, :cond_4

    .line 313
    iget-object v2, v0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-virtual {v2}, Lcom/ajmal/ajuone/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v3, 0x3f6b851f    # 0.92f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    const/4 v3, -0x2

    invoke-virtual {v1, v2, v3}, Landroid/view/Window;->setLayout(II)V

    .line 315
    :cond_4
    new-instance v1, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0, v4}, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda3;-><init>(Lcom/ajmal/ajuone/NotesScreen;Landroid/widget/EditText;)V

    const-wide/16 v2, 0xb4

    invoke-virtual {v4, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 320
    return-void
.end method

.method private card(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/LinearLayout;
    .locals 9

    .line 161
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 162
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 163
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 164
    iget-object v2, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v2, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {v4, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v6, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v6, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    iget-object v8, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v8, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v2, v4, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 165
    iget-object v2, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v4, -0xeeeae2

    const v5, -0xe1d9cc

    const/high16 v6, 0x41800000    # 16.0f

    const/4 v8, 0x1

    invoke-static {v4, v5, v6, v8, v2}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 166
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 167
    iget-object v4, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v4, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 168
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 171
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 172
    iget-object v4, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v6, -0xa49787

    if-eqz p3, :cond_0

    move p3, v6

    goto :goto_0

    :cond_0
    const p3, -0x161008

    :goto_0
    invoke-static {v4}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-static {v4, p1, v3, p3, v7}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 173
    iget-object p3, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {p3, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p3

    int-to-float p3, p3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p1, p3, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 174
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 175
    iget-object p1, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 p3, 0x41300000    # 11.0f

    invoke-static {p1}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-static {p1, p2, p3, v6, v4}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 176
    iget-object p2, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 p3, 0x40a00000    # 5.0f

    invoke-static {p2, p3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p1, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 177
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 178
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    return-object v0
.end method

.method private empty(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 154
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v1, -0xa49787

    invoke-static {v0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {v0, p1, v3, v1, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 155
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 156
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 157
    return-object p1
.end method

.method private isTomorrow(Ljava/util/Calendar;)Z
    .locals 2

    .line 323
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 324
    const/4 v1, 0x6

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method static synthetic lambda$addDialog$7(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 269
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private styleTab(Landroid/widget/TextView;Z)V
    .locals 5

    .line 100
    if-eqz p2, :cond_0

    const v0, -0xf9ece6

    goto :goto_0

    :cond_0
    const v0, -0x726450

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 101
    const v0, -0xb01c3f

    const/high16 v1, 0x41900000    # 18.0f

    if-eqz p2, :cond_1

    .line 102
    const p2, -0xdd2c12

    iget-object v2, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v0, p2, v1, v2}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    const/4 v0, -0x1

    const v1, 0x3e99999a    # 0.3f

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v0

    invoke-static {p2, v0}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    goto :goto_1

    .line 103
    :cond_1
    const/4 p2, 0x1

    iget-object v2, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v3, -0xeeeae2

    const v4, -0xe1d9cc

    invoke-static {v3, v4, v1, p2, v2}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    const v1, 0x3df5c28f    # 0.12f

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v0

    invoke-static {p2, v0}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 101
    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 104
    return-void
.end method

.method private switchTo(Z)V
    .locals 2

    .line 93
    iput-boolean p1, p0, Lcom/ajmal/ajuone/NotesScreen;->showingReminders:Z

    .line 94
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->tabNotes:Landroid/widget/TextView;

    xor-int/lit8 v1, p1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/ajmal/ajuone/NotesScreen;->styleTab(Landroid/widget/TextView;Z)V

    .line 95
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->tabReminders:Landroid/widget/TextView;

    invoke-direct {p0, v0, p1}, Lcom/ajmal/ajuone/NotesScreen;->styleTab(Landroid/widget/TextView;Z)V

    .line 96
    invoke-virtual {p0}, Lcom/ajmal/ajuone/NotesScreen;->refresh()V

    .line 97
    return-void
.end method

.method private tab(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    .line 86
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v1, -0x726450

    invoke-static {v0}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {v0, p1, v3, v1, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 87
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 88
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v4, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v4, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v4, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 89
    return-object p1
.end method

.method private trash()Landroid/widget/TextView;
    .locals 5

    .line 183
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v1, -0xa49787

    invoke-static {v0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const-string v3, "\u2715"

    const/high16 v4, 0x41700000    # 15.0f

    invoke-static {v0, v3, v4, v1, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 184
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 185
    const/high16 v1, 0x41880000    # 17.0f

    iget-object v2, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/4 v3, 0x0

    invoke-static {v3, v1, v2}, Lcom/ajmal/ajuone/Ui;->round(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const v2, -0x9495

    const v3, 0x3e4ccccd    # 0.2f

    invoke-static {v2, v3}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v2

    invoke-static {v1, v2}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 186
    return-object v0
.end method

.method private when(J)Ljava/lang/String;
    .locals 8

    .line 190
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    const-string p1, ""

    return-object p1

    .line 191
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long v2, p1, v2

    .line 192
    cmp-long v0, v2, v0

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 193
    :goto_0
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    .line 195
    const-wide/32 v3, 0xea60

    cmp-long v5, v1, v3

    if-gez v5, :cond_2

    const-string v1, "now"

    goto :goto_1

    .line 196
    :cond_2
    const-wide/32 v5, 0x36ee80

    cmp-long v7, v1, v5

    if-gez v7, :cond_3

    div-long/2addr v1, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " min"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 197
    :cond_3
    const-wide/32 v3, 0x5265c00

    cmp-long v7, v1, v3

    if-gez v7, :cond_4

    div-long/2addr v1, v5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " h"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 198
    :cond_4
    div-long/2addr v1, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 199
    :goto_1
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "d MMM, h:mm a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    .line 200
    new-instance p2, Ljava/lang/StringBuilder;

    if-eqz v0, :cond_5

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "in "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u00b7 "

    goto :goto_2

    :cond_5
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " ago \u00b7 "

    :goto_2
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public build()Landroid/view/View;
    .locals 14

    .line 43
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 44
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 45
    iget-object v2, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v2, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v4, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v6, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v6, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v6, 0x0

    invoke-virtual {v0, v2, v4, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 47
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 48
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 49
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 50
    iget-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v4, -0x161008

    invoke-static {v3}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    const-string v8, "Notes"

    const/high16 v9, 0x41b00000    # 22.0f

    invoke-static {v3, v8, v9, v4, v7}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 51
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v4, v6, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    iget-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v4, -0xf9ece6

    invoke-static {v3}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v11

    const-string v12, "+"

    invoke-static {v3, v12, v9, v4, v11}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 53
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 54
    const/high16 v4, 0x41a00000    # 20.0f

    iget-object v9, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const v11, -0xb01c3f

    const v12, -0xdd2c12

    invoke-static {v11, v12, v4, v9}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const v9, 0x3e99999a    # 0.3f

    const/4 v11, -0x1

    invoke-static {v11, v9}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v9

    invoke-static {v4, v9}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 55
    new-instance v4, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda4;-><init>(Lcom/ajmal/ajuone/NotesScreen;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v12, 0x42200000    # 40.0f

    invoke-static {v9, v12}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    iget-object v13, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v13, v12}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-direct {v4, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 60
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 61
    iget-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v3, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v4, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v6, v3, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 62
    invoke-direct {p0, v8}, Lcom/ajmal/ajuone/NotesScreen;->tab(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->tabNotes:Landroid/widget/TextView;

    .line 63
    const-string v3, "Reminders"

    invoke-direct {p0, v3}, Lcom/ajmal/ajuone/NotesScreen;->tab(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->tabReminders:Landroid/widget/TextView;

    .line 64
    iget-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->tabNotes:Landroid/widget/TextView;

    new-instance v4, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0}, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda5;-><init>(Lcom/ajmal/ajuone/NotesScreen;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    iget-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->tabReminders:Landroid/widget/TextView;

    new-instance v4, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0}, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda6;-><init>(Lcom/ajmal/ajuone/NotesScreen;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    iget-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->tabNotes:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 67
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 68
    iget-object v4, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v4, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 69
    iget-object v4, p0, Lcom/ajmal/ajuone/NotesScreen;->tabReminders:Landroid/widget/TextView;

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 73
    invoke-virtual {v2, v6}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 74
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->list:Landroid/widget/LinearLayout;

    .line 75
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 76
    iget-object v1, p0, Lcom/ajmal/ajuone/NotesScreen;->list:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {v3, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v6, v6, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 77
    iget-object v1, p0, Lcom/ajmal/ajuone/NotesScreen;->list:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v11, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    iput-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->root:Landroid/view/View;

    .line 81
    invoke-direct {p0, v6}, Lcom/ajmal/ajuone/NotesScreen;->switchTo(Z)V

    .line 82
    return-object v0
.end method

.method synthetic lambda$addDialog$5$com-ajmal-ajuone-NotesScreen([JLandroid/widget/TextView;Landroid/widget/TimePicker;II)V
    .locals 4

    .line 246
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p3

    .line 247
    const/16 v0, 0xb

    invoke-virtual {p3, v0, p4}, Ljava/util/Calendar;->set(II)V

    .line 248
    const/16 p4, 0xc

    invoke-virtual {p3, p4, p5}, Ljava/util/Calendar;->set(II)V

    .line 249
    const/16 p4, 0xd

    const/4 p5, 0x0

    invoke-virtual {p3, p4, p5}, Ljava/util/Calendar;->set(II)V

    .line 250
    invoke-virtual {p3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long p4, v0, v2

    if-gtz p4, :cond_0

    .line 251
    const/4 p4, 0x5

    const/4 v0, 0x1

    invoke-virtual {p3, p4, v0}, Ljava/util/Calendar;->add(II)V

    .line 253
    :cond_0
    invoke-virtual {p3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    aput-wide v0, p1, p5

    .line 254
    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string p4, "h:mm a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p5

    invoke-direct {p1, p4, p5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {p3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    .line 255
    invoke-direct {p0, p3}, Lcom/ajmal/ajuone/NotesScreen;->isTomorrow(Ljava/util/Calendar;)Z

    move-result p3

    if-eqz p3, :cond_1

    const-string p3, " tomorrow"

    goto :goto_0

    :cond_1
    const-string p3, ""

    :goto_0
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "Remind me at "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 254
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 256
    return-void
.end method

.method synthetic lambda$addDialog$6$com-ajmal-ajuone-NotesScreen([JLandroid/widget/TextView;Landroid/view/View;)V
    .locals 8

    .line 242
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 243
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p3

    .line 244
    const/4 v0, 0x0

    aget-wide v0, p1, v0

    invoke-virtual {p3, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 245
    new-instance v0, Landroid/app/TimePickerDialog;

    iget-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    new-instance v4, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda9;

    invoke-direct {v4, p0, p1, p2}, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda9;-><init>(Lcom/ajmal/ajuone/NotesScreen;[JLandroid/widget/TextView;)V

    .line 256
    const/16 p1, 0xb

    invoke-virtual {p3, p1}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/16 p1, 0xc

    invoke-virtual {p3, p1}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/4 v7, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    .line 257
    invoke-virtual {v0}, Landroid/app/TimePickerDialog;->show()V

    .line 258
    return-void
.end method

.method synthetic lambda$addDialog$8$com-ajmal-ajuone-NotesScreen(Landroid/widget/EditText;[JLandroid/app/Dialog;Landroid/view/View;)V
    .locals 4

    .line 279
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 280
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_0

    .line 281
    iget-object p1, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string p2, "Write something first"

    invoke-virtual {p1, p2}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 282
    return-void

    .line 284
    :cond_0
    iget-boolean p4, p0, Lcom/ajmal/ajuone/NotesScreen;->showingReminders:Z

    if-eqz p4, :cond_2

    .line 285
    const/4 p4, 0x0

    aget-wide v0, p2, p4

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-lez p2, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x1b7740

    add-long/2addr v0, v2

    .line 286
    :goto_0
    iget-object p2, p0, Lcom/ajmal/ajuone/NotesScreen;->notes:Lcom/ajmal/ajuone/NotesStore;

    invoke-virtual {p2, p1, v0, v1}, Lcom/ajmal/ajuone/NotesStore;->addReminder(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p2

    .line 287
    iget-object p4, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {p4}, Lcom/ajmal/ajuone/ReminderScheduler;->ensureChannel(Landroid/content/Context;)V

    .line 288
    iget-object p4, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string v2, "id"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p4, p2, p1, v0, v1}, Lcom/ajmal/ajuone/ReminderScheduler;->schedule(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    .line 289
    iget-object p1, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/MainActivity;->ensureNotificationPermission()V

    .line 290
    iget-object p1, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string p4, "h:mm a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {p2, p4, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance p4, Ljava/util/Date;

    invoke-direct {p4, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p2, p4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Reminder set for "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 291
    goto :goto_1

    .line 292
    :cond_2
    iget-object p2, p0, Lcom/ajmal/ajuone/NotesScreen;->notes:Lcom/ajmal/ajuone/NotesStore;

    invoke-virtual {p2, p1}, Lcom/ajmal/ajuone/NotesStore;->addNote(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 293
    iget-object p1, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string p2, "Note saved"

    invoke-virtual {p1, p2}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 295
    :goto_1
    invoke-virtual {p3}, Landroid/app/Dialog;->dismiss()V

    .line 296
    invoke-virtual {p0}, Lcom/ajmal/ajuone/NotesScreen;->refresh()V

    .line 297
    return-void
.end method

.method synthetic lambda$addDialog$9$com-ajmal-ajuone-NotesScreen(Landroid/widget/EditText;)V
    .locals 2

    .line 316
    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 317
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 318
    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 319
    :cond_0
    return-void
.end method

.method synthetic lambda$build$0$com-ajmal-ajuone-NotesScreen(Landroid/view/View;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/ajmal/ajuone/NotesScreen;->addDialog()V

    return-void
.end method

.method synthetic lambda$build$1$com-ajmal-ajuone-NotesScreen(Landroid/view/View;)V
    .locals 0

    .line 64
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/ajmal/ajuone/NotesScreen;->switchTo(Z)V

    return-void
.end method

.method synthetic lambda$build$2$com-ajmal-ajuone-NotesScreen(Landroid/view/View;)V
    .locals 0

    .line 65
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/ajmal/ajuone/NotesScreen;->switchTo(Z)V

    return-void
.end method

.method synthetic lambda$refresh$3$com-ajmal-ajuone-NotesScreen(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 2

    .line 123
    iget-object p2, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/ajmal/ajuone/ReminderScheduler;->cancel(Landroid/content/Context;Ljava/lang/String;)V

    .line 124
    iget-object p2, p0, Lcom/ajmal/ajuone/NotesScreen;->notes:Lcom/ajmal/ajuone/NotesStore;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/ajmal/ajuone/NotesStore;->deleteReminder(Ljava/lang/String;)V

    .line 125
    invoke-virtual {p0}, Lcom/ajmal/ajuone/NotesScreen;->refresh()V

    .line 126
    iget-object p1, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string p2, "Reminder removed"

    invoke-virtual {p1, p2}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 127
    return-void
.end method

.method synthetic lambda$refresh$4$com-ajmal-ajuone-NotesScreen(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 1

    .line 143
    iget-object p2, p0, Lcom/ajmal/ajuone/NotesScreen;->notes:Lcom/ajmal/ajuone/NotesStore;

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/ajmal/ajuone/NotesStore;->deleteNote(Ljava/lang/String;)V

    .line 144
    invoke-virtual {p0}, Lcom/ajmal/ajuone/NotesScreen;->refresh()V

    .line 145
    iget-object p1, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    const-string p2, "Note deleted"

    invoke-virtual {p1, p2}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 146
    return-void
.end method

.method public refresh()V
    .locals 12

    .line 107
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->list:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 108
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 109
    iget-boolean v0, p0, Lcom/ajmal/ajuone/NotesScreen;->showingReminders:Z

    const/4 v1, 0x0

    const-string v2, "text"

    const/4 v3, 0x1

    const/high16 v4, 0x42080000    # 34.0f

    if-eqz v0, :cond_6

    .line 110
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->notes:Lcom/ajmal/ajuone/NotesStore;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/NotesStore;->reminders()Lorg/json/JSONArray;

    move-result-object v0

    .line 111
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-nez v5, :cond_1

    .line 112
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->list:Landroid/widget/LinearLayout;

    const-string v1, "No reminders yet. Tap + to add one."

    invoke-direct {p0, v1}, Lcom/ajmal/ajuone/NotesScreen;->empty(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    return-void

    .line 115
    :cond_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    sub-int/2addr v5, v3

    :goto_0
    if-ltz v5, :cond_5

    .line 116
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 117
    if-nez v6, :cond_2

    goto :goto_3

    .line 118
    :cond_2
    const-string v7, "at"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    .line 119
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    cmp-long v9, v7, v9

    if-gez v9, :cond_3

    move v9, v3

    goto :goto_1

    :cond_3
    move v9, v1

    .line 120
    :goto_1
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v9, :cond_4

    const-string v11, "was due "

    goto :goto_2

    :cond_4
    const-string v11, "at "

    :goto_2
    invoke-direct {p0, v7, v8}, Lcom/ajmal/ajuone/NotesScreen;->when(J)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v10, v7, v9}, Lcom/ajmal/ajuone/NotesScreen;->card(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 121
    invoke-direct {p0}, Lcom/ajmal/ajuone/NotesScreen;->trash()Landroid/widget/TextView;

    move-result-object v8

    .line 122
    new-instance v9, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda7;

    invoke-direct {v9, p0, v6}, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda7;-><init>(Lcom/ajmal/ajuone/NotesScreen;Lorg/json/JSONObject;)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v9, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    iget-object v10, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v10, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    iget-object v6, p0, Lcom/ajmal/ajuone/NotesScreen;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 115
    :goto_3
    add-int/lit8 v5, v5, -0x1

    goto :goto_0

    .line 131
    :cond_5
    goto :goto_6

    .line 132
    :cond_6
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->notes:Lcom/ajmal/ajuone/NotesStore;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/NotesStore;->notes()Lorg/json/JSONArray;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-nez v5, :cond_7

    .line 134
    iget-object v0, p0, Lcom/ajmal/ajuone/NotesScreen;->list:Landroid/widget/LinearLayout;

    const-string v1, "No notes yet. Tap + to write one."

    invoke-direct {p0, v1}, Lcom/ajmal/ajuone/NotesScreen;->empty(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    return-void

    .line 137
    :cond_7
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    sub-int/2addr v5, v3

    :goto_4
    if-ltz v5, :cond_9

    .line 138
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 139
    if-nez v3, :cond_8

    goto :goto_5

    .line 140
    :cond_8
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "ts"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-direct {p0, v7, v8}, Lcom/ajmal/ajuone/NotesScreen;->when(J)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v6, v7, v1}, Lcom/ajmal/ajuone/NotesScreen;->card(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 141
    invoke-direct {p0}, Lcom/ajmal/ajuone/NotesScreen;->trash()Landroid/widget/TextView;

    move-result-object v7

    .line 142
    new-instance v8, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda8;

    invoke-direct {v8, p0, v3}, Lcom/ajmal/ajuone/NotesScreen$$ExternalSyntheticLambda8;-><init>(Lcom/ajmal/ajuone/NotesScreen;Lorg/json/JSONObject;)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v8, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    iget-object v9, p0, Lcom/ajmal/ajuone/NotesScreen;->act:Lcom/ajmal/ajuone/MainActivity;

    invoke-static {v9, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v3, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    iget-object v3, p0, Lcom/ajmal/ajuone/NotesScreen;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    :goto_5
    add-int/lit8 v5, v5, -0x1

    goto :goto_4

    .line 151
    :cond_9
    :goto_6
    return-void
.end method
