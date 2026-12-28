.class public Lcom/ajmal/ajuone/AuroraView;
.super Landroid/view/View;
.source "AuroraView.java"


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final paint:Landroid/graphics/Paint;

.field private phase:F

.field private radius:F

.field private final shaders:[Landroid/graphics/RadialGradient;

.field private final tints:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 24
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ajmal/ajuone/AuroraView;->paint:Landroid/graphics/Paint;

    .line 17
    const p1, -0x74a30a

    const v0, -0xe84770

    const v1, -0xdd2c12

    filled-new-array {v1, p1, v0}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/ajmal/ajuone/AuroraView;->tints:[I

    .line 18
    const/4 p1, 0x3

    new-array p1, p1, [Landroid/graphics/RadialGradient;

    iput-object p1, p0, Lcom/ajmal/ajuone/AuroraView;->shaders:[Landroid/graphics/RadialGradient;

    .line 19
    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/ajmal/ajuone/AuroraView;->radius:F

    .line 25
    const p1, -0xf8f7f4

    invoke-virtual {p0, p1}, Lcom/ajmal/ajuone/AuroraView;->setBackgroundColor(I)V

    .line 26
    return-void
.end method

.method private start()V
    .locals 3

    .line 51
    iget-object v0, p0, Lcom/ajmal/ajuone/AuroraView;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    return-void

    .line 52
    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/ajmal/ajuone/AuroraView;->anim:Landroid/animation/ValueAnimator;

    .line 53
    const-wide/16 v1, 0x6590

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 54
    iget-object v0, p0, Lcom/ajmal/ajuone/AuroraView;->anim:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 55
    iget-object v0, p0, Lcom/ajmal/ajuone/AuroraView;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 56
    iget-object v0, p0, Lcom/ajmal/ajuone/AuroraView;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/ajmal/ajuone/AuroraView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/ajmal/ajuone/AuroraView$$ExternalSyntheticLambda0;-><init>(Lcom/ajmal/ajuone/AuroraView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 60
    iget-object v0, p0, Lcom/ajmal/ajuone/AuroraView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 61
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private stop()V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/ajmal/ajuone/AuroraView;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 66
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ajmal/ajuone/AuroraView;->anim:Landroid/animation/ValueAnimator;

    .line 68
    :cond_0
    return-void
.end method


# virtual methods
.method synthetic lambda$start$0$com-ajmal-ajuone-AuroraView(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 57
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/ajmal/ajuone/AuroraView;->phase:F

    .line 58
    invoke-virtual {p0}, Lcom/ajmal/ajuone/AuroraView;->invalidate()V

    .line 59
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 40
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 41
    invoke-direct {p0}, Lcom/ajmal/ajuone/AuroraView;->start()V

    .line 42
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/ajmal/ajuone/AuroraView;->stop()V

    .line 47
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 48
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 72
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 73
    invoke-virtual {p0}, Lcom/ajmal/ajuone/AuroraView;->getWidth()I

    move-result v0

    .line 74
    invoke-virtual {p0}, Lcom/ajmal/ajuone/AuroraView;->getHeight()I

    move-result v1

    .line 75
    if-eqz v0, :cond_3

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 76
    :cond_0
    const v2, -0xf8f7f4

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 77
    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/ajmal/ajuone/AuroraView;->shaders:[Landroid/graphics/RadialGradient;

    array-length v4, v3

    if-ge v2, v4, :cond_2

    .line 78
    aget-object v3, v3, v2

    if-nez v3, :cond_1

    goto :goto_1

    .line 79
    :cond_1
    iget v3, p0, Lcom/ajmal/ajuone/AuroraView;->phase:F

    float-to-double v3, v3

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v5

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    mul-double/2addr v3, v5

    int-to-double v5, v2

    const-wide v7, 0x400199999999999aL    # 2.2

    mul-double/2addr v7, v5

    add-double/2addr v3, v7

    .line 80
    int-to-double v7, v0

    const-wide v9, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v9, v3

    const-wide v11, 0x3ff4cccccccccccdL    # 1.3

    mul-double/2addr v11, v5

    add-double/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    const-wide v11, 0x3fd70a3d70a3d70aL    # 0.36

    mul-double/2addr v9, v11

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    add-double/2addr v9, v11

    mul-double/2addr v7, v9

    double-to-float v7, v7

    .line 81
    int-to-double v8, v1

    const-wide v10, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v3, v10

    const-wide v10, 0x3ffe666666666666L    # 1.9

    mul-double/2addr v5, v10

    add-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    const-wide v5, 0x3fd47ae147ae147bL    # 0.32

    mul-double/2addr v3, v5

    const-wide v5, 0x3fd851eb851eb852L    # 0.38

    add-double/2addr v3, v5

    mul-double/2addr v8, v3

    double-to-float v3, v8

    .line 82
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 83
    invoke-virtual {p1, v7, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 84
    iget-object v3, p0, Lcom/ajmal/ajuone/AuroraView;->paint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/ajmal/ajuone/AuroraView;->shaders:[Landroid/graphics/RadialGradient;

    aget-object v4, v4, v2

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 85
    iget v3, p0, Lcom/ajmal/ajuone/AuroraView;->radius:F

    iget-object v4, p0, Lcom/ajmal/ajuone/AuroraView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {p1, v5, v5, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 86
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 77
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 88
    :cond_2
    return-void

    .line 75
    :cond_3
    :goto_2
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 8

    .line 30
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 31
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    const p2, 0x3f1eb852    # 0.62f

    mul-float/2addr p1, p2

    iput p1, p0, Lcom/ajmal/ajuone/AuroraView;->radius:F

    .line 32
    const/4 p1, 0x0

    :goto_0
    iget-object p2, p0, Lcom/ajmal/ajuone/AuroraView;->tints:[I

    array-length p3, p2

    if-ge p1, p3, :cond_0

    .line 33
    mul-int/lit8 p3, p1, 0xa

    rsub-int/lit8 p3, p3, 0x40

    aget p2, p2, p1

    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result p2

    iget-object p4, p0, Lcom/ajmal/ajuone/AuroraView;->tints:[I

    aget p4, p4, p1

    invoke-static {p4}, Landroid/graphics/Color;->green(I)I

    move-result p4

    iget-object v0, p0, Lcom/ajmal/ajuone/AuroraView;->tints:[I

    aget v0, v0, p1

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    invoke-static {p3, p2, p4, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    .line 34
    iget-object p2, p0, Lcom/ajmal/ajuone/AuroraView;->shaders:[Landroid/graphics/RadialGradient;

    new-instance p3, Landroid/graphics/RadialGradient;

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget v4, p0, Lcom/ajmal/ajuone/AuroraView;->radius:F

    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, p3

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    aput-object p3, p2, p1

    .line 32
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 36
    :cond_0
    return-void
.end method
