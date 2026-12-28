.class public Lcom/ajmal/ajuone/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Lcom/ajmal/ajuone/SpeechHelper$Listener;


# static fields
.field private static final MATCH:I = -0x1

.field private static final REQ_DEVICE:I = 0x2a

.field private static final REQ_MIC:I = 0x29

.field private static final WRAP:I = -0x2


# instance fields
.field private api:Lcom/ajmal/ajuone/ApiClient;

.field private baseField:Landroid/widget/EditText;

.field private briefScreen:Lcom/ajmal/ajuone/BriefScreen;

.field private briefView:Landroid/view/View;

.field private bubbleMax:I

.field private busy:Z

.field private cancelled:Z

.field private chatScreen:Landroid/widget/LinearLayout;

.field private contentArea:Landroid/widget/FrameLayout;

.field private contentColumn:Landroid/widget/LinearLayout;

.field private currentTab:I

.field private emptyState:Landroid/view/View;

.field private historyPanel:Landroid/view/View;

.field private input:Landroid/widget/EditText;

.field private keyField:Landroid/widget/EditText;

.field private langChip:Landroid/widget/TextView;

.field private listening:Z

.field private messageList:Landroid/widget/LinearLayout;

.field private micButton:Landroid/view/View;

.field private micIcon:Lcom/ajmal/ajuone/IconView;

.field private modeChip:Landroid/widget/TextView;

.field private nav:Landroid/widget/LinearLayout;

