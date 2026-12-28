.class public Lcom/ajmal/ajuone/TypingDots;
.super Landroid/view/View;
.source "TypingDots.java"


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final paint:Landroid/graphics/Paint;

.field private phase:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 18
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 13
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ajmal/ajuone/TypingDots;->paint:Landroid/graphics/Paint;

    .line 19
    const v0, -0xb01c3f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 20
    return-void
.end method


# virtual methods
.method synthetic lambda$onAttachedToWindow$0$com-ajmal-ajuone-TypingDots(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 30
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/ajmal/ajuone/TypingDots;->phase:F

    .line 31
    invoke-virtual {p0}, Lcom/ajmal/ajuone/TypingDots;->invalidate()V

    .line 32
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 24
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 25
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/ajmal/ajuone/TypingDots;->anim:Landroid/animation/ValueAnimator;

    .line 26
    const-wide/16 v1, 0x44c

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 27
    iget-object v0, p0, Lcom/ajmal/ajuone/TypingDots;->anim:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 28
    iget-object v0, p0, Lcom/ajmal/ajuone/TypingDots;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 29
    iget-object v0, p0, Lcom/ajmal/ajuone/TypingDots;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/ajmal/ajuone/TypingDots$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/ajmal/ajuone/TypingDots$$ExternalSyntheticLambda0;-><init>(Lcom/ajmal/ajuone/TypingDots;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 33
    iget-object v0, p0, Lcom/ajmal/ajuone/TypingDots;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 34
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/ajmal/ajuone/TypingDots;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 39
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 40
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ajmal/ajuone/TypingDots;->anim:Landroid/animation/ValueAnimator;

    .line 42
    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 43
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 52
    invoke-virtual {p0}, Lcom/ajmal/ajuone/TypingDots;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x4059999a    # 3.4f

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    .line 53
    invoke-virtual {p0}, Lcom/ajmal/ajuone/TypingDots;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41080000    # 8.5f

    invoke-static {v1, v2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    .line 54
    invoke-virtual {p0}, Lcom/ajmal/ajuone/TypingDots;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 55
    invoke-virtual {p0}, Lcom/ajmal/ajuone/TypingDots;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v0

    .line 56
    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x3

    if-ge v4, v5, :cond_0

    .line 57
    iget v5, p0, Lcom/ajmal/ajuone/TypingDots;->phase:F

    float-to-double v5, v5

    const-wide v7, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    mul-double/2addr v5, v7

    int-to-double v7, v4

    const-wide v9, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v7, v9

    sub-double/2addr v5, v7

    .line 58
    const-wide/16 v7, 0x0

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    const-wide v7, 0x3fe4cccccccccccdL    # 0.65

    mul-double/2addr v5, v7

    const-wide v7, 0x3fd6666666666666L    # 0.35

    add-double/2addr v5, v7

    double-to-float v5, v5

    .line 59
    iget-object v6, p0, Lcom/ajmal/ajuone/TypingDots;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float/2addr v7, v5

    float-to-int v7, v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 60
    int-to-float v6, v4

    mul-float/2addr v6, v1

    add-float/2addr v6, v3

    const v7, 0x3eb33333    # 0.35f

    mul-float/2addr v5, v7

    const/high16 v7, 0x3f400000    # 0.75f

    add-float/2addr v5, v7

    mul-float/2addr v5, v0

    iget-object v7, p0, Lcom/ajmal/ajuone/TypingDots;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v2, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 56
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 62
    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 47
    invoke-virtual {p0}, Lcom/ajmal/ajuone/TypingDots;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x42380000    # 46.0f

    invoke-static {p1, p2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0}, Lcom/ajmal/ajuone/TypingDots;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x41b00000    # 22.0f

    invoke-static {p2, v0}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/ajmal/ajuone/TypingDots;->setMeasuredDimension(II)V

    .line 48
    return-void
.end method