.field private final navIcons:[Lcom/ajmal/ajuone/IconView;

.field private final navItems:[Landroid/widget/LinearLayout;

.field private final navLabels:[Landroid/widget/TextView;

.field private notesScreen:Lcom/ajmal/ajuone/NotesScreen;

.field private notesStore:Lcom/ajmal/ajuone/NotesStore;

.field private notesView:Landroid/view/View;

.field private pendingCommand:Lcom/ajmal/ajuone/DeviceActions$Command;

.field private pendingCommandText:Ljava/lang/String;

.field private pendingUpdate:Lcom/ajmal/ajuone/UpdateManager$Info;

.field private pendingUserText:Ljava/lang/String;

.field private root:Landroid/widget/FrameLayout;

.field private screensHost:Landroid/widget/FrameLayout;

.field private scroll:Landroid/widget/ScrollView;

.field private sendButton:Landroid/view/View;

.field private sendIcon:Lcom/ajmal/ajuone/IconView;

.field private settingsPanel:Landroid/view/View;

.field private speech:Lcom/ajmal/ajuone/SpeechHelper;

.field private splash:Landroid/view/View;

.field private statusText:Landroid/widget/TextView;

.field private store:Lcom/ajmal/ajuone/Store;

.field private streamingBuf:Ljava/lang/StringBuilder;

.field private streamingView:Landroid/widget/TextView;

.field private studioScreen:Lcom/ajmal/ajuone/StudioScreen;

.field private studioView:Landroid/view/View;

.field private testResult:Landroid/widget/TextView;

.field private typingRow:Landroid/view/View;

.field private updatePill:Landroid/widget/TextView;

.field private updateResult:Landroid/widget/TextView;

.field private versionLine:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$8YTiw4TkVibfqdmlyA1K6WnQeB8(Lcom/ajmal/ajuone/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->closeSettings()V

    return-void
.end method

.method public static synthetic $r8$lambda$zcxV1m4WJuyZAcKIHC2USd_5eIQ(Lcom/ajmal/ajuone/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->closeHistory()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetbusy(Lcom/ajmal/ajuone/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ajmal/ajuone/MainActivity;->busy:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcancelled(Lcom/ajmal/ajuone/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ajmal/ajuone/MainActivity;->cancelled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsendButton(Lcom/ajmal/ajuone/MainActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/MainActivity;->sendButton:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetspeech(Lcom/ajmal/ajuone/MainActivity;)Lcom/ajmal/ajuone/SpeechHelper;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstore(Lcom/ajmal/ajuone/MainActivity;)Lcom/ajmal/ajuone/Store;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstreamingBuf(Lcom/ajmal/ajuone/MainActivity;)Ljava/lang/StringBuilder;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/MainActivity;->streamingBuf:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstreamingView(Lcom/ajmal/ajuone/MainActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/ajmal/ajuone/MainActivity;->streamingView:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputstreamingBuf(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/StringBuilder;)V
    .locals 0

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->streamingBuf:Ljava/lang/StringBuilder;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputstreamingView(Lcom/ajmal/ajuone/MainActivity;Landroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->streamingView:Landroid/widget/TextView;

    return-void
.end method

.method static bridge synthetic -$$Nest$maddBubble(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mfinishReply(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ajmal/ajuone/MainActivity;->finishReply(Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefusalLine(Lcom/ajmal/ajuone/MainActivity;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->refusalLine()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mremoveTyping(Lcom/ajmal/ajuone/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->removeTyping()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mretryWithLookup(Lcom/ajmal/ajuone/MainActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->retryWithLookup(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mscrollToBottom(Lcom/ajmal/ajuone/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->scrollToBottom()V

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 46
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 82
    const-string v0, ""

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->pendingUserText:Ljava/lang/String;

    .line 92
    const/4 v1, 0x4

    new-array v2, v1, [Landroid/widget/LinearLayout;

    iput-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->navItems:[Landroid/widget/LinearLayout;

    .line 93
    new-array v2, v1, [Lcom/ajmal/ajuone/IconView;

    iput-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->navIcons:[Lcom/ajmal/ajuone/IconView;

    .line 94
    new-array v1, v1, [Landroid/widget/TextView;

    iput-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->navLabels:[Landroid/widget/TextView;

    .line 106
    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->pendingCommandText:Ljava/lang/String;

    return-void
.end method

.method private actionChip(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 4

    .line 1763
    if-eqz p2, :cond_0

    const v0, -0xf9ece6

    goto :goto_0

    :cond_0
    const v0, -0x161008

    :goto_0
    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1764
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1765
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1766
    const v0, -0xb01c3f

    const/high16 v1, 0x41800000    # 16.0f

    if-eqz p2, :cond_1

    .line 1767
    const p2, -0xdd2c12

    invoke-static {v0, p2, v1, p0}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    const/4 v0, -0x1

    const v1, 0x3e99999a    # 0.3f

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v0

    invoke-static {p2, v0}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    goto :goto_1

    .line 1768
    :cond_1
    const p2, -0xe1d9cc

    const/4 v2, 0x1

    const v3, -0xe9e4da

    invoke-static {v3, p2, v1, v2, p0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    const v1, 0x3df5c28f    # 0.12f

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v0

    invoke-static {p2, v0}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 1766
    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1769
    return-object p1
.end method

.method private addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;
    .locals 16

    .line 389
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Lcom/ajmal/ajuone/MainActivity;->emptyState:Landroid/view/View;

    if-eqz v2, :cond_0

    .line 390
    iget-object v3, v0, Lcom/ajmal/ajuone/MainActivity;->messageList:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 391
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/ajmal/ajuone/MainActivity;->emptyState:Landroid/view/View;

    .line 393
    :cond_0
    const-string v2, "u"

    move-object/from16 v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 395
    const/4 v3, 0x1

    xor-int/2addr v2, v3

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 396
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 397
    if-eqz v2, :cond_1

    const v6, 0x800033

    goto :goto_0

    :cond_1
    const v6, 0x800035

    :goto_0
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 399
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 400
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 401
    if-eqz v2, :cond_2

    const v7, 0x800003

    goto :goto_1

    :cond_2
    const v7, 0x800005

    :goto_1
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 403
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 404
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 406
    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 407
    const/high16 v9, 0x40400000    # 3.0f

    invoke-static {v0, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v7, v10, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 408
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 409
    iget v10, v0, Lcom/ajmal/ajuone/MainActivity;->bubbleMax:I

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 410
    invoke-static {v0, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v12, 0x41300000    # 11.0f

    invoke-static {v0, v12}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v12}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v7, v10, v13, v8, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 411
    const v8, -0xb01c3f

    const v10, -0xf9ece6

    const/high16 v13, 0x41900000    # 18.0f

    if-eqz p6, :cond_3

    .line 412
    const/16 v14, -0x2627

    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 413
    const v14, 0x3dcccccd    # 0.1f

    const v15, -0x9495

    invoke-static {v15, v14}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v14

    const v11, 0x3eb33333    # 0.35f

    invoke-static {v15, v11}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v11

    invoke-static {v14, v11, v13, v3, v0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 414
    :cond_3
    if-eqz v2, :cond_4

    .line 415
    const v11, -0x161008

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 416
    const v11, -0xeeeae2

    const v14, -0xe1d9cc

    invoke-static {v11, v14, v13, v3, v0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 418
    :cond_4
    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 419
    const v3, -0xdd2c12

    invoke-static {v8, v3, v13, v0}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 421
    :goto_2
    nop

    .line 422
    new-instance v3, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v3, v0, v1}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 426
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 428
    move-wide/from16 v13, p3

    invoke-direct {v0, v13, v14}, Lcom/ajmal/ajuone/MainActivity;->timeOf(J)Ljava/lang/String;

    move-result-object v1

    const v3, -0xa49787

    const v11, 0x3f666666    # 0.9f

    invoke-static {v3, v11}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v3

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v11

    const/high16 v13, 0x41200000    # 10.0f

    invoke-static {v0, v1, v13, v3, v11}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 429
    const/high16 v3, 0x40800000    # 4.0f

    if-eqz v2, :cond_5

    invoke-static {v0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    goto :goto_3

    :cond_5
    move v11, v5

    :goto_3
    invoke-static {v0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    if-eqz v2, :cond_6

    move v3, v5

    goto :goto_4

    :cond_6
    invoke-static {v0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    :goto_4
    invoke-virtual {v1, v11, v13, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 430
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 432
    if-eqz v2, :cond_7

    .line 433
    const-string v1, "A"

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-static {v0, v1, v12, v10, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 434
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 435
    const v2, -0x74a30a

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {v8, v2, v3, v0}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 436
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-static {v0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 437
    invoke-static {v0, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v8, 0x41100000    # 9.0f

    invoke-static {v0, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v2, v5, v3, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 438
    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 440
    :cond_7
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 442
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 443
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 444
    iget-object v2, v0, Lcom/ajmal/ajuone/MainActivity;->messageList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    if-eqz p5, :cond_8

    .line 447
    const/4 v1, 0x0

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 448
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 449
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x118

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 450
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 452
    :cond_8
    invoke-direct/range {p0 .. p0}, Lcom/ajmal/ajuone/MainActivity;->scrollToBottom()V

    .line 453
    return-object v7
.end method

.method private buildApiMessages(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 14

    .line 598
    const-string v0, "content"

    const-string v1, "role"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 600
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 601
    const-string v4, "system"

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 602
    const-string v4, "ml"

    iget-object v5, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v5}, Lcom/ajmal/ajuone/Store;->replyLang()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "You are Aju One, a private assistant running on Ajmal\'s Android phone through his own API. Always answer in Malayalam, in 1-4 short sentences, plain text without markdown headings. Keep names, numbers and technical words readable. Never claim to have done something on the phone or online. If you are not sure, say so plainly in Malayalam."

    goto :goto_0

    :cond_0
    const-string v4, "You are Aju One, a private assistant running on Ajmal\'s Android phone through his own API. Answer in 1-4 short sentences unless more detail is asked. Use plain text, no markdown headings. Reply in Malayalam when the user writes or speaks Malayalam or Manglish, or when asked to answer in Malayalam; otherwise answer in English. Never claim to have done something on the phone, on the internet or in an account. If you are not sure, say so plainly."

    :goto_0
    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 603
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 605
    iget-object v3, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v3}, Lcom/ajmal/ajuone/Store;->current()Lorg/json/JSONObject;

    move-result-object v3

    .line 606
    iget-object v4, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v4, v3}, Lcom/ajmal/ajuone/Store;->messages(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v3

    .line 607
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    .line 608
    if-lez v4, :cond_1

    add-int/lit8 v5, v4, -0x1

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    .line 609
    :goto_1
    const-string v6, "t"

    const-string v7, "r"

    const-string v8, "u"

    if-eqz v5, :cond_2

    :try_start_1
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 610
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 611
    add-int/lit8 v4, v4, -0x1

    .line 613
    :cond_2
    add-int/lit8 v5, v4, -0x28

    const/4 v9, 0x0

    invoke-static {v9, v5}, Ljava/lang/Math;->max(II)I

    move-result v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 614
    nop

    :goto_2
    const-string v10, "user"

    if-ge v5, v4, :cond_7

    .line 615
    :try_start_2
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 616
    if-nez v11, :cond_3

    goto :goto_4

    .line 617
    :cond_3
    const-string v12, "e"

    invoke-virtual {v11, v12, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    const/4 v13, 0x1

    if-ne v12, v13, :cond_4

    goto :goto_4

    .line 618
    :cond_4
    const-string v12, ""

    invoke-virtual {v11, v6, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 619
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_5

    goto :goto_4

    .line 620
    :cond_5
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 621
    invoke-virtual {v11, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    goto :goto_3

    :cond_6
    const-string v10, "assistant"

    :goto_3
    invoke-virtual {v13, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 622
    invoke-virtual {v13, v0, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 623
    invoke-virtual {v2, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 614
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 625
    :cond_7
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 626
    invoke-virtual {v3, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 627
    invoke-virtual {v3, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 628
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 630
    goto :goto_5

    .line 629
    :catch_0
    move-exception p1

    .line 631
    :goto_5
    return-object v2
.end method

.method private buildChat()V
    .locals 16

    .line 146
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->chatScreen:Landroid/widget/LinearLayout;

    .line 147
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 148
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->chatScreen:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 149
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->contentArea:Landroid/widget/FrameLayout;

    iget-object v4, v0, Lcom/ajmal/ajuone/MainActivity;->chatScreen:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 153
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 154
    const/16 v4, 0x10

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 155
    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {v0, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v0, v11}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v1, v5, v8, v10, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 156
    iget-object v5, v0, Lcom/ajmal/ajuone/MainActivity;->chatScreen:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v8, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 159
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 160
    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v8

    const-string v12, "Aju One"

    const/high16 v13, 0x41a80000    # 21.0f

    const v14, -0x161008

    invoke-static {v0, v12, v13, v14, v8}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v8

    .line 161
    const v12, 0x3c23d70a    # 0.01f

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 162
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->bodyMedium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v8

    const-string v12, "starting"

    const/high16 v15, 0x41380000    # 11.5f

    const v13, -0xa49787

    invoke-static {v0, v12, v15, v13, v8}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lcom/ajmal/ajuone/MainActivity;->statusText:Landroid/widget/TextView;

    .line 164
    const/high16 v12, 0x40000000    # 2.0f

    invoke-static {v0, v12}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v8, v3, v15, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 165
    iget-object v8, v0, Lcom/ajmal/ajuone/MainActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 166
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v8, v3, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    new-instance v5, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v5, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda29;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    const/4 v8, 0x5

    const v12, -0x726450

    invoke-direct {v0, v8, v12, v5}, Lcom/ajmal/ajuone/MainActivity;->iconButton(IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    new-instance v5, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v5, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda30;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    const/4 v11, 0x4

    invoke-direct {v0, v11, v12, v5}, Lcom/ajmal/ajuone/MainActivity;->iconButton(IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    new-instance v5, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {v5, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda31;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    const/4 v11, 0x3

    invoke-direct {v0, v11, v12, v5}, Lcom/ajmal/ajuone/MainActivity;->iconButton(IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->scroll:Landroid/widget/ScrollView;

    .line 174
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 175
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 176
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->scroll:Landroid/widget/ScrollView;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v1, v3, v3, v3, v11}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 177
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->messageList:Landroid/widget/LinearLayout;

    .line 178
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 179
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->messageList:Landroid/widget/LinearLayout;

    const/high16 v11, 0x41800000    # 16.0f

    invoke-static {v0, v11}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v0, v12}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v8, 0x41800000    # 16.0f

    invoke-static {v0, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v12}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v1, v11, v9, v8, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 180
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v8, v0, Lcom/ajmal/ajuone/MainActivity;->messageList:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->chatScreen:Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/ajmal/ajuone/MainActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v6, v3, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 185
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 186
    invoke-static {v0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-static {v0, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v1, v8, v11, v14, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 187
    iget-object v7, v0, Lcom/ajmal/ajuone/MainActivity;->chatScreen:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 190
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 191
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 192
    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v12}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v7, v4, v3, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 193
    invoke-direct/range {p0 .. p0}, Lcom/ajmal/ajuone/MainActivity;->modeLabel()Ljava/lang/String;

    move-result-object v4

    const v8, -0xb01c3f

    invoke-direct {v0, v4, v8}, Lcom/ajmal/ajuone/MainActivity;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/ajmal/ajuone/MainActivity;->modeChip:Landroid/widget/TextView;

    .line 194
    new-instance v11, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda32;

    invoke-direct {v11, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda32;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 202
    iget-object v4, v0, Lcom/ajmal/ajuone/MainActivity;->modeChip:Landroid/widget/TextView;

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 203
    iget-object v4, v0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v4}, Lcom/ajmal/ajuone/Store;->lang()Ljava/lang/String;

    move-result-object v4

    const-string v11, "ml"

    invoke-virtual {v4, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "ML"

    goto :goto_0

    :cond_0
    const-string v4, "EN"

    :goto_0
    const v11, -0x74a30a

    invoke-direct {v0, v4, v11}, Lcom/ajmal/ajuone/MainActivity;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/ajmal/ajuone/MainActivity;->langChip:Landroid/widget/TextView;

    .line 204
    new-instance v11, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda33;

    invoke-direct {v11, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda33;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 210
    iget-object v4, v0, Lcom/ajmal/ajuone/MainActivity;->langChip:Landroid/widget/TextView;

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 212
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v3, v2, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    const/high16 v4, 0x41280000    # 10.5f

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v11

    const-string v12, "hold to copy a reply"

    invoke-static {v0, v12, v4, v13, v11}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 214
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 215
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 218
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 219
    const/16 v7, 0x50

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 220
    invoke-static {v0, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v7, v11, v12, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 221
    const v5, -0xe1d9cc

    const/high16 v7, 0x41d00000    # 26.0f

    const v11, -0xeeeae2

    invoke-static {v11, v5, v7, v2, v0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 222
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    .line 225
    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 226
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    const-string v5, "Ask anything"

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 227
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1, v13}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 228
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    const v5, -0x161008

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 229
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    const/high16 v5, 0x41700000    # 15.0f

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setTextSize(F)V

    .line 230
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 231
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    const v5, 0x2c001

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setInputType(I)V

    .line 233
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    const/4 v5, 0x5

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 234
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMinLines(I)V

    .line 235
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v1, v5, v11, v9, v7}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 236
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    const/4 v5, 0x4

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 237
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 238
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    new-instance v5, Lcom/ajmal/ajuone/MainActivity$1;

    invoke-direct {v5, v0}, Lcom/ajmal/ajuone/MainActivity$1;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 254
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    new-instance v5, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda34;

    invoke-direct {v5, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda34;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 263
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 265
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->micButton:Landroid/view/View;

    .line 266
    new-instance v1, Lcom/ajmal/ajuone/IconView;

    const/4 v5, 0x2

    const v7, -0x726450

    invoke-direct {v1, v0, v5, v7}, Lcom/ajmal/ajuone/IconView;-><init>(Landroid/content/Context;II)V

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->micIcon:Lcom/ajmal/ajuone/IconView;

    .line 267
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    const/16 v10, 0x11

    invoke-direct {v1, v7, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 268
    iget-object v7, v0, Lcom/ajmal/ajuone/MainActivity;->micButton:Landroid/view/View;

    check-cast v7, Landroid/widget/FrameLayout;

    iget-object v9, v0, Lcom/ajmal/ajuone/MainActivity;->micIcon:Lcom/ajmal/ajuone/IconView;

    invoke-virtual {v7, v9, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->micButton:Landroid/view/View;

    const v7, 0x3d75c28f    # 0.06f

    const v9, -0x726450

    invoke-static {v9, v7}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v7

    invoke-direct {v0, v7}, Lcom/ajmal/ajuone/MainActivity;->circle(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    const v9, 0x3e3851ec    # 0.18f

    invoke-static {v8, v9}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v9

    invoke-static {v7, v9}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 270
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->micButton:Landroid/view/View;

    new-instance v7, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda35;

    invoke-direct {v7, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda35;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v1, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42280000    # 42.0f

    invoke-static {v0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v1, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 272
    const/high16 v9, 0x40000000    # 2.0f

    invoke-static {v0, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v1, v3, v3, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 273
    iget-object v3, v0, Lcom/ajmal/ajuone/MainActivity;->micButton:Landroid/view/View;

    invoke-virtual {v4, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->sendButton:Landroid/view/View;

    .line 276
    new-instance v1, Lcom/ajmal/ajuone/IconView;

    const v3, -0xf9ece6

    invoke-direct {v1, v0, v2, v3}, Lcom/ajmal/ajuone/IconView;-><init>(Landroid/content/Context;II)V

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->sendIcon:Lcom/ajmal/ajuone/IconView;

    .line 277
    iget-object v2, v0, Lcom/ajmal/ajuone/MainActivity;->sendButton:Landroid/view/View;

    check-cast v2, Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    const/16 v10, 0x11

    invoke-direct {v3, v9, v5, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->sendButton:Landroid/view/View;

    const v2, -0xdd2c12

    const/high16 v3, 0x41a80000    # 21.0f

    invoke-static {v8, v2, v3, v0}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const v3, 0x3eb33333    # 0.35f

    invoke-static {v6, v3}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v3

    invoke-static {v2, v3}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 279
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->sendButton:Landroid/view/View;

    new-instance v2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda36;

    invoke-direct {v2, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda36;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 283
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->sendButton:Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 284
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->sendButton:Landroid/view/View;

    const v2, 0x3ee66666    # 0.45f

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 285
    return-void
.end method

.method private buildHistory()V
    .locals 10

    .line 998
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 999
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1000
    const v2, -0xf8f7f4

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1001
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1002
    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1003
    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->historyPanel:Landroid/view/View;

    .line 1004
    new-instance v2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v2, p0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda26;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    const-string v3, "Chats"

    invoke-direct {p0, v3, v2}, Lcom/ajmal/ajuone/MainActivity;->panelHeader(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1005
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1006
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1007
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1008
    const/16 v7, 0x3e9

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setId(I)V

    .line 1009
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1010
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {p0, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v9, 0x41c00000    # 24.0f

    invoke-static {p0, v9}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v6, v7, v8, v1, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1011
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1012
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1013
    return-void
.end method

.method private buildNav()V
    .locals 9

    .line 1513
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1514
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1515
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1516
    const v3, -0xe1d9cc

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1517
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1518
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->nav:Landroid/widget/LinearLayout;

    .line 1519
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1520
    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->nav:Landroid/widget/LinearLayout;

    const v4, -0xf5f2ec

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1521
    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->nav:Landroid/widget/LinearLayout;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {p0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {p0, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v2, v6, v7, v4, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1522
    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->nav:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1523
    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->contentColumn:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1525
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->nav:Landroid/widget/LinearLayout;

    const/16 v2, 0xd

    const-string v4, "Chat"

    invoke-direct {p0, v2, v4, v3}, Lcom/ajmal/ajuone/MainActivity;->navItem(ILjava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1526
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->nav:Landroid/widget/LinearLayout;

    const/16 v2, 0xe

    const-string v3, "Brief"

    invoke-direct {p0, v2, v3, v1}, Lcom/ajmal/ajuone/MainActivity;->navItem(ILjava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1527
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->nav:Landroid/widget/LinearLayout;

    const-string v1, "Studio"

    const/4 v2, 0x2

    const/16 v3, 0xf

    invoke-direct {p0, v3, v1, v2}, Lcom/ajmal/ajuone/MainActivity;->navItem(ILjava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1528
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->nav:Landroid/widget/LinearLayout;

    const-string v1, "Notes"

    const/4 v2, 0x3

    const/16 v3, 0x10

    invoke-direct {p0, v3, v1, v2}, Lcom/ajmal/ajuone/MainActivity;->navItem(ILjava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1529
    return-void
.end method

.method private buildScreens()V
    .locals 7

    .line 1481
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->screensHost:Landroid/widget/FrameLayout;

    .line 1482
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->contentArea:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1484
    new-instance v0, Lcom/ajmal/ajuone/BriefScreen;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-direct {v0, p0, v1}, Lcom/ajmal/ajuone/BriefScreen;-><init>(Lcom/ajmal/ajuone/MainActivity;Lcom/ajmal/ajuone/Store;)V

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->briefScreen:Lcom/ajmal/ajuone/BriefScreen;

    .line 1485
    invoke-virtual {v0}, Lcom/ajmal/ajuone/BriefScreen;->build()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->briefView:Landroid/view/View;

    .line 1486
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1487
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->screensHost:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->briefView:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1489
    new-instance v0, Lcom/ajmal/ajuone/StudioScreen;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-direct {v0, p0, v2}, Lcom/ajmal/ajuone/StudioScreen;-><init>(Lcom/ajmal/ajuone/MainActivity;Lcom/ajmal/ajuone/Store;)V

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->studioScreen:Lcom/ajmal/ajuone/StudioScreen;

    .line 1490
    invoke-virtual {v0}, Lcom/ajmal/ajuone/StudioScreen;->build()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->studioView:Landroid/view/View;

    .line 1491
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1492
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->screensHost:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->studioView:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1494
    new-instance v0, Lcom/ajmal/ajuone/NotesScreen;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->notesStore:Lcom/ajmal/ajuone/NotesStore;

    invoke-direct {v0, p0, v2}, Lcom/ajmal/ajuone/NotesScreen;-><init>(Lcom/ajmal/ajuone/MainActivity;Lcom/ajmal/ajuone/NotesStore;)V

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->notesScreen:Lcom/ajmal/ajuone/NotesScreen;

    .line 1495
    invoke-virtual {v0}, Lcom/ajmal/ajuone/NotesScreen;->build()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->notesView:Landroid/view/View;

    .line 1496
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1497
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->screensHost:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->notesView:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1499
    const v0, -0xf9ece6

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const-string v4, ""

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {p0, v4, v5, v0, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->updatePill:Landroid/widget/TextView;

    .line 1500
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1501
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->updatePill:Landroid/widget/TextView;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41100000    # 9.0f

    invoke-static {p0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v4, v6, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1502
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->updatePill:Landroid/widget/TextView;

    const v2, -0xdd2c12

    const/high16 v4, 0x41a00000    # 20.0f

    const v5, -0xb01c3f

    invoke-static {v5, v2, v4, p0}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const v4, 0x3e99999a    # 0.3f

    invoke-static {v3, v4}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v3

    invoke-static {v2, v3}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1503
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->updatePill:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1504
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->updatePill:Landroid/widget/TextView;

    new-instance v1, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1507
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    const/16 v2, 0x51

    invoke-direct {v0, v1, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1508
    const/high16 v1, 0x42d80000    # 108.0f

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1509
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->contentArea:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->updatePill:Landroid/widget/TextView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1510
    return-void
.end method

.method private buildSettings()V
    .locals 16

    .line 736
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 737
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 738
    const v3, -0xf8f7f4

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 739
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 740
    iget-object v3, v0, Lcom/ajmal/ajuone/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 741
    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->settingsPanel:Landroid/view/View;

    .line 743
    new-instance v3, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda38;

    invoke-direct {v3, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda38;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    const-string v4, "Settings"

    invoke-direct {v0, v4, v3}, Lcom/ajmal/ajuone/MainActivity;->panelHeader(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 745
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 746
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 747
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 748
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 749
    const/high16 v8, 0x41a00000    # 20.0f

    invoke-static {v0, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v0, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v11, 0x41e00000    # 28.0f

    invoke-static {v0, v11}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v7, v9, v10, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 750
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 751
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 753
    const-string v1, "CONNECTION"

    invoke-direct {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 754
    const-string v1, "Base URL"

    invoke-direct {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->fieldLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 755
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/Store;->baseUrl()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x10

    invoke-direct {v0, v1, v3, v4}, Lcom/ajmal/ajuone/MainActivity;->field(Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->baseField:Landroid/widget/EditText;

    .line 756
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 757
    const-string v1, "Device key"

    invoke-direct {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->fieldLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 758
    const/16 v1, 0x81

    const-string v8, ""

    invoke-direct {v0, v8, v1, v2}, Lcom/ajmal/ajuone/MainActivity;->field(Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->keyField:Landroid/widget/EditText;

    .line 759
    iget-object v10, v0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v10}, Lcom/ajmal/ajuone/Store;->hasKey()Z

    move-result v10

    if-eqz v10, :cond_0

    const-string v10, "Saved key in use. Paste a new key to replace"

    goto :goto_0

    :cond_0
    const-string v10, "Paste your device key"

    :goto_0
    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 760
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->keyField:Landroid/widget/EditText;

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 762
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 763
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 764
    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v0, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v1, v4, v11, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 765
    const-string v11, "Save"

    const v12, -0xb01c3f

    invoke-direct {v0, v11, v12}, Lcom/ajmal/ajuone/MainActivity;->primaryButton(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v11

    .line 766
    new-instance v12, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda39;

    invoke-direct {v12, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda39;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 767
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 768
    const-string v11, "Test connection"

    invoke-direct {v0, v11}, Lcom/ajmal/ajuone/MainActivity;->outlineButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    .line 769
    new-instance v12, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda40;

    invoke-direct {v12, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda40;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 770
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 771
    const/high16 v13, 0x41200000    # 10.0f

    invoke-static {v0, v13}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 772
    invoke-virtual {v1, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 773
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 775
    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    const/high16 v11, 0x41480000    # 12.5f

    const v12, -0x726450

    invoke-static {v0, v8, v11, v12, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->testResult:Landroid/widget/TextView;

    .line 776
    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v0, v14}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v1, v4, v15, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 777
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->testResult:Landroid/widget/TextView;

    const/high16 v15, 0x40000000    # 2.0f

    invoke-static {v0, v15}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    int-to-float v15, v15

    invoke-virtual {v1, v15, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 778
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->testResult:Landroid/widget/TextView;

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 780
    const-string v1, "VOICE"

    invoke-direct {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 781
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 782
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 783
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 784
    const-string v15, "Speak replies aloud"

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v13

    const v11, -0x161008

    invoke-static {v0, v15, v10, v11, v13}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v13

    .line 785
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 786
    iget-object v13, v0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v13}, Lcom/ajmal/ajuone/Store;->voiceOn()Z

    move-result v13

    if-eqz v13, :cond_1

    const-string v13, "On"

    goto :goto_1

    :cond_1
    const-string v13, "Off"

    :goto_1
    iget-object v15, v0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v15}, Lcom/ajmal/ajuone/Store;->voiceOn()Z

    move-result v15

    if-eqz v15, :cond_2

    const v15, -0xf9ece6

    goto :goto_2

    :cond_2
    move v15, v12

    :goto_2
    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-static {v0, v13, v14, v15, v12}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v12

    .line 787
    const/16 v13, 0x11

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 788
    invoke-static {v0, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v0, v14}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v10}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v14}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v12, v15, v13, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 789
    new-array v9, v2, [Ljava/lang/Runnable;

    .line 790
    new-instance v10, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda41;

    invoke-direct {v10, v0, v12}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda41;-><init>(Lcom/ajmal/ajuone/MainActivity;Landroid/widget/TextView;)V

    aput-object v10, v9, v4

    .line 797
    aget-object v10, v9, v4

    invoke-interface {v10}, Ljava/lang/Runnable;->run()V

    .line 798
    new-instance v10, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda42;

    invoke-direct {v10, v0, v9}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda42;-><init>(Lcom/ajmal/ajuone/MainActivity;[Ljava/lang/Runnable;)V

    invoke-virtual {v12, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 802
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 803
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 805
    const-string v1, "REPLIES"

    invoke-direct {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 806
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 807
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 808
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 809
    const-string v3, "Reply language"

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v0, v3, v10, v11, v9}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 810
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v9, v4, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 811
    const/4 v3, 0x3

    new-array v9, v3, [Landroid/widget/TextView;

    .line 812
    const-string v10, "ml"

    const-string v11, "en"

    const-string v12, "auto"

    filled-new-array {v12, v10, v11}, [Ljava/lang/String;

    move-result-object v10

    .line 813
    const-string v11, "ML"

    const-string v12, "EN"

    const-string v13, "Auto"

    filled-new-array {v13, v11, v12}, [Ljava/lang/String;

    move-result-object v11

    .line 814
    new-array v12, v2, [Ljava/lang/Runnable;

    .line 815
    new-instance v13, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda43;

    invoke-direct {v13, v0, v10, v9}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda43;-><init>(Lcom/ajmal/ajuone/MainActivity;[Ljava/lang/String;[Landroid/widget/TextView;)V

    aput-object v13, v12, v4

    .line 826
    move v13, v4

    :goto_3
    const/high16 v15, 0x41380000    # 11.5f

    if-ge v13, v3, :cond_3

    .line 827
    aget-object v3, v10, v13

    .line 828
    aget-object v2, v11, v13

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    const v4, -0x726450

    invoke-static {v0, v2, v15, v4, v5}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    .line 829
    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 830
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v15, 0x40e00000    # 7.0f

    invoke-static {v0, v15}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v15}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v5, v14, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 831
    new-instance v4, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda44;

    invoke-direct {v4, v0, v3, v12}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda44;-><init>(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;[Ljava/lang/Runnable;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 835
    aput-object v2, v9, v13

    .line 836
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 837
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 838
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 826
    add-int/lit8 v13, v13, 0x1

    move v14, v4

    const/4 v2, 0x1

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, -0x2

    goto :goto_3

    .line 840
    :cond_3
    const/4 v2, 0x0

    aget-object v3, v12, v2

    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    .line 841
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 843
    const-string v1, "UPDATES"

    invoke-direct {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 844
    const/high16 v1, 0x41500000    # 13.0f

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const-string v3, "Aju One 2.0.1 (build 3)"

    const v4, -0x726450

    invoke-static {v0, v3, v1, v4, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->versionLine:Landroid/widget/TextView;

    .line 845
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 846
    const-string v1, "Bug fixes and polish."

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 847
    const-string v1, "Bug fixes and polish."

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const/high16 v3, 0x41480000    # 12.5f

    const v4, -0x726450

    invoke-static {v0, v1, v3, v4, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 848
    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 849
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v3, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 850
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 852
    :cond_4
    const-string v1, "Check for updates"

    invoke-direct {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->outlineButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 853
    new-instance v2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda45;

    invoke-direct {v2, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda45;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 854
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 855
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 856
    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 857
    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    const/high16 v2, 0x41480000    # 12.5f

    const v3, -0x726450

    invoke-static {v0, v8, v2, v3, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->updateResult:Landroid/widget/TextView;

    .line 858
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 859
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->updateResult:Landroid/widget/TextView;

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 861
    const-string v1, "DATA"

    invoke-direct {v0, v1}, Lcom/ajmal/ajuone/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 862
    const/high16 v1, 0x41580000    # 13.5f

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const-string v3, "Clear all chats"

    const v4, -0x9495

    invoke-static {v0, v3, v1, v4, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 863
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 864
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v5, 0x41300000    # 11.0f

    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v3, v6, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 865
    const v2, 0x3da3d70a    # 0.08f

    invoke-static {v4, v2}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v2

    const v3, 0x3eb33333    # 0.35f

    invoke-static {v4, v3}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v3

    const/high16 v5, 0x41900000    # 18.0f

    const/4 v6, 0x1

    invoke-static {v2, v3, v5, v6, v0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    .line 866
    const v3, 0x3e23d70a    # 0.16f

    invoke-static {v4, v3}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v3

    .line 865
    invoke-static {v2, v3}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 867
    new-instance v2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda46;

    invoke-direct {v2, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda46;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 875
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 876
    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 878
    nop

    .line 879
    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    .line 878
    const-string v2, "The device key is encrypted with this phone\'s keystore and never leaves it. Chats stay in this app\'s private storage."

    const v3, -0xa49787

    invoke-static {v0, v2, v15, v3, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 880
    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 881
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {v0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 882
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 883
    return-void
.end method

.method private buildSplash()V
    .locals 8

    .line 1087
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1088
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1089
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1090
    const v2, -0xf8f7f4

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1092
    const v2, -0xf9ece6

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    const-string v4, "A"

    const/high16 v5, 0x41f00000    # 30.0f

    invoke-static {p0, v4, v5, v2, v3}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    .line 1093
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1094
    const v1, -0x74a30a

    const/high16 v3, 0x42100000    # 36.0f

    const v4, -0xb01c3f

    invoke-static {v4, v1, v3, p0}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1095
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42980000    # 76.0f

    invoke-static {p0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1097
    const v1, -0x161008

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    const-string v4, "AJU ONE"

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {p0, v4, v5, v1, v3}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 1098
    const v3, 0x3e6147ae    # 0.22f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1099
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {p0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1100
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1102
    const v3, -0xa49787

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->bodyMedium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    const-string v6, "private assistant"

    const/high16 v7, 0x41380000    # 11.5f

    invoke-static {p0, v6, v7, v3, v5}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 1103
    const v5, 0x3e3851ec    # 0.18f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1104
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v4, v5, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1105
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1107
    iget-object v4, p0, Lcom/ajmal/ajuone/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1108
    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->splash:Landroid/view/View;

    .line 1110
    const v0, 0x3f19999a    # 0.6f

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setScaleX(F)V

    .line 1111
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setScaleY(F)V

    .line 1112
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1113
    invoke-virtual {v2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v4}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v5, 0x208

    invoke-virtual {v2, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v5, Landroid/view/animation/OvershootInterpolator;

    const v6, 0x3f666666    # 0.9f

    invoke-direct {v5, v6}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 1114
    invoke-virtual {v2, v5}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1115
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1116
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 1117
    invoke-virtual {v1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v5, 0x8c

    invoke-virtual {v1, v5, v6}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v5, 0x1a4

    invoke-virtual {v1, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1118
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1119
    invoke-virtual {v3}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x104

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1121
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->splash:Landroid/view/View;

    new-instance v1, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda27;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1133
    return-void
.end method

.method private checkUpdates(Z)V
    .locals 3

    .line 1250
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/ajmal/ajuone/Store;->setLastUpdateCheck(J)V

    .line 1251
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->updateResult:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 1252
    const v1, -0x726450

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1253
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->updateResult:Landroid/widget/TextView;

    const-string v1, "Checking\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1255
    :cond_0
    new-instance v0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/ajmal/ajuone/MainActivity;Z)V

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/UpdateManager;->check(Landroid/content/Context;Lcom/ajmal/ajuone/UpdateManager$CheckCb;)V

    .line 1286
    return-void
.end method

.method private chip(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 4

    .line 293
    const/high16 v0, 0x41380000    # 11.5f

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-static {p0, p1, v0, p2, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 294
    const v0, 0x3d75c28f    # 0.06f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 295
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 296
    const/high16 v0, 0x41300000    # 11.0f

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 297
    const v0, 0x3dcccccd    # 0.1f

    invoke-static {p2, v0}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v0

    const v1, 0x3ea3d70a    # 0.32f

    invoke-static {p2, v1}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3, p0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 298
    const v1, 0x3e6147ae    # 0.22f

    invoke-static {p2, v1}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result p2

    .line 297
    invoke-static {v0, p2}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 299
    return-object p1
.end method

.method private circle(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 303
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 304
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 305
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 306
    return-object v0
.end method

.method private closeHistory()V
    .locals 3

    .line 1070
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->historyPanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ajmal/ajuone/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1071
    const-wide/16 v1, 0x104

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda23;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    .line 1072
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1073
    return-void
.end method

.method private closeSettings()V
    .locals 3

    .line 989
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->hideKeyboard()V

    .line 990
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->settingsPanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ajmal/ajuone/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 991
    const-wide/16 v1, 0x104

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda47;

    invoke-direct {v1, p0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda47;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    .line 992
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 993
    return-void
.end method

.method private confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 11

    .line 1388
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1389
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1390
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1391
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1392
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {p0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v6, 0x41900000    # 18.0f

    invoke-static {p0, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v2, v4, v5, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1393
    const v3, -0xe1d9cc

    const/high16 v4, 0x41c00000    # 24.0f

    const v5, -0xe9e4da

    invoke-static {v5, v3, v4, v1, p0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1394
    const v1, -0x161008

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-static {p0, p1, v6, v1, v3}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1395
    const p1, -0x726450

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {p0, p2, v3, p1, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1396
    const/high16 p2, 0x40400000    # 3.0f

    invoke-static {p0, p2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    int-to-float p2, p2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1397
    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p0, p2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v3, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1398
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1399
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1400
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1401
    invoke-static {p0, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, v4, v3, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1402
    const-string v3, "Cancel"

    invoke-direct {p0, v3}, Lcom/ajmal/ajuone/MainActivity;->outlineButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 1403
    new-instance v5, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v5, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda7;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1404
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v4, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1405
    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    const/high16 v5, 0x41580000    # 13.5f

    const/4 v8, -0x1

    invoke-static {p0, p3, v5, v8, v3}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p3

    .line 1406
    const/16 v3, 0x11

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 1407
    invoke-static {p0, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {p0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {p3, v3, v9, v10, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1408
    const v3, -0x1ab7b3

    const v5, -0x9495

    invoke-static {v3, v5, v6, p0}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    const v5, 0x3e99999a    # 0.3f

    invoke-static {v8, v5}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v5

    invoke-static {v3, v5}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1409
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1410
    invoke-static {p0, p2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    iput p2, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1411
    new-instance p2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {p2, v0, p4}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda8;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1415
    invoke-virtual {p1, p3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1416
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1417
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1418
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 1419
    if-eqz p1, :cond_0

    .line 1420
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p2, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1421
    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    .line 1422
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    .line 1423
    const p3, 0x3f266666    # 0.65f

    iput p3, p2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 1424
    invoke-virtual {p1, p2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1426
    :cond_0
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 1427
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 1428
    if-eqz p1, :cond_1

    .line 1429
    invoke-virtual {p0}, Lcom/ajmal/ajuone/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p2, p2

    const p3, 0x3f666666    # 0.9f

    mul-float/2addr p2, p3

    float-to-int p2, p2

    invoke-virtual {p1, p2, v7}, Landroid/view/Window;->setLayout(II)V

    .line 1431
    :cond_1
    return-void
.end method

.method private confirmCall(Ljava/lang/String;Lcom/ajmal/ajuone/DeviceActions$Command;)V
    .locals 15

    .line 1711
    move-object v7, p0

    move-object/from16 v8, p2

    iget-object v0, v7, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->current()Lorg/json/JSONObject;

    move-result-object v9

    .line 1712
    if-eqz p1, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v2, p1

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, v8, Lcom/ajmal/ajuone/DeviceActions$Command;->target:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "call "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .line 1713
    :goto_1
    iget-object v0, v7, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    const-string v1, "u"

    const-string v10, "device"

    invoke-virtual {v0, v9, v1, v2, v10}, Lcom/ajmal/ajuone/Store;->addMessage(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1714
    const-string v1, "u"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 1716
    iget-object v0, v8, Lcom/ajmal/ajuone/DeviceActions$Command;->target:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/DeviceActions;->findContact(Landroid/app/Activity;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1717
    const-string v11, "ml"

    if-nez v0, :cond_3

    .line 1718
    iget-object v0, v8, Lcom/ajmal/ajuone/DeviceActions$Command;->target:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\" \u0d0e\u0d28\u0d4d\u0d28 \u0d2a\u0d47\u0d30\u0d3f\u0d7d \u0d15\u0d4b\u0d7a\u0d1f\u0d3e\u0d15\u0d4d\u0d1f\u0d4d \u0d15\u0d3f\u0d1f\u0d4d\u0d1f\u0d3f\u0d2f\u0d3f\u0d32\u0d4d\u0d32. \u0d2a\u0d47\u0d30\u0d4d \u0d15\u0d41\u0d31\u0d1a\u0d4d\u0d1a\u0d41\u0d15\u0d42\u0d1f\u0d3f \u0d35\u0d4d\u0d2f\u0d15\u0d4d\u0d24\u0d2e\u0d3e\u0d15\u0d4d\u0d15\u0d3e\u0d2e\u0d4b?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1719
    iget-object v0, v7, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    const-string v1, "a"

    invoke-virtual {v0, v9, v1, v8, v10}, Lcom/ajmal/ajuone/Store;->addMessage(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1720
    const-string v1, "a"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x1

    const/4 v6, 0x1

    move-object v0, p0

    move-object v2, v8

    invoke-direct/range {v0 .. v6}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 1721
    iget-object v0, v7, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->voiceOn()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, v7, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-virtual {v0, v8, v11}, Lcom/ajmal/ajuone/SpeechHelper;->speak(Ljava/lang/String;Ljava/lang/String;)V

    .line 1722
    :cond_2
    return-void

    .line 1724
    :cond_3
    const/4 v8, 0x0

    aget-object v10, v0, v8

    .line 1725
    const/4 v12, 0x1

    aget-object v13, v0, v12

    .line 1726
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0d0e\u0d28\u0d4d\u0d28 \u0d15\u0d4b\u0d7a\u0d1f\u0d3e\u0d15\u0d4d\u0d1f\u0d3f\u0d28\u0d46 \u0d35\u0d3f\u0d33\u0d3f\u0d15\u0d4d\u0d15\u0d1f\u0d4d\u0d1f\u0d46? ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 1728
    const-string v1, "a"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, v14

    invoke-direct/range {v0 .. v6}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1729
    iget-object v1, v7, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/Store;->voiceOn()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v7, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-virtual {v1, v14, v11}, Lcom/ajmal/ajuone/SpeechHelper;->speak(Ljava/lang/String;Ljava/lang/String;)V

    .line 1731
    :cond_4
    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 1732
    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_5

    return-void

    .line 1733
    :cond_5
    check-cast v0, Landroid/widget/LinearLayout;

    .line 1735
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1736
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1737
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v6, v8, v2, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1739
    const-string v2, "\u0d35\u0d3f\u0d33\u0d3f\u0d15\u0d4d\u0d15\u0d42"

    invoke-direct {p0, v2, v12}, Lcom/ajmal/ajuone/MainActivity;->actionChip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v11

    .line 1740
    const-string v2, "\u0d35\u0d47\u0d23\u0d4d\u0d1f"

    invoke-direct {p0, v2, v8}, Lcom/ajmal/ajuone/MainActivity;->actionChip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    .line 1741
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1742
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1743
    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1744
    invoke-virtual {v6, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1745
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1747
    new-instance v12, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;

    move-object v0, v12

    move-object v1, p0

    move-object v2, v6

    move-object v3, v10

    move-object v4, v13

    move-object v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ajmal/ajuone/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1754
    new-instance v0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, v6, v9}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ajmal/ajuone/MainActivity;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1760
    return-void
.end method

.method private field(Ljava/lang/String;IZ)Landroid/widget/EditText;
    .locals 4

    .line 912
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 913
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 914
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 915
    const p1, -0x161008

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 916
    const p1, -0xa49787

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 917
    const/high16 p1, 0x41580000    # 13.5f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 918
    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 919
    const p1, -0xeeeae2

    const p2, -0xe1d9cc

    const/high16 v1, 0x41800000    # 16.0f

    const/4 v2, 0x1

    invoke-static {p1, p2, v1, v2, p0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 920
    const/high16 p1, 0x41600000    # 14.0f

    invoke-static {p0, p1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, p1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, p2, v3, p1, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 921
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 922
    if-eqz p3, :cond_0

    .line 923
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 925
    :cond_0
    return-object v0
.end method

.method private fieldLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 906
    const v0, -0x726450

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->bodyMedium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 907
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 908
    return-object p1
.end method

.method private finishReply(Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 635
    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/ajmal/ajuone/MainActivity;->busy:Z

    .line 636
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->updateSendButton()V

    .line 637
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->removeTyping()V

    .line 639
    const-string p2, "a"

    const-string v0, ""

    const/4 v1, 0x0

    if-eqz p4, :cond_4

    .line 640
    iput-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->streamingView:Landroid/widget/TextView;

    .line 641
    iput-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->streamingBuf:Ljava/lang/StringBuilder;

    .line 642
    const-string v1, "stopped"

    invoke-virtual {v1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 643
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_0

    .line 644
    iget-object p4, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p4}, Lcom/ajmal/ajuone/Store;->current()Lorg/json/JSONObject;

    move-result-object p4

    .line 645
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n\n(stopped)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p4, p2, p1, p3}, Lcom/ajmal/ajuone/Store;->addMessage(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 647
    :cond_0
    return-void

    .line 649
    :cond_1
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->pendingUserText:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const-string v0, "\n\nTap to retry."

    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 650
    const-string v1, "a"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x1

    const/4 v6, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 651
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->pendingUserText:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_3

    .line 652
    new-instance p2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0, p1, p3}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ajmal/ajuone/MainActivity;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 657
    :cond_3
    return-void

    .line 660
    :cond_4
    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 661
    :goto_1
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->streamingView:Landroid/widget/TextView;

    if-eqz p1, :cond_6

    .line 662
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 663
    iput-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->streamingView:Landroid/widget/TextView;

    .line 664
    iput-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->streamingBuf:Ljava/lang/StringBuilder;

    goto :goto_2

    .line 665
    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7

    .line 666
    const-string v3, "a"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v2, p0

    move-object v4, v0

    invoke-direct/range {v2 .. v8}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 668
    :cond_7
    :goto_2
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 669
    const-string v3, "a"

    const-string v4, "The API answered with an empty message. Try again."

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/4 v7, 0x1

    const/4 v8, 0x1

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 670
    return-void

    .line 672
    :cond_8
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/Store;->current()Lorg/json/JSONObject;

    move-result-object p1

    .line 673
    iget-object p4, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p4, p1, p2, v0, p3}, Lcom/ajmal/ajuone/Store;->addMessage(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 674
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/Store;->voiceOn()Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p2}, Lcom/ajmal/ajuone/Store;->replyLang()Ljava/lang/String;

    move-result-object p2

    const-string p3, "auto"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    goto :goto_3

    :cond_9
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p2}, Lcom/ajmal/ajuone/Store;->replyLang()Ljava/lang/String;

    move-result-object v1

    :goto_3
    invoke-virtual {p1, v0, v1}, Lcom/ajmal/ajuone/SpeechHelper;->speak(Ljava/lang/String;Ljava/lang/String;)V

    .line 675
    :cond_a
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->scrollToBottom()V

    .line 676
    return-void
.end method

.method private handleWeather(Ljava/lang/String;)V
    .locals 11

    .line 1635
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->current()Lorg/json/JSONObject;

    move-result-object v0

    .line 1636
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    const-string v2, "u"

    const-string v3, "weather"

    invoke-virtual {v1, v0, v2, p1, v3}, Lcom/ajmal/ajuone/Store;->addMessage(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1637
    const-string v5, "u"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object v4, p0

    move-object v6, p1

    invoke-direct/range {v4 .. v10}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 1638
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->typingIndicator()Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->typingRow:Landroid/view/View;

    .line 1639
    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->messageList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1640
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->scrollToBottom()V

    .line 1641
    invoke-static {p1}, Lcom/ajmal/ajuone/Weather;->placeFrom(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1642
    new-instance v1, Lcom/ajmal/ajuone/MainActivity$3;

    invoke-direct {v1, p0, v0}, Lcom/ajmal/ajuone/MainActivity$3;-><init>(Lcom/ajmal/ajuone/MainActivity;Lorg/json/JSONObject;)V

    invoke-static {p1, v1}, Lcom/ajmal/ajuone/Weather;->fetch(Ljava/lang/String;Lcom/ajmal/ajuone/Weather$Cb;)V

    .line 1658
    return-void
.end method

.method private hasAll([Ljava/lang/String;)Z
    .locals 4

    .line 1590
    nop

    .line 1591
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 1592
    invoke-virtual {p0, v3}, Lcom/ajmal/ajuone/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_0

    return v1

    .line 1591
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1594
    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private hideKeyboard()V
    .locals 3

    .line 1439
    :try_start_0
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1440
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1442
    :cond_0
    goto :goto_0

    .line 1441
    :catch_0
    move-exception v0

    .line 1443
    :goto_0
    return-void
.end method

.method private iconButton(IILandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 5

    .line 310
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 311
    new-instance v1, Lcom/ajmal/ajuone/IconView;

    invoke-direct {v1, p0, p1, p2}, Lcom/ajmal/ajuone/IconView;-><init>(Landroid/content/Context;II)V

    .line 312
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x41a80000    # 21.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/16 v4, 0x11

    invoke-direct {p1, v3, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 313
    const p1, 0x3d4ccccd    # 0.05f

    invoke-static {p2, p1}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->circle(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    const p2, -0xb01c3f

    const v1, 0x3e23d70a    # 0.16f

    invoke-static {p2, v1}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result p2

    invoke-static {p1, p2}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 314
    invoke-virtual {v0, p3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42200000    # 40.0f

    invoke-static {p0, p2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p0, p2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 316
    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p0, p2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3, p3, p3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 317
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    return-object v0
.end method

.method private isWeatherAsk(Ljava/lang/String;)Z
    .locals 4

    .line 1623
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1624
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 1625
    const-string v2, "weather"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_4

    const-string v2, "forecast"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "temperature"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 1626
    const-string v2, "how hot"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "how cold"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 1627
    const-string v2, "will it rain"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "rain today"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "raining"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 1630
    :cond_1
    const-string v1, "\u0d15\u0d3e\u0d32\u0d3e\u0d35\u0d38\u0d4d\u0d25"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\u0d24\u0d3e\u0d2a\u0d28\u0d3f\u0d32"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\u0d2e\u0d34\u0d2f\u0d41\u0d23\u0d4d\u0d1f\u0d4b"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1631
    const-string v1, "\u0d2e\u0d34 \u0d09\u0d23\u0d4d\u0d1f\u0d4b"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\u0d2e\u0d34 \u0d35\u0d30\u0d41\u0d2e\u0d4b"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "\u0d1a\u0d42\u0d1f\u0d4d"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    move v0, v3

    .line 1630
    :cond_3
    return v0

    .line 1628
    :cond_4
    :goto_0
    return v3
.end method

.method static synthetic lambda$confirm$40(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 1403
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$confirm$41(Landroid/app/Dialog;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1412
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 1413
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1414
    return-void
.end method

.method static synthetic lambda$panelHeader$22(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 890
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$showUpdateDialog$34(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 1325
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$showUpdateDialog$35(ILandroid/widget/ProgressBar;Landroid/widget/TextView;JJ)V
    .locals 2

    .line 1345
    if-ltz p0, :cond_0

    invoke-virtual {p1, p0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1346
    :cond_0
    const-wide/16 v0, 0x0

    cmp-long p1, p3, v0

    const-string p3, "Downloading \u2026 "

    if-lez p1, :cond_1

    .line 1347
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "%"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 1348
    :cond_1
    const-wide/16 p0, 0x400

    div-long/2addr p5, p0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " KB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1346
    :goto_0
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1349
    return-void
.end method

.method static looksLikeLookup(Ljava/lang/String;)Z
    .locals 34

    .line 518
    move-object/from16 v0, p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 519
    const-string v2, "http://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_5

    const-string v2, "https://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "www."

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_2

    .line 520
    :cond_0
    const-string v4, "weather"

    const-string v5, "forecast"

    const-string v6, "temperature"

    const-string v7, "rain"

    const-string v8, "news"

    const-string v9, "latest"

    const-string v10, "today"

    const-string v11, "tonight"

    const-string v12, "right now"

    const-string v13, "current price"

    const-string v14, "price of"

    const-string v15, "how much is"

    const-string v16, "score"

    const-string v17, "stock"

    const-string v18, "who is"

    const-string v19, "who won"

    const-string v20, "what happened"

    const-string v21, "search"

    const-string v22, "look up"

    const-string v23, "lookup"

    const-string v24, "google"

    const-string v25, "translate"

    const-string v26, "meaning of"

    const-string v27, "when is"

    const-string v28, "where is"

    const-string v29, "open now"

    const-string v30, "release date"

    const-string v31, "trending"

    const-string v32, "summarise this"

    const-string v33, "summarize this"

    filled-new-array/range {v4 .. v33}, [Ljava/lang/String;

    move-result-object v2

    .line 524
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/16 v6, 0x1e

    if-ge v5, v6, :cond_2

    aget-object v6, v2, v5

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    return v3

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 525
    :cond_2
    const-string v6, "\u0d15\u0d3e\u0d32\u0d3e\u0d35\u0d38\u0d4d\u0d25"

    const-string v7, "\u0d35\u0d3e\u0d7c\u0d24\u0d4d\u0d24"

    const-string v8, "\u0d07\u0d28\u0d4d\u0d28\u0d4d"

    const-string v9, "\u0d35\u0d3f\u0d32"

    const-string v10, "\u0d0e\u0d24\u0d4d\u0d30\u0d2f\u0d3e\u0d23\u0d4d"

    const-string v11, "\u0d06\u0d30\u0d3e\u0d23\u0d4d"

    const-string v12, "\u0d0e\u0d35\u0d3f\u0d1f\u0d46"

    const-string v13, "\u0d0e\u0d2a\u0d4d\u0d2a\u0d4b\u0d7e"

    const-string v14, "\u0d2a\u0d30\u0d3f\u0d2d\u0d3e\u0d37"

    const-string v15, "\u0d24\u0d3f\u0d30\u0d2f\u0d41\u0d15"

    const-string v16, "\u0d2b\u0d32\u0d02"

    const-string v17, "\u0d2e\u0d34"

    filled-new-array/range {v6 .. v17}, [Ljava/lang/String;

    move-result-object v1

    .line 527
    move v2, v4

    :goto_1
    const/16 v5, 0xc

    if-ge v2, v5, :cond_4

    aget-object v5, v1, v2

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    return v3

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 528
    :cond_4
    return v4

    .line 519
    :cond_5
    :goto_2
    return v3
.end method

.method static looksLikeRefusal(Ljava/lang/String;)Z
    .locals 17

    .line 1661
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1662
    :cond_0
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 1663
    const-string v3, "not capable"

    const-string v4, "cannot provide"

    const-string v5, "can\'t provide"

    const-string v6, "cannot access"

    const-string v7, "can\'t access"

    const-string v8, "don\'t have access"

    const-string v9, "do not have access"

    const-string v10, "i cannot"

    const-string v11, "i can\'t"

    const-string v12, "i\'m unable"

    const-string v13, "i am unable"

    const-string v14, "unable to help"

    const-string v15, "cannot assist"

    const-string v16, "can\'t assist"

    filled-new-array/range {v3 .. v16}, [Ljava/lang/String;

    move-result-object v3

    .line 1666
    move v4, v1

    :goto_0
    const/4 v5, 0x1

    const/16 v6, 0xe

    if-ge v4, v6, :cond_2

    aget-object v6, v3, v4

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    return v5

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1667
    :cond_2
    const-string v2, "\u0d1a\u0d46\u0d2f\u0d4d\u0d2f\u0d3e\u0d7b \u0d15\u0d34\u0d3f\u0d2f\u0d3f\u0d32\u0d4d\u0d32"

    const-string v3, "\u0d38\u0d3e\u0d27\u0d4d\u0d2f\u0d2e\u0d32\u0d4d\u0d32"

    const-string v4, "\u0d0e\u0d28\u0d3f\u0d15\u0d4d\u0d15\u0d4d \u0d15\u0d34\u0d3f\u0d2f\u0d3f\u0d32\u0d4d\u0d32"

    const-string v6, "\u0d0e\u0d28\u0d3f\u0d15\u0d4d\u0d15\u0d4d \u0d38\u0d3e\u0d27\u0d4d\u0d2f\u0d2e\u0d32\u0d4d\u0d32"

    const-string v7, "\u0d28\u0d7d\u0d15\u0d3e\u0d7b \u0d15\u0d34\u0d3f\u0d2f\u0d3f\u0d32\u0d4d\u0d32"

    filled-new-array {v4, v6, v7, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 1668
    move v3, v1

    :goto_1
    const/4 v4, 0x5

    if-ge v3, v4, :cond_4

    aget-object v4, v2, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    return v5

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1669
    :cond_4
    return v1
.end method

.method private maybeAutoUpdateCheck()V
    .locals 4

    .line 1244
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->lastUpdateCheck()J

    move-result-wide v0

    .line 1245
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/32 v0, 0x927c0

    cmp-long v0, v2, v0

    if-gez v0, :cond_0

    return-void

    .line 1246
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->checkUpdates(Z)V

    .line 1247
    return-void
.end method

.method private modeLabel()Ljava/lang/String;
    .locals 2

    .line 288
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->mode()Ljava/lang/String;

    move-result-object v0

    .line 289
    const-string v1, "chat"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "Chat"

    goto :goto_0

    :cond_0
    const-string v1, "lookup"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "Lookup"

    goto :goto_0

    :cond_1
    const-string v0, "Auto"

    :goto_0
    return-object v0
.end method

.method private navItem(ILjava/lang/String;I)Landroid/widget/LinearLayout;
    .locals 6

    .line 1532
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1533
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1534
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1535
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1536
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1537
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v3, v1, p0}, Lcom/ajmal/ajuone/Ui;->round(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const v2, -0xb01c3f

    const v4, 0x3dcccccd    # 0.1f

    invoke-static {v2, v4}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v2

    invoke-static {v1, v2}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1538
    new-instance v1, Lcom/ajmal/ajuone/IconView;

    const v2, -0xa49787

    invoke-direct {v1, p0, p1, v2}, Lcom/ajmal/ajuone/IconView;-><init>(Landroid/content/Context;II)V

    .line 1539
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {p0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {p1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1540
    const/high16 p1, 0x41200000    # 10.0f

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->bodyMedium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-static {p0, p2, p1, v2, v4}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1541
    const/high16 p2, 0x40400000    # 3.0f

    invoke-static {p0, p2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p1, v3, p2, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1542
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1543
    new-instance p2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {p2, p0, p3}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/ajmal/ajuone/MainActivity;I)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1544
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->navIcons:[Lcom/ajmal/ajuone/IconView;

    aput-object v1, p2, p3

    .line 1545
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->navLabels:[Landroid/widget/TextView;

    aput-object p1, p2, p3

    .line 1546
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->navItems:[Landroid/widget/LinearLayout;

    aput-object v0, p1, p3

    .line 1547
    return-object v0
.end method

.method private newChat()V
    .locals 1

    .line 726
    iget-boolean v0, p0, Lcom/ajmal/ajuone/MainActivity;->busy:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->stopStreaming()V

    .line 727
    :cond_0
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->create()Lorg/json/JSONObject;

    .line 728
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->renderCurrentConversation()V

    .line 729
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->refreshStatus()V

    .line 730
    const-string v0, "New chat"

    invoke-virtual {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 731
    return-void
.end method

.method private onMic()V
    .locals 2

    .line 1159
    iget-boolean v0, p0, Lcom/ajmal/ajuone/MainActivity;->listening:Z

    if-eqz v0, :cond_0

    .line 1160
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/SpeechHelper;->stop()V

    .line 1161
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ajmal/ajuone/MainActivity;->listening:Z

    .line 1162
    invoke-direct {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->paintMic(Z)V

    .line 1163
    return-void

    .line 1165
    :cond_0
    nop

    .line 1166
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 1167
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x29

    invoke-virtual {p0, v0, v1}, Lcom/ajmal/ajuone/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 1168
    return-void

    .line 1170
    :cond_1
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/Store;->lang()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ajmal/ajuone/SpeechHelper;->start(Ljava/lang/String;)V

    .line 1171
    return-void
.end method

.method private openHistory()V
    .locals 16

    .line 1016
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->historyPanel:Landroid/view/View;

    const/16 v2, 0x3e9

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 1017
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1018
    iget-object v2, v0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v2}, Lcom/ajmal/ajuone/Store;->all()Lorg/json/JSONArray;

    move-result-object v2

    .line 1019
    iget-object v3, v0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v3}, Lcom/ajmal/ajuone/Store;->current()Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1020
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/high16 v6, 0x41500000    # 13.0f

    if-nez v5, :cond_0

    .line 1021
    const v5, -0x726450

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    const-string v8, "No chats yet."

    invoke-static {v0, v8, v6, v5, v7}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v5

    .line 1022
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1024
    :cond_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v7, 0x1

    sub-int/2addr v5, v7

    :goto_0
    const/4 v8, 0x0

    if-ltz v5, :cond_5

    .line 1025
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 1026
    if-nez v9, :cond_1

    goto/16 :goto_3

    .line 1027
    :cond_1
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1028
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1029
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1030
    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v0, v11}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v0, v14}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v6}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v10, v12, v13, v14, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1031
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 1032
    const v13, -0xb01c3f

    if-eqz v12, :cond_2

    const v14, 0x3d8f5c29    # 0.07f

    invoke-static {v13, v14}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v14

    goto :goto_1

    :cond_2
    const v14, -0xeeeae2

    .line 1033
    :goto_1
    if-eqz v12, :cond_3

    const v12, 0x3e99999a    # 0.3f

    invoke-static {v13, v12}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v12

    goto :goto_2

    :cond_3
    const v12, -0xe1d9cc

    .line 1032
    :goto_2
    const/high16 v15, 0x41800000    # 16.0f

    invoke-static {v14, v12, v15, v7, v0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    .line 1033
    const v14, 0x3df5c28f    # 0.12f

    invoke-static {v13, v14}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v13

    .line 1032
    invoke-static {v12, v13}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1035
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1036
    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1037
    const-string v13, "title"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 1038
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_4

    const-string v13, "New chat"

    :cond_4
    const v14, -0x161008

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->bodyMedium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-static {v0, v13, v11, v14, v15}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v11

    .line 1039
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1040
    const-string v13, "updated"

    const-wide/16 v14, 0x0

    invoke-virtual {v9, v13, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    invoke-direct {v0, v13, v14}, Lcom/ajmal/ajuone/MainActivity;->stamp(J)Ljava/lang/String;

    move-result-object v13

    const/high16 v14, 0x41300000    # 11.0f

    invoke-static/range {p0 .. p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v15

    const v6, -0xa49787

    invoke-static {v0, v13, v14, v6, v15}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v13

    .line 1041
    const/high16 v14, 0x40400000    # 3.0f

    invoke-static {v0, v14}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v13, v8, v14, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1042
    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1043
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1044
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v11, v8, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1046
    new-instance v8, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v8, v0, v9}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/ajmal/ajuone/MainActivity;Lorg/json/JSONObject;)V

    const/4 v11, 0x7

    invoke-direct {v0, v11, v6, v8}, Lcom/ajmal/ajuone/MainActivity;->iconButton(IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v6

    .line 1052
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1054
    new-instance v6, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v6, v0, v9}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/ajmal/ajuone/MainActivity;Lorg/json/JSONObject;)V

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1059
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v6, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1060
    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v0, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1061
    invoke-virtual {v1, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1024
    :goto_3
    add-int/lit8 v5, v5, -0x1

    const/high16 v6, 0x41500000    # 13.0f

    goto/16 :goto_0

    .line 1063
    :cond_5
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->historyPanel:Landroid/view/View;

    invoke-virtual {v1, v8}, Landroid/view/View;->setVisibility(I)V

    .line 1064
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->historyPanel:Landroid/view/View;

    invoke-virtual/range {p0 .. p0}, Lcom/ajmal/ajuone/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationX(F)V

    .line 1065
    iget-object v1, v0, Lcom/ajmal/ajuone/MainActivity;->historyPanel:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x140

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 1066
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1067
    return-void
.end method

.method private outlineButton(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    .line 937
    const v0, -0x161008

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->bodyMedium(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    const/high16 v2, 0x41580000    # 13.5f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 938
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 939
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p1, v1, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 940
    const v1, -0xe1d9cc

    const/4 v2, 0x1

    const v3, -0xeeeae2

    invoke-static {v3, v1, v0, v2, p0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    const v1, -0xb01c3f

    const v2, 0x3e0f5c29    # 0.14f

    invoke-static {v1, v2}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v1

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 941
    return-object p1
.end method

.method private paintMic(Z)V
    .locals 4

    .line 1174
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->micIcon:Lcom/ajmal/ajuone/IconView;

    if-nez v0, :cond_0

    return-void

    .line 1175
    :cond_0
    if-eqz p1, :cond_1

    const v1, -0xb01c3f

    goto :goto_0

    :cond_1
    const v1, -0x726450

    :goto_0
    invoke-virtual {v0, v1}, Lcom/ajmal/ajuone/IconView;->setColor(I)V

    .line 1176
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->micButton:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f8a3d71    # 1.08f

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_2

    move v3, v1

    goto :goto_1

    :cond_2
    move v3, v2

    :goto_1
    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    move v1, v2

    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xb4

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1177
    return-void
.end method

.method private panelHeader(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 6

    .line 886
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 887
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 888
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 889
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {p0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 890
    new-instance v2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p2}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda10;-><init>(Ljava/lang/Runnable;)V

    const/4 p2, 0x6

    const v3, -0x726450

    invoke-direct {p0, p2, v3, v2}, Lcom/ajmal/ajuone/MainActivity;->iconButton(IILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p2

    .line 891
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 892
    const p2, -0x161008

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const/high16 v3, 0x41980000    # 19.0f

    invoke-static {p0, p1, v3, p2, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 893
    const/high16 p2, 0x40c00000    # 6.0f

    invoke-static {p0, p2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p1, p2, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 894
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 895
    return-object v0
.end method

.method private permissionsFor(Lcom/ajmal/ajuone/DeviceActions$Command;)[Ljava/lang/String;
    .locals 3

    .line 1579
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1580
    :cond_0
    iget v1, p1, Lcom/ajmal/ajuone/DeviceActions$Command;->type:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_1

    .line 1581
    const-string p1, "android.permission.READ_CONTACTS"

    const-string v0, "android.permission.CALL_PHONE"

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1583
    :cond_1
    iget p1, p1, Lcom/ajmal/ajuone/DeviceActions$Command;->type:I

    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    .line 1584
    const-string p1, "android.permission.CAMERA"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1586
    :cond_2
    return-object v0
.end method

.method private primaryButton(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 5

    .line 929
    const v0, -0xf9ece6

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    const/high16 v2, 0x41580000    # 13.5f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 930
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 931
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p1, v1, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 932
    const v1, -0xdd2c12

    invoke-static {p2, v1, v0, p0}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    const/4 v0, -0x1

    const v1, 0x3e99999a    # 0.3f

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v0

    invoke-static {p2, v0}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 933
    return-object p1
.end method

.method private refreshStatus()V
    .locals 5

    .line 1136
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->statusText:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 1137
    :cond_0
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->hasKey()Z

    move-result v0

    const v1, 0x3f666666    # 0.9f

    if-nez v0, :cond_1

    .line 1138
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->statusText:Landroid/widget/TextView;

    const-string v2, "no key yet"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1139
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->statusText:Landroid/widget/TextView;

    const v2, -0x9495

    invoke-static {v2, v1}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 1141
    :cond_1
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->statusText:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->api:Lcom/ajmal/ajuone/ApiClient;

    invoke-virtual {v2}, Lcom/ajmal/ajuone/ApiClient;->root()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/ajmal/ajuone/MainActivity;->shortHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ready \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1142
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->statusText:Landroid/widget/TextView;

    const v2, -0xb01c3f

    invoke-static {v2, v1}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1144
    :goto_0
    return-void
.end method

.method private refusalLine()Ljava/lang/String;
    .locals 1

    .line 1673
    const-string v0, "\u0d07\u0d24\u0d4d \u0d0e\u0d28\u0d4d\u0d31\u0d46 API-\u0d2f\u0d41\u0d1f\u0d46 \u0d2a\u0d30\u0d3f\u0d27\u0d3f\u0d2f\u0d3f\u0d7d \u0d07\u0d32\u0d4d\u0d32. \u0d28\u0d47\u0d30\u0d3f\u0d1f\u0d4d\u0d1f\u0d4d \u0d1a\u0d46\u0d2f\u0d4d\u0d2f\u0d3e\u0d7b \u0d15\u0d34\u0d3f\u0d2f\u0d41\u0d28\u0d4d\u0d28\u0d24\u0d4d: \u0d15\u0d3e\u0d32\u0d3e\u0d35\u0d38\u0d4d\u0d25, \u0d15\u0d47\u0d30\u0d33 \u0d35\u0d3e\u0d7c\u0d24\u0d4d\u0d24, \u0d24\u0d7c\u0d1c\u0d4d\u0d1c\u0d2e, \u0d35\u0d46\u0d2c\u0d4d \u0d24\u0d3f\u0d30\u0d2f\u0d7d, \u0d05\u0d32\u0d3e\u0d31\u0d02, \u0d1f\u0d48\u0d2e\u0d7c, \u0d1f\u0d4b\u0d7c\u0d1a\u0d4d\u0d1a\u0d4d, \u0d15\u0d4b\u0d7a\u0d1f\u0d3e\u0d15\u0d4d\u0d1f\u0d3f\u0d28\u0d46 \u0d35\u0d3f\u0d33\u0d3f\u0d15\u0d4d\u0d15\u0d7d, \u0d06\u0d2a\u0d4d\u0d2a\u0d4d \u0d24\u0d41\u0d31\u0d15\u0d4d\u0d15\u0d7d, \u0d15\u0d41\u0d31\u0d3f\u0d2a\u0d4d\u0d2a\u0d41\u0d15\u0d7e, \u0d38\u0d4d\u0d15\u0d4d\u0d30\u0d3f\u0d2a\u0d4d\u0d31\u0d4d\u0d31\u0d4d \u0d0e\u0d34\u0d41\u0d24\u0d4d\u0d24\u0d4d."

    return-object v0
.end method

.method private removeTyping()V
    .locals 2

    .line 703
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->typingRow:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 704
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->messageList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 705
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->typingRow:Landroid/view/View;

    .line 707
    :cond_0
    return-void
.end method

.method private renderCurrentConversation()V
    .locals 13

    .line 324
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->messageList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 325
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->emptyState:Landroid/view/View;

    .line 326
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->current()Lorg/json/JSONObject;

    move-result-object v0

    .line 327
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1, v0}, Lcom/ajmal/ajuone/Store;->messages(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    .line 328
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_0

    .line 329
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->showEmptyState()V

    .line 330
    return-void

    .line 332
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    add-int/lit16 v1, v1, -0x96

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 333
    nop

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 334
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 335
    if-nez v3, :cond_1

    goto :goto_2

    .line 336
    :cond_1
    const-string v4, "r"

    const-string v5, "a"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v4, "t"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v4, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    const/4 v11, 0x0

    .line 337
    const-string v4, "e"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    move v12, v4

    goto :goto_1

    :cond_2
    move v12, v2

    .line 336
    :goto_1
    move-object v6, p0

    invoke-direct/range {v6 .. v12}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 333
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 339
    :cond_3
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->scrollToBottom()V

    .line 340
    return-void
.end method

.method private retryWithLookup(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 1679
    new-instance v0, Lcom/ajmal/ajuone/MainActivity$4;

    invoke-direct {v0, p0}, Lcom/ajmal/ajuone/MainActivity$4;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    .line 1706
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, p1, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/ajmal/ajuone/MainActivity;Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1707
    return-void
.end method

.method private routeOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 511
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->mode()Ljava/lang/String;

    move-result-object v0

    .line 512
    const-string v1, "chat"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 513
    :cond_0
    const-string v2, "lookup"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v2

    .line 514
    :cond_1
    invoke-static {p1}, Lcom/ajmal/ajuone/MainActivity;->looksLikeLookup(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    move-object v1, v2

    :cond_2
    return-object v1
.end method

.method private runDeviceCommand(Ljava/lang/String;Lcom/ajmal/ajuone/DeviceActions$Command;)V
    .locals 8

    .line 1605
    if-eqz p2, :cond_0

    iget v0, p2, Lcom/ajmal/ajuone/DeviceActions$Command;->type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 1606
    invoke-direct {p0, p1, p2}, Lcom/ajmal/ajuone/MainActivity;->confirmCall(Ljava/lang/String;Lcom/ajmal/ajuone/DeviceActions$Command;)V

    .line 1607
    return-void

    .line 1609
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    iget-object p1, p2, Lcom/ajmal/ajuone/DeviceActions$Command;->spoken:Ljava/lang/String;

    :cond_2
    move-object v2, p1

    .line 1610
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/Store;->current()Lorg/json/JSONObject;

    move-result-object p1

    .line 1611
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    const-string v1, "u"

    const-string v7, "device"

    invoke-virtual {v0, p1, v1, v2, v7}, Lcom/ajmal/ajuone/Store;->addMessage(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1612
    const-string v1, "u"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 1613
    invoke-static {p0, p2}, Lcom/ajmal/ajuone/DeviceActions;->execute(Landroid/app/Activity;Lcom/ajmal/ajuone/DeviceActions$Command;)Ljava/lang/String;

    move-result-object p2

    .line 1614
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    const-string p2, "That command did not run."

    .line 1615
    :cond_4
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    const-string v1, "a"

    invoke-virtual {v0, p1, v1, p2, v7}, Lcom/ajmal/ajuone/Store;->addMessage(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1616
    const-string v1, "a"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 1617
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/Store;->voiceOn()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->replyLang()Ljava/lang/String;

    move-result-object v0

    const-string v1, "auto"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->replyLang()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {p1, p2, v0}, Lcom/ajmal/ajuone/SpeechHelper;->speak(Ljava/lang/String;Ljava/lang/String;)V

    .line 1618
    :cond_6
    return-void
.end method

.method private runRequest(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 532
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ajmal/ajuone/MainActivity;->busy:Z

    .line 533
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ajmal/ajuone/MainActivity;->cancelled:Z

    .line 534
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->updateSendButton()V

    .line 535
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->typingIndicator()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->typingRow:Landroid/view/View;

    .line 536
    iget-object v3, p0, Lcom/ajmal/ajuone/MainActivity;->messageList:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 537
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->scrollToBottom()V

    .line 539
    invoke-direct {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->buildApiMessages(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 540
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 541
    move v3, v1

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 542
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 543
    if-eqz v4, :cond_0

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 541
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 546
    :cond_1
    new-array p1, v0, [Z

    aput-boolean v1, p1, v1

    .line 547
    new-instance v0, Lcom/ajmal/ajuone/MainActivity$2;

    invoke-direct {v0, p0, p2, p1, v2}, Lcom/ajmal/ajuone/MainActivity$2;-><init>(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;[ZLjava/util/List;)V

    .line 591
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p2, v2, v0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V

    invoke-direct {p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 594
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 595
    return-void
.end method

.method private saveSettings()V
    .locals 3

    .line 945
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->baseField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 946
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-static {v0}, Lcom/ajmal/ajuone/ApiClient;->normalizeRoot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/ajmal/ajuone/Store;->setBaseUrl(Ljava/lang/String;)V

    .line 947
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->baseField:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/Store;->baseUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 948
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->keyField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 949
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 950
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1, v0}, Lcom/ajmal/ajuone/Store;->setApiKey(Ljava/lang/String;)V

    .line 951
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->keyField:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 952
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->keyField:Landroid/widget/EditText;

    const-string v1, "Saved key in use. Paste a new key to replace"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 954
    :cond_0
    new-instance v0, Lcom/ajmal/ajuone/ApiClient;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/Store;->baseUrl()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v2}, Lcom/ajmal/ajuone/Store;->apiKey()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/ajmal/ajuone/ApiClient;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->api:Lcom/ajmal/ajuone/ApiClient;

    .line 955
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->refreshStatus()V

    .line 956
    const-string v0, "Saved"

    invoke-virtual {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 957
    return-void
.end method

.method private scrollToBottom()V
    .locals 2

    .line 461
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda48;

    invoke-direct {v1, p0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda48;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 462
    return-void
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 899
    const v0, -0xa49787

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    const/high16 v2, 0x41280000    # 10.5f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 900
    const v0, 0x3e23d70a    # 0.16f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 901
    const/high16 v0, 0x41c00000    # 24.0f

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 902
    return-object p1
.end method

.method private send()V
    .locals 8

    .line 473
    iget-boolean v0, p0, Lcom/ajmal/ajuone/MainActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 474
    :cond_0
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 475
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 476
    :cond_1
    invoke-static {v0}, Lcom/ajmal/ajuone/DeviceActions;->parse(Ljava/lang/String;)Lcom/ajmal/ajuone/DeviceActions$Command;

    move-result-object v1

    .line 477
    const-string v2, ""

    if-eqz v1, :cond_3

    .line 478
    invoke-direct {p0, v1}, Lcom/ajmal/ajuone/MainActivity;->permissionsFor(Lcom/ajmal/ajuone/DeviceActions$Command;)[Ljava/lang/String;

    move-result-object v3

    .line 479
    if-eqz v3, :cond_2

    invoke-direct {p0, v3}, Lcom/ajmal/ajuone/MainActivity;->hasAll([Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 480
    iput-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->pendingCommand:Lcom/ajmal/ajuone/DeviceActions$Command;

    .line 481
    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->pendingCommandText:Ljava/lang/String;

    .line 482
    const/16 v0, 0x2a

    invoke-virtual {p0, v3, v0}, Lcom/ajmal/ajuone/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 483
    return-void

    .line 485
    :cond_2
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->hideKeyboard()V

    .line 486
    iget-object v3, p0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 487
    invoke-direct {p0, v0, v1}, Lcom/ajmal/ajuone/MainActivity;->runDeviceCommand(Ljava/lang/String;Lcom/ajmal/ajuone/DeviceActions$Command;)V

    .line 488
    return-void

    .line 490
    :cond_3
    invoke-direct {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->isWeatherAsk(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 491
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->hideKeyboard()V

    .line 492
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 493
    invoke-direct {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->handleWeather(Ljava/lang/String;)V

    .line 494
    return-void

    .line 496
    :cond_4
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/Store;->hasKey()Z

    move-result v1

    if-nez v1, :cond_5

    .line 497
    const-string v0, "Add your device key in Settings first"

    invoke-virtual {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 498
    invoke-virtual {p0}, Lcom/ajmal/ajuone/MainActivity;->openSettings()V

    .line 499
    return-void

    .line 501
    :cond_5
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->hideKeyboard()V

    .line 502
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 503
    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->pendingUserText:Ljava/lang/String;

    .line 504
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/Store;->current()Lorg/json/JSONObject;

    move-result-object v1

    .line 505
    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    const-string v3, "u"

    invoke-direct {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->routeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v1, v3, v0, v4}, Lcom/ajmal/ajuone/Store;->addMessage(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 506
    const-string v2, "u"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v1, p0

    move-object v3, v0

    invoke-direct/range {v1 .. v7}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 507
    invoke-direct {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->routeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/ajmal/ajuone/MainActivity;->runRequest(Ljava/lang/String;Ljava/lang/String;)V

    .line 508
    return-void
.end method

.method private shortHost(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1148
    const-string v0, ""

    :try_start_0
    const-string v1, "https://"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "http://"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 1149
    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 1150
    if-lez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object p1

    .line 1151
    :catch_0
    move-exception p1

    .line 1152
    const-string p1, "private endpoint"

    return-object p1
.end method

.method private showEmptyState()V
    .locals 13

    .line 343
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->emptyState:Landroid/view/View;

    if-eqz v0, :cond_0

    return-void

    .line 344
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 345
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 346
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 347
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-static {p0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-static {p0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v0, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 348
    const v3, -0xeeeae2

    const v5, 0x3f59999a    # 0.85f

    invoke-static {v3, v5}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v3

    const v5, -0xe1d9cc

    invoke-static {v3, v5, v2, v1, p0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 350
    const-string v1, "A"

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const v3, -0xf9ece6

    invoke-static {p0, v1, v4, v3, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 351
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 352
    const v5, -0xb01c3f

    const v6, -0xdd2c12

    invoke-static {v5, v6, v4, p0}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 353
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42500000    # 52.0f

    invoke-static {p0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    const v1, -0x161008

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    const-string v7, "Aju One"

    const/high16 v8, 0x41980000    # 19.0f

    invoke-static {p0, v7, v8, v1, v4}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 356
    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {p0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v1, v8, v7, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 357
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 359
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/Store;->hasKey()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 360
    const-string v1, "Ask anything. Lookups, weather, pages and translation run on your own private API."

    goto :goto_0

    .line 361
    :cond_1
    const-string v1, "Paste your device key in Settings to connect this app to your private API."

    :goto_0
    nop

    .line 362
    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    .line 359
    const/high16 v9, 0x41580000    # 13.5f

    const v10, -0x726450

    invoke-static {p0, v1, v9, v10, v7}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 363
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 364
    const/high16 v7, 0x40400000    # 3.0f

    invoke-static {p0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v1, v7, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 365
    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {p0, v7}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v1, v8, v7, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 366
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 368
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/Store;->hasKey()Z

    move-result v1

    const/4 v7, -0x1

    const/high16 v8, 0x41900000    # 18.0f

    const/4 v11, -0x2

    if-nez v1, :cond_2

    .line 369
    const-string v1, "Open Settings"

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->bodySemi(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-static {p0, v1, v9, v3, v12}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 370
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 371
    invoke-static {p0, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {p0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v9, v12, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 372
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {v5, v6, v2, p0}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const v3, 0x3e99999a    # 0.3f

    invoke-static {v7, v3}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v3

    invoke-static {v2, v3}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 373
    new-instance v2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 374
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 375
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p0, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 376
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 379
    :cond_2
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 380
    invoke-static {p0, v8}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 381
    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->messageList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 382
    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->emptyState:Landroid/view/View;

    .line 383
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 384
    invoke-static {p0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 385
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x1a4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 386
    return-void
.end method

.method private showTab(IZ)V
    .locals 9

    .line 1551
    iput p1, p0, Lcom/ajmal/ajuone/MainActivity;->currentTab:I

    .line 1552
    const/4 v0, 0x4

    new-array v1, v0, [Landroid/view/View;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->chatScreen:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->briefView:Landroid/view/View;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    iget-object v5, p0, Lcom/ajmal/ajuone/MainActivity;->studioView:Landroid/view/View;

    aput-object v5, v1, v2

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->notesView:Landroid/view/View;

    const/4 v5, 0x3

    aput-object v2, v1, v5

    .line 1553
    move v2, v3

    :goto_0
    const/16 v6, 0x8

    if-ge v2, v0, :cond_2

    .line 1554
    aget-object v7, v1, v2

    if-nez v7, :cond_0

    goto :goto_1

    .line 1555
    :cond_0
    if-ne v2, p1, :cond_1

    move v6, v3

    :cond_1
    invoke-virtual {v7, v6}, Landroid/view/View;->setVisibility(I)V

    .line 1553
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1557
    :cond_2
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->updatePill:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 1558
    if-nez p1, :cond_3

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity;->pendingUpdate:Lcom/ajmal/ajuone/UpdateManager$Info;

    if-eqz v2, :cond_3

    move v6, v3

    :cond_3
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1560
    :cond_4
    aget-object v0, v1, p1

    .line 1561
    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_5

    if-eqz p2, :cond_5

    .line 1562
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/view/View;->setAlpha(F)V

    .line 1563
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    .line 1564
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v6, 0x104

    invoke-virtual {p2, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 1565
    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1567
    :cond_5
    move p2, v3

    :goto_2
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->navIcons:[Lcom/ajmal/ajuone/IconView;

    array-length v2, v0

    if-ge p2, v2, :cond_c

    .line 1568
    aget-object v0, v0, p2

    if-nez v0, :cond_6

    goto :goto_8

    .line 1569
    :cond_6
    if-ne p2, p1, :cond_7

    move v2, v4

    goto :goto_3

    :cond_7
    move v2, v3

    .line 1570
    :goto_3
    const v6, -0xb01c3f

    const v7, -0xa49787

    if-eqz v2, :cond_8

    move v8, v6

    goto :goto_4

    :cond_8
    move v8, v7

    :goto_4
    invoke-virtual {v0, v8}, Lcom/ajmal/ajuone/IconView;->setColor(I)V

    .line 1571
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->navLabels:[Landroid/widget/TextView;

    aget-object v0, v0, p2

    if-eqz v2, :cond_9

    goto :goto_5

    :cond_9
    move v6, v7

    :goto_5
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1572
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->navItems:[Landroid/widget/LinearLayout;

    aget-object v0, v0, p2

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v6, 0x3f866666    # 1.05f

    if-eqz v2, :cond_a

    move v7, v6

    goto :goto_6

    :cond_a
    move v7, v1

    :goto_6
    invoke-virtual {v0, v7}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v2, :cond_b

    goto :goto_7

    :cond_b
    move v6, v1

    :goto_7
    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v6, 0xb4

    invoke-virtual {v0, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1567
    :goto_8
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 1574
    :cond_c
    if-ne p1, v4, :cond_d

    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->briefScreen:Lcom/ajmal/ajuone/BriefScreen;

    if-eqz p2, :cond_d

    invoke-virtual {p2}, Lcom/ajmal/ajuone/BriefScreen;->refresh()V

    .line 1575
    :cond_d
    if-ne p1, v5, :cond_e

    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->notesScreen:Lcom/ajmal/ajuone/NotesScreen;

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Lcom/ajmal/ajuone/NotesScreen;->refresh()V

    .line 1576
    :cond_e
    return-void
.end method

.method private showUpdateDialog(Lcom/ajmal/ajuone/UpdateManager$Info;)V
    .locals 14

    .line 1289
    new-instance v8, Landroid/app/Dialog;

    invoke-direct {v8, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1290
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1291
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1292
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1293
    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v9, v2, v3, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1294
    const v1, -0xe1d9cc

    const/high16 v2, 0x41c00000    # 24.0f

    const v3, -0xe9e4da

    invoke-static {v3, v1, v2, v0, p0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1296
    const v0, -0x161008

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->displayBold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    const-string v2, "Update available"

    const/high16 v3, 0x41980000    # 19.0f

    invoke-static {p0, v2, v3, v0, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 1297
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1298
    iget-object v0, p1, Lcom/ajmal/ajuone/UpdateManager$Info;->versionName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Version "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 you have 2.0.1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1299
    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    .line 1298
    const/high16 v2, 0x41480000    # 12.5f

    const v3, -0x726450

    invoke-static {p0, v0, v2, v3, v1}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 1300
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v10, 0x0

    invoke-virtual {v0, v10, v1, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1301
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1302
    iget-object v0, p1, Lcom/ajmal/ajuone/UpdateManager$Info;->notes:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_0

    .line 1303
    iget-object v0, p1, Lcom/ajmal/ajuone/UpdateManager$Info;->notes:Ljava/lang/String;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-static {p0, v0, v2, v3, v5}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 1304
    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1305
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v10, v2, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1306
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1309
    :cond_0
    new-instance v5, Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    const v2, 0x1010078

    invoke-direct {v5, p0, v0, v2}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 1310
    const/16 v0, 0x64

    invoke-virtual {v5, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 1311
    invoke-virtual {v5, v10}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1312
    const/16 v0, 0x8

    invoke-virtual {v5, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1313
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v0, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1314
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1315
    invoke-virtual {v9, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1317
    const v0, -0xa49787

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    const-string v3, ""

    const/high16 v6, 0x41380000    # 11.5f

    invoke-static {p0, v3, v6, v0, v2}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    .line 1318
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {p0, v0}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v6, v10, v0, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1319
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1321
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1322
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1323
    invoke-static {p0, v4}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v10, v2, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1324
    const-string v2, "Later"

    invoke-direct {p0, v2}, Lcom/ajmal/ajuone/MainActivity;->outlineButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 1325
    new-instance v2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v2, v8}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda21;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1326
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v2, v10, v11, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1327
    const-string v2, "Update"

    const v4, -0xb01c3f

    invoke-direct {p0, v2, v4}, Lcom/ajmal/ajuone/MainActivity;->primaryButton(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v12

    .line 1328
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v11, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1329
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1330
    invoke-virtual {v0, v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1331
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1333
    new-instance v13, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;

    move-object v0, v13

    move-object v1, p0

    move-object v2, v12

    move-object v4, v5

    move-object v5, v6

    move-object v6, p1

    move-object v7, v8

    invoke-direct/range {v0 .. v7}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/ajmal/ajuone/MainActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Lcom/ajmal/ajuone/UpdateManager$Info;Landroid/app/Dialog;)V

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1369
    invoke-virtual {v8, v9}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1370
    invoke-virtual {v8}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 1371
    if-eqz p1, :cond_1

    .line 1372
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, v10}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1373
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 1374
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1375
    const v1, 0x3f266666    # 0.65f

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 1376
    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1378
    :cond_1
    invoke-virtual {v8}, Landroid/app/Dialog;->show()V

    .line 1379
    invoke-virtual {v8}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 1380
    if-eqz p1, :cond_2

    .line 1381
    invoke-virtual {p0}, Lcom/ajmal/ajuone/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const v1, 0x3f666666    # 0.9f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-virtual {p1, v0, v11}, Landroid/view/Window;->setLayout(II)V

    .line 1383
    :cond_2
    return-void
.end method

.method private stamp(J)Ljava/lang/String;
    .locals 7

    .line 1076
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    const-string p1, ""

    return-object p1

    .line 1077
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    .line 1078
    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    const-string p1, "just now"

    return-object p1

    .line 1079
    :cond_1
    const-wide/32 v4, 0x36ee80

    cmp-long v6, v0, v4

    if-gez v6, :cond_2

    div-long/2addr v0, v2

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

    .line 1080
    :cond_2
    const-wide/32 v2, 0x5265c00

    cmp-long v2, v0, v2

    if-gez v2, :cond_3

    div-long/2addr v0, v4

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

    .line 1081
    :cond_3
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "d MMM, h:mm a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private stopStreaming()V
    .locals 1

    .line 717
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ajmal/ajuone/MainActivity;->cancelled:Z

    .line 718
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->api:Lcom/ajmal/ajuone/ApiClient;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/ApiClient;->cancel()V

    .line 719
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ajmal/ajuone/MainActivity;->busy:Z

    .line 720
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->updateSendButton()V

    .line 721
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->removeTyping()V

    .line 722
    const-string v0, "Stopped"

    invoke-virtual {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 723
    return-void
.end method

.method private testConnection()V
    .locals 4

    .line 960
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->saveSettings()V

    .line 961
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->testResult:Landroid/widget/TextView;

    const v1, -0x726450

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 962
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->testResult:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->api:Lcom/ajmal/ajuone/ApiClient;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/ApiClient;->root()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Testing "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 963
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda28;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 977
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 978
    return-void
.end method

.method private timeOf(J)Ljava/lang/String;
    .locals 3

    .line 457
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "h:mm a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private typingIndicator()Landroid/view/View;
    .locals 8

    .line 679
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 680
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 681
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 682
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 683
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 684
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 685
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {p0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v4, v6, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 686
    const/high16 v4, 0x41900000    # 18.0f

    const/4 v5, 0x1

    const v6, -0xeeeae2

    const v7, -0xe1d9cc

    invoke-static {v6, v7, v4, v5, p0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 687
    new-instance v4, Lcom/ajmal/ajuone/TypingDots;

    invoke-direct {v4, p0}, Lcom/ajmal/ajuone/TypingDots;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 688
    const v4, -0xa49787

    invoke-static {p0}, Lcom/ajmal/ajuone/Ui;->body(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    const-string v6, "thinking"

    const/high16 v7, 0x41300000    # 11.0f

    invoke-static {p0, v6, v7, v4, v5}, Lcom/ajmal/ajuone/Ui;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 689
    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {p0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v5, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 690
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 691
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 692
    const/high16 v5, 0x420c0000    # 35.0f

    invoke-static {p0, v5}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 693
    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 694
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 695
    invoke-static {p0, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 696
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 697
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 698
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 699
    return-object v0
.end method

.method private updateSendButton()V
    .locals 4

    .line 710
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->sendIcon:Lcom/ajmal/ajuone/IconView;

    if-nez v0, :cond_0

    return-void

    .line 711
    :cond_0
    iget-boolean v1, p0, Lcom/ajmal/ajuone/MainActivity;->busy:Z

    if-eqz v1, :cond_1

    const/16 v1, 0xa

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :goto_0
    invoke-virtual {v0, v1}, Lcom/ajmal/ajuone/IconView;->setIcon(I)V

    .line 712
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->sendButton:Landroid/view/View;

    iget-boolean v1, p0, Lcom/ajmal/ajuone/MainActivity;->busy:Z

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    goto :goto_1

    :cond_2
    const v1, 0x3ee66666    # 0.45f

    goto :goto_2

    :cond_3
    :goto_1
    move v1, v2

    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 713
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->sendButton:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-boolean v1, p0, Lcom/ajmal/ajuone/MainActivity;->busy:Z

    const v3, 0x3f70a3d7    # 0.94f

    if-eqz v1, :cond_4

    move v1, v3

    goto :goto_3

    :cond_4
    move v1, v2

    :goto_3
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-boolean v1, p0, Lcom/ajmal/ajuone/MainActivity;->busy:Z

    if-eqz v1, :cond_5

    move v2, v3

    :cond_5
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x8c

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 714
    return-void
.end method


# virtual methods
.method public copy(Ljava/lang/String;)V
    .locals 2

    .line 465
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 466
    if-eqz v0, :cond_0

    const-string v1, "Aju One"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 467
    :cond_0
    const-string p1, "Copied"

    invoke-virtual {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 468
    return-void
.end method

.method public ensureNotificationPermission()V
    .locals 2

    .line 1598
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 1599
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 1600
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2b

    invoke-virtual {p0, v0, v1}, Lcom/ajmal/ajuone/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 1602
    :cond_0
    return-void
.end method

.method synthetic lambda$addBubble$9$com-ajmal-ajuone-MainActivity(Ljava/lang/String;Landroid/view/View;)Z
    .locals 0

    .line 423
    invoke-virtual {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->copy(Ljava/lang/String;)V

    .line 424
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildChat$0$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 168
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->newChat()V

    return-void
.end method

.method synthetic lambda$buildChat$1$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 169
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->openHistory()V

    return-void
.end method

.method synthetic lambda$buildChat$2$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 170
    invoke-virtual {p0}, Lcom/ajmal/ajuone/MainActivity;->openSettings()V

    return-void
.end method

.method synthetic lambda$buildChat$3$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 4

    .line 195
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/Store;->mode()Ljava/lang/String;

    move-result-object p1

    .line 196
    const-string v0, "auto"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "chat"

    if-eqz v1, :cond_0

    move-object p1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "lookup"

    goto :goto_0

    :cond_1
    move-object p1, v0

    .line 197
    :goto_0
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1, p1}, Lcom/ajmal/ajuone/Store;->setMode(Ljava/lang/String;)V

    .line 198
    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->modeChip:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->modeLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "Auto: lookups go to the tool route"

    goto :goto_1

    .line 200
    :cond_2
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "Chat only: no web lookups"

    goto :goto_1

    :cond_3
    const-string p1, "Lookup: web, weather, pages, translation"

    .line 199
    :goto_1
    invoke-virtual {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 201
    return-void
.end method

.method synthetic lambda$buildChat$4$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 205
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/Store;->lang()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ml"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    .line 206
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    if-eqz p1, :cond_0

    const-string v1, "en-IN"

    goto :goto_0

    :cond_0
    const-string v1, "ml-IN"

    :goto_0
    invoke-virtual {v0, v1}, Lcom/ajmal/ajuone/Store;->setLang(Ljava/lang/String;)V

    .line 207
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->langChip:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const-string v1, "EN"

    goto :goto_1

    :cond_1
    const-string v1, "ML"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    if-eqz p1, :cond_2

    const-string p1, "Voice language: English"

    goto :goto_2

    :cond_2
    const-string p1, "Voice language: Malayalam"

    :goto_2
    invoke-virtual {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 209
    return-void
.end method

.method synthetic lambda$buildChat$5$com-ajmal-ajuone-MainActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 255
    const/4 p1, 0x4

    if-eq p2, p1, :cond_1

    if-eqz p3, :cond_0

    .line 256
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 p2, 0x42

    if-ne p1, p2, :cond_0

    .line 257
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 261
    :cond_0
    const/4 p1, 0x0

    return p1

    .line 258
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->send()V

    .line 259
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildChat$6$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 270
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->onMic()V

    return-void
.end method

.method synthetic lambda$buildChat$7$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 280
    iget-boolean p1, p0, Lcom/ajmal/ajuone/MainActivity;->busy:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->stopStreaming()V

    goto :goto_0

    .line 281
    :cond_0
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->send()V

    .line 282
    :goto_0
    return-void
.end method

.method synthetic lambda$buildScreens$42$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1505
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->pendingUpdate:Lcom/ajmal/ajuone/UpdateManager$Info;

    if-eqz p1, :cond_0

    invoke-direct {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->showUpdateDialog(Lcom/ajmal/ajuone/UpdateManager$Info;)V

    .line 1506
    :cond_0
    return-void
.end method

.method synthetic lambda$buildSettings$13$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 766
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->saveSettings()V

    return-void
.end method

.method synthetic lambda$buildSettings$14$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 769
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->testConnection()V

    return-void
.end method

.method synthetic lambda$buildSettings$15$com-ajmal-ajuone-MainActivity(Landroid/widget/TextView;)V
    .locals 5

    .line 791
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->voiceOn()Z

    move-result v0

    .line 792
    if-eqz v0, :cond_0

    const-string v1, "On"

    goto :goto_0

    :cond_0
    const-string v1, "Off"

    :goto_0
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 793
    if-eqz v0, :cond_1

    const v1, -0xf9ece6

    goto :goto_1

    :cond_1
    const v1, -0x726450

    :goto_1
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 794
    const v1, -0xb01c3f

    const/high16 v2, 0x41900000    # 18.0f

    if-eqz v0, :cond_2

    const v0, -0xdd2c12

    invoke-static {v1, v0, v2, p0}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_2

    .line 795
    :cond_2
    const v0, -0xe1d9cc

    const/4 v3, 0x1

    const v4, -0xeeeae2

    invoke-static {v4, v0, v2, v3, p0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    :goto_2
    const v2, 0x3e4ccccd    # 0.2f

    invoke-static {v1, v2}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v1

    .line 794
    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 796
    return-void
.end method

.method synthetic lambda$buildSettings$16$com-ajmal-ajuone-MainActivity([Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 1

    .line 799
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p2}, Lcom/ajmal/ajuone/Store;->voiceOn()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, v0}, Lcom/ajmal/ajuone/Store;->setVoiceOn(Z)V

    .line 800
    const/4 p2, 0x0

    aget-object p1, p1, p2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 801
    return-void
.end method

.method synthetic lambda$buildSettings$17$com-ajmal-ajuone-MainActivity([Ljava/lang/String;[Landroid/widget/TextView;)V
    .locals 8

    .line 816
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->replyLang()Ljava/lang/String;

    move-result-object v0

    .line 817
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_2

    .line 818
    aget-object v2, p1, v1

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 819
    aget-object v3, p2, v1

    .line 820
    if-eqz v2, :cond_0

    const v4, -0xf9ece6

    goto :goto_1

    :cond_0
    const v4, -0x726450

    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 821
    const v4, -0xb01c3f

    const/high16 v5, 0x41800000    # 16.0f

    if-eqz v2, :cond_1

    .line 822
    const v2, -0xdd2c12

    invoke-static {v4, v2, v5, p0}, Lcom/ajmal/ajuone/Ui;->gradient(IIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const/4 v4, -0x1

    const v5, 0x3e99999a    # 0.3f

    invoke-static {v4, v5}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v4

    invoke-static {v2, v4}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    goto :goto_2

    .line 823
    :cond_1
    const v2, -0xeeeae2

    const v6, -0xe1d9cc

    const/4 v7, 0x1

    invoke-static {v2, v6, v5, v7, p0}, Lcom/ajmal/ajuone/Ui;->roundStroke(IIFILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const v5, 0x3df5c28f    # 0.12f

    invoke-static {v4, v5}, Lcom/ajmal/ajuone/Ui;->alpha(IF)I

    move-result v4

    invoke-static {v2, v4}, Lcom/ajmal/ajuone/Ui;->ripple(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 821
    :goto_2
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 817
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 825
    :cond_2
    return-void
.end method

.method synthetic lambda$buildSettings$18$com-ajmal-ajuone-MainActivity(Ljava/lang/String;[Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 832
    iget-object p3, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p3, p1}, Lcom/ajmal/ajuone/Store;->setReplyLang(Ljava/lang/String;)V

    .line 833
    const/4 p1, 0x0

    aget-object p1, p2, p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 834
    return-void
.end method

.method synthetic lambda$buildSettings$19$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 853
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->checkUpdates(Z)V

    return-void
.end method

.method synthetic lambda$buildSettings$20$com-ajmal-ajuone-MainActivity()V
    .locals 1

    .line 870
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->clearAll()V

    .line 871
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->renderCurrentConversation()V

    .line 872
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->refreshStatus()V

    .line 873
    const-string v0, "Chats cleared"

    invoke-virtual {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 874
    return-void
.end method

.method synthetic lambda$buildSettings$21$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 3

    .line 867
    new-instance p1, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {p1, p0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    const-string v0, "Clear all chats?"

    const-string v1, "Every saved conversation on this phone is deleted. This cannot be undone."

    const-string v2, "Clear"

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/ajmal/ajuone/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$buildSplash$30$com-ajmal-ajuone-MainActivity()V
    .locals 2

    .line 1123
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->splash:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1124
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->splash:Landroid/view/View;

    .line 1125
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->hasKey()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1126
    invoke-virtual {p0}, Lcom/ajmal/ajuone/MainActivity;->openSettings()V

    .line 1127
    const-string v0, "Paste your device key, then tap Test connection"

    invoke-virtual {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 1129
    :cond_0
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->maybeAutoUpdateCheck()V

    .line 1131
    :goto_0
    return-void
.end method

.method synthetic lambda$buildSplash$31$com-ajmal-ajuone-MainActivity()V
    .locals 3

    .line 1122
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->splash:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x140

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ajmal/ajuone/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1131
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1132
    return-void
.end method

.method synthetic lambda$checkUpdates$32$com-ajmal-ajuone-MainActivity(Lcom/ajmal/ajuone/UpdateManager$Info;Z)V
    .locals 3

    .line 1256
    iget-object v0, p1, Lcom/ajmal/ajuone/UpdateManager$Info;->error:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/ajmal/ajuone/UpdateManager$Info;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1257
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->updateResult:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 1258
    const v1, -0x726450

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1259
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->updateResult:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/ajmal/ajuone/UpdateManager$Info;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1261
    :cond_0
    if-eqz p2, :cond_1

    iget-object p1, p1, Lcom/ajmal/ajuone/UpdateManager$Info;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 1262
    :cond_1
    return-void

    .line 1264
    :cond_2
    iget-boolean v0, p1, Lcom/ajmal/ajuone/UpdateManager$Info;->available:Z

    if-eqz v0, :cond_5

    .line 1265
    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->pendingUpdate:Lcom/ajmal/ajuone/UpdateManager$Info;

    .line 1266
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->updatePill:Landroid/widget/TextView;

    if-eqz p2, :cond_3

    .line 1267
    iget-object v0, p1, Lcom/ajmal/ajuone/UpdateManager$Info;->versionName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Update "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ready"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1268
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->updatePill:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1269
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->updatePill:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1270
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->updatePill:Landroid/widget/TextView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 1271
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->updatePill:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p2, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v0, 0x118

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1273
    :cond_3
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->updateResult:Landroid/widget/TextView;

    if-eqz p2, :cond_4

    .line 1274
    const v0, -0xb01c3f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1275
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->updateResult:Landroid/widget/TextView;

    iget-object v0, p1, Lcom/ajmal/ajuone/UpdateManager$Info;->versionName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Version "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " is available."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1277
    :cond_4
    invoke-direct {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->showUpdateDialog(Lcom/ajmal/ajuone/UpdateManager$Info;)V

    goto :goto_0

    .line 1279
    :cond_5
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->updateResult:Landroid/widget/TextView;

    if-eqz p1, :cond_6

    .line 1280
    const v0, -0xb52180

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1281
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->updateResult:Landroid/widget/TextView;

    const-string v0, "You are on the latest version (2.0.1)."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1283
    :cond_6
    if-eqz p2, :cond_7

    const-string p1, "Already up to date"

    invoke-virtual {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 1285
    :cond_7
    :goto_0
    return-void
.end method

.method synthetic lambda$checkUpdates$33$com-ajmal-ajuone-MainActivity(ZLcom/ajmal/ajuone/UpdateManager$Info;)V
    .locals 1

    .line 1255
    new-instance v0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0, p2, p1}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/ajmal/ajuone/MainActivity;Lcom/ajmal/ajuone/UpdateManager$Info;Z)V

    invoke-virtual {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$closeHistory$29$com-ajmal-ajuone-MainActivity()V
    .locals 2

    .line 1072
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->historyPanel:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$closeSettings$25$com-ajmal-ajuone-MainActivity()V
    .locals 2

    .line 992
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->settingsPanel:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$confirmCall$45$com-ajmal-ajuone-MainActivity(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 7

    .line 1748
    const/16 p5, 0x8

    invoke-virtual {p1, p5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1749
    invoke-static {p0, p2, p3}, Lcom/ajmal/ajuone/DeviceActions;->placeCall(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1750
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    const-string p3, "a"

    const-string p5, "device"

    invoke-virtual {p2, p4, p3, p1, p5}, Lcom/ajmal/ajuone/Store;->addMessage(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1751
    const-string v1, "a"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 1752
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p2}, Lcom/ajmal/ajuone/Store;->voiceOn()Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    const-string p3, "ml"

    invoke-virtual {p2, p1, p3}, Lcom/ajmal/ajuone/SpeechHelper;->speak(Ljava/lang/String;Ljava/lang/String;)V

    .line 1753
    :cond_0
    return-void
.end method

.method synthetic lambda$confirmCall$46$com-ajmal-ajuone-MainActivity(Landroid/widget/LinearLayout;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 7

    .line 1755
    const/16 p3, 0x8

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1756
    const-string v2, "\u0d36\u0d30\u0d3f, \u0d35\u0d3f\u0d33\u0d3f\u0d15\u0d4d\u0d15\u0d41\u0d28\u0d4d\u0d28\u0d3f\u0d32\u0d4d\u0d32."

    .line 1757
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    const-string p3, "a"

    const-string v0, "device"

    invoke-virtual {p1, p2, p3, v2, v0}, Lcom/ajmal/ajuone/Store;->addMessage(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1758
    const-string v1, "a"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/ajmal/ajuone/MainActivity;->addBubble(Ljava/lang/String;Ljava/lang/String;JZZ)Landroid/view/View;

    .line 1759
    return-void
.end method

.method synthetic lambda$finishReply$12$com-ajmal-ajuone-MainActivity(Landroid/widget/TextView;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 653
    iget-object p3, p0, Lcom/ajmal/ajuone/MainActivity;->messageList:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 654
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->pendingUserText:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/ajmal/ajuone/MainActivity;->runRequest(Ljava/lang/String;Ljava/lang/String;)V

    .line 655
    return-void
.end method

.method synthetic lambda$navItem$43$com-ajmal-ajuone-MainActivity(ILandroid/view/View;)V
    .locals 0

    .line 1543
    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lcom/ajmal/ajuone/MainActivity;->showTab(IZ)V

    return-void
.end method

.method synthetic lambda$openHistory$26$com-ajmal-ajuone-MainActivity(Lorg/json/JSONObject;)V
    .locals 2

    .line 1048
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ajmal/ajuone/Store;->delete(Ljava/lang/String;)V

    .line 1049
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->openHistory()V

    .line 1050
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->renderCurrentConversation()V

    .line 1051
    return-void
.end method

.method synthetic lambda$openHistory$27$com-ajmal-ajuone-MainActivity(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 2

    .line 1046
    new-instance p2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda37;

    invoke-direct {p2, p0, p1}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda37;-><init>(Lcom/ajmal/ajuone/MainActivity;Lorg/json/JSONObject;)V

    const-string p1, "Delete this chat?"

    const-string v0, "This conversation is removed from the phone."

    const-string v1, "Delete"

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/ajmal/ajuone/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$openHistory$28$com-ajmal-ajuone-MainActivity(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 1

    .line 1055
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/ajmal/ajuone/Store;->setCurrent(Ljava/lang/String;)V

    .line 1056
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->renderCurrentConversation()V

    .line 1057
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->closeHistory()V

    .line 1058
    return-void
.end method

.method synthetic lambda$retryWithLookup$44$com-ajmal-ajuone-MainActivity(Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V
    .locals 1

    .line 1706
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->api:Lcom/ajmal/ajuone/ApiClient;

    invoke-virtual {v0, p1, p2}, Lcom/ajmal/ajuone/ApiClient;->agent(Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V

    return-void
.end method

.method synthetic lambda$runRequest$11$com-ajmal-ajuone-MainActivity(Ljava/lang/String;Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V
    .locals 1

    .line 592
    const-string v0, "lookup"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->api:Lcom/ajmal/ajuone/ApiClient;

    invoke-virtual {p1, p2, p3}, Lcom/ajmal/ajuone/ApiClient;->agent(Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V

    goto :goto_0

    .line 593
    :cond_0
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->api:Lcom/ajmal/ajuone/ApiClient;

    invoke-virtual {p1, p2, p3}, Lcom/ajmal/ajuone/ApiClient;->chat(Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V

    .line 594
    :goto_0
    return-void
.end method

.method synthetic lambda$scrollToBottom$10$com-ajmal-ajuone-MainActivity()V
    .locals 2

    .line 461
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->scroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method synthetic lambda$showEmptyState$8$com-ajmal-ajuone-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 373
    invoke-virtual {p0}, Lcom/ajmal/ajuone/MainActivity;->openSettings()V

    return-void
.end method

.method synthetic lambda$showUpdateDialog$36$com-ajmal-ajuone-MainActivity(Landroid/widget/ProgressBar;Landroid/widget/TextView;IJJ)V
    .locals 9

    .line 1344
    new-instance v8, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;

    move-object v0, v8

    move v1, p3

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p6

    move-wide v6, p4

    invoke-direct/range {v0 .. v7}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda17;-><init>(ILandroid/widget/ProgressBar;Landroid/widget/TextView;JJ)V

    move-object v0, p0

    invoke-virtual {p0, v8}, Lcom/ajmal/ajuone/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showUpdateDialog$37$com-ajmal-ajuone-MainActivity(Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/io/File;Landroid/app/Dialog;)V
    .locals 2

    .line 1350
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 1351
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1352
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1353
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1354
    invoke-virtual {p4, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1355
    return-void

    .line 1357
    :cond_0
    invoke-static {p0, p5}, Lcom/ajmal/ajuone/UpdateManager;->isGenuine(Landroid/content/Context;Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1358
    const-string p1, "This update is not signed with the app\'s key. Install cancelled."

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1359
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1360
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1361
    invoke-virtual {p4, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1362
    return-void

    .line 1364
    :cond_1
    invoke-virtual {p6}, Landroid/app/Dialog;->dismiss()V

    .line 1365
    invoke-static {p0, p5}, Lcom/ajmal/ajuone/UpdateManager;->install(Landroid/content/Context;Ljava/io/File;)V

    .line 1366
    return-void
.end method

.method synthetic lambda$showUpdateDialog$38$com-ajmal-ajuone-MainActivity(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Dialog;Ljava/io/File;Ljava/lang/String;)V
    .locals 9

    .line 1349
    new-instance v8, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda3;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p6

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p5

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/io/File;Landroid/app/Dialog;)V

    invoke-virtual {p0, v8}, Lcom/ajmal/ajuone/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showUpdateDialog$39$com-ajmal-ajuone-MainActivity(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Lcom/ajmal/ajuone/UpdateManager$Info;Landroid/app/Dialog;Landroid/view/View;)V
    .locals 6

    .line 1334
    invoke-static {p0}, Lcom/ajmal/ajuone/UpdateManager;->canInstall(Landroid/content/Context;)Z

    move-result p7

    if-nez p7, :cond_0

    .line 1335
    const-string p1, "Allow installs for Aju One, then tap Update again"

    invoke-virtual {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 1336
    invoke-static {p0}, Lcom/ajmal/ajuone/UpdateManager;->openInstallPermission(Landroid/content/Context;)V

    .line 1337
    return-void

    .line 1339
    :cond_0
    const/4 p7, 0x0

    invoke-virtual {p1, p7}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1340
    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1341
    invoke-virtual {p2, p7}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1342
    invoke-virtual {p3, p7}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1343
    const-string p7, "Downloading\u2026"

    invoke-virtual {p4, p7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1344
    new-instance p7, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {p7, p0, p3, p4}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda24;-><init>(Lcom/ajmal/ajuone/MainActivity;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    new-instance p3, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;

    move-object v0, p3

    move-object v1, p0

    move-object v2, p4

    move-object v3, p1

    move-object v4, p2

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda25;-><init>(Lcom/ajmal/ajuone/MainActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Dialog;)V

    invoke-static {p0, p5, p7, p3}, Lcom/ajmal/ajuone/UpdateManager;->download(Landroid/content/Context;Lcom/ajmal/ajuone/UpdateManager$Info;Lcom/ajmal/ajuone/UpdateManager$ProgressCb;Lcom/ajmal/ajuone/UpdateManager$DoneCb;)V

    .line 1367
    return-void
.end method

.method synthetic lambda$testConnection$23$com-ajmal-ajuone-MainActivity(Lcom/ajmal/ajuone/ApiClient$Health;Ljava/lang/String;)V
    .locals 2

    .line 967
    iget-boolean v0, p1, Lcom/ajmal/ajuone/ApiClient$Health;->ok:Z

    if-eqz v0, :cond_3

    .line 968
    iget-object v0, p1, Lcom/ajmal/ajuone/ApiClient$Health;->model:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    if-nez p2, :cond_1

    move-object p2, v1

    goto :goto_0

    :cond_0
    iget-object p2, p1, Lcom/ajmal/ajuone/ApiClient$Health;->model:Ljava/lang/String;

    .line 969
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->testResult:Landroid/widget/TextView;

    const v0, -0xb52180

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 970
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->testResult:Landroid/widget/TextView;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " Model: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Connected."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 971
    goto :goto_2

    .line 972
    :cond_3
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->testResult:Landroid/widget/TextView;

    const v0, -0x9495

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 973
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->testResult:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/ajmal/ajuone/ApiClient$Health;->error:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 975
    :goto_2
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->refreshStatus()V

    .line 976
    return-void
.end method

.method synthetic lambda$testConnection$24$com-ajmal-ajuone-MainActivity()V
    .locals 3

    .line 964
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->api:Lcom/ajmal/ajuone/ApiClient;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/ApiClient;->health()Lcom/ajmal/ajuone/ApiClient$Health;

    move-result-object v0

    .line 965
    iget-boolean v1, v0, Lcom/ajmal/ajuone/ApiClient$Health;->ok:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->api:Lcom/ajmal/ajuone/ApiClient;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/ApiClient;->models()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 966
    :goto_0
    new-instance v2, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0, v1}, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/ajmal/ajuone/MainActivity;Lcom/ajmal/ajuone/ApiClient$Health;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/ajmal/ajuone/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 977
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 1447
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->settingsPanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 1448
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->closeSettings()V

    .line 1449
    return-void

    .line 1451
    :cond_0
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->historyPanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 1452
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->closeHistory()V

    .line 1453
    return-void

    .line 1455
    :cond_1
    iget-boolean v0, p0, Lcom/ajmal/ajuone/MainActivity;->listening:Z

    if-eqz v0, :cond_2

    .line 1456
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    invoke-virtual {v0}, Lcom/ajmal/ajuone/SpeechHelper;->stop()V

    .line 1457
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ajmal/ajuone/MainActivity;->listening:Z

    .line 1458
    invoke-direct {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->paintMic(Z)V

    .line 1459
    return-void

    .line 1461
    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 1462
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 111
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 112
    new-instance p1, Lcom/ajmal/ajuone/Store;

    invoke-direct {p1, p0}, Lcom/ajmal/ajuone/Store;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    .line 113
    new-instance v0, Lcom/ajmal/ajuone/ApiClient;

    invoke-virtual {p1}, Lcom/ajmal/ajuone/Store;->baseUrl()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/Store;->apiKey()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/ajmal/ajuone/ApiClient;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->api:Lcom/ajmal/ajuone/ApiClient;

    .line 114
    invoke-virtual {p0}, Lcom/ajmal/ajuone/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p1, p1

    const v0, 0x3f47ae14    # 0.78f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/ajmal/ajuone/MainActivity;->bubbleMax:I

    .line 116
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->root:Landroid/widget/FrameLayout;

    .line 117
    const v0, -0xf8f7f4

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 118
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v0, Lcom/ajmal/ajuone/AuroraView;

    invoke-direct {v0, p0}, Lcom/ajmal/ajuone/AuroraView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->setContentView(Landroid/view/View;)V

    .line 121
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->contentColumn:Landroid/widget/LinearLayout;

    .line 122
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 123
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->contentColumn:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->contentArea:Landroid/widget/FrameLayout;

    .line 125
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->contentColumn:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance p1, Lcom/ajmal/ajuone/NotesStore;

    invoke-direct {p1, p0}, Lcom/ajmal/ajuone/NotesStore;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->notesStore:Lcom/ajmal/ajuone/NotesStore;

    .line 128
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->buildChat()V

    .line 129
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->buildScreens()V

    .line 130
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->buildNav()V

    .line 131
    invoke-direct {p0, v4, v4}, Lcom/ajmal/ajuone/MainActivity;->showTab(IZ)V

    .line 132
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->buildSettings()V

    .line 133
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->buildHistory()V

    .line 134
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->buildSplash()V

    .line 136
    new-instance p1, Lcom/ajmal/ajuone/SpeechHelper;

    invoke-direct {p1, p0}, Lcom/ajmal/ajuone/SpeechHelper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    .line 137
    invoke-virtual {p1, p0}, Lcom/ajmal/ajuone/SpeechHelper;->setListener(Lcom/ajmal/ajuone/SpeechHelper$Listener;)V

    .line 139
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->renderCurrentConversation()V

    .line 140
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->refreshStatus()V

    .line 141
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 1473
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ajmal/ajuone/SpeechHelper;->shutdown()V

    .line 1474
    :cond_0
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->api:Lcom/ajmal/ajuone/ApiClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/ajmal/ajuone/ApiClient;->cancel()V

    .line 1475
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 1476
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 1222
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->paintMic(Z)V

    .line 1223
    invoke-virtual {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 1224
    return-void
.end method

.method public onFinal(Ljava/lang/String;)V
    .locals 2

    .line 1214
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1215
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 1216
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ajmal/ajuone/MainActivity;->paintMic(Z)V

    .line 1217
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->send()V

    .line 1218
    :cond_0
    return-void
.end method

.method public onLevel(F)V
    .locals 1

    .line 1234
    iget-boolean v0, p0, Lcom/ajmal/ajuone/MainActivity;->listening:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->micIcon:Lcom/ajmal/ajuone/IconView;

    if-eqz v0, :cond_0

    .line 1235
    const v0, 0x3e6147ae    # 0.22f

    mul-float/2addr p1, v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p1, v0

    .line 1236
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->micIcon:Lcom/ajmal/ajuone/IconView;

    invoke-virtual {v0, p1}, Lcom/ajmal/ajuone/IconView;->setScaleX(F)V

    .line 1237
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->micIcon:Lcom/ajmal/ajuone/IconView;

    invoke-virtual {v0, p1}, Lcom/ajmal/ajuone/IconView;->setScaleY(F)V

    .line 1239
    :cond_0
    return-void
.end method

.method public onListening(Z)V
    .locals 0

    .line 1228
    iput-boolean p1, p0, Lcom/ajmal/ajuone/MainActivity;->listening:Z

    .line 1229
    invoke-direct {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->paintMic(Z)V

    .line 1230
    return-void
.end method

.method public onPartial(Ljava/lang/String;)V
    .locals 1

    .line 1208
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1209
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 1210
    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 1466
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 1467
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ajmal/ajuone/Store;->save()V

    .line 1468
    :cond_0
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/ajmal/ajuone/SpeechHelper;->stopSpeaking()V

    .line 1469
    :cond_1
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 1181
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 1182
    const/16 p2, 0x2a

    if-ne p1, p2, :cond_3

    .line 1183
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->pendingCommand:Lcom/ajmal/ajuone/DeviceActions$Command;

    if-eqz p1, :cond_2

    .line 1184
    nop

    .line 1185
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->pendingCommand:Lcom/ajmal/ajuone/DeviceActions$Command;

    .line 1186
    invoke-direct {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->permissionsFor(Lcom/ajmal/ajuone/DeviceActions$Command;)[Ljava/lang/String;

    move-result-object p2

    .line 1187
    if-eqz p2, :cond_1

    invoke-direct {p0, p2}, Lcom/ajmal/ajuone/MainActivity;->hasAll([Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 1192
    :cond_0
    const-string p1, "That command needs a permission this phone did not grant"

    invoke-virtual {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_1

    .line 1188
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/ajmal/ajuone/MainActivity;->hideKeyboard()V

    .line 1189
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->input:Landroid/widget/EditText;

    const-string p3, ""

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1190
    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->pendingCommandText:Ljava/lang/String;

    invoke-direct {p0, p2, p1}, Lcom/ajmal/ajuone/MainActivity;->runDeviceCommand(Ljava/lang/String;Lcom/ajmal/ajuone/DeviceActions$Command;)V

    .line 1195
    :cond_2
    :goto_1
    return-void

    .line 1197
    :cond_3
    const/16 p2, 0x29

    if-ne p1, p2, :cond_5

    .line 1198
    array-length p1, p3

    if-lez p1, :cond_4

    const/4 p1, 0x0

    aget p1, p3, p1

    if-nez p1, :cond_4

    .line 1199
    iget-object p1, p0, Lcom/ajmal/ajuone/MainActivity;->speech:Lcom/ajmal/ajuone/SpeechHelper;

    iget-object p2, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {p2}, Lcom/ajmal/ajuone/Store;->lang()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ajmal/ajuone/SpeechHelper;->start(Ljava/lang/String;)V

    goto :goto_2

    .line 1201
    :cond_4
    const-string p1, "Microphone permission is needed for voice input"

    invoke-virtual {p0, p1}, Lcom/ajmal/ajuone/MainActivity;->toast(Ljava/lang/String;)V

    .line 1204
    :cond_5
    :goto_2
    return-void
.end method

.method public openSettings()V
    .locals 3

    .line 981
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->baseField:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity;->store:Lcom/ajmal/ajuone/Store;

    invoke-virtual {v1}, Lcom/ajmal/ajuone/Store;->baseUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 982
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->settingsPanel:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 983
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->settingsPanel:Landroid/view/View;

    invoke-virtual {p0}, Lcom/ajmal/ajuone/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 984
    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity;->settingsPanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x140

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 985
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 986
    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 1

    .line 1434
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1435
    return-void
.end method
