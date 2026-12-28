.class public Lcom/ajmal/ajuone/IconView;
.super Landroid/view/View;
.source "IconView.java"


# static fields
.field public static final BACK:I = 0x6

.field public static final CHAT:I = 0xd

.field public static final CHECK:I = 0xc

.field public static final CLOCK:I = 0x4

.field public static final CLOSE:I = 0x8

.field public static final DOWNLOAD:I = 0xb

.field public static final GEAR:I = 0x3

.field public static final MIC:I = 0x2

.field public static final NEWS:I = 0xe

.field public static final NOTE:I = 0x10

.field public static final PEN:I = 0xf

.field public static final PLUS:I = 0x5

.field public static final REFRESH:I = 0x11

.field public static final SEND:I = 0x1

.field public static final SHARE:I = 0x12

.field public static final SPEAKER:I = 0x9

.field public static final STOP:I = 0xa

.field public static final TRASH:I = 0x7


# instance fields
.field private icon:I

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 2

    .line 36
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    .line 33
    iput v1, p0, Lcom/ajmal/ajuone/IconView;->icon:I

    .line 37
    iput p2, p0, Lcom/ajmal/ajuone/IconView;->icon:I

    .line 38
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 39
    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 40
    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 41
    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 42
    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p1, p2}, Lcom/ajmal/ajuone/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 43
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    .line 63
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Lcom/ajmal/ajuone/IconView;->getWidth()I

    move-result v1

    .line 64
    invoke-virtual/range {p0 .. p0}, Lcom/ajmal/ajuone/IconView;->getHeight()I

    move-result v2

    .line 65
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3eeb851f    # 0.46f

    mul-float v8, v3, v4

    .line 66
    int-to-float v1, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float v9, v1, v3

    .line 67
    int-to-float v1, v2

    div-float v10, v1, v3

    .line 68
    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, v8

    .line 69
    iget-object v2, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 70
    new-instance v11, Landroid/graphics/Path;

    invoke-direct {v11}, Landroid/graphics/Path;-><init>()V

    .line 71
    iget v2, v0, Lcom/ajmal/ajuone/IconView;->icon:I

    const v3, 0x3e19999a    # 0.15f

    const v5, 0x3f0ccccd    # 0.55f

    const v6, 0x3f333333    # 0.7f

    const v12, 0x3ea3d70a    # 0.32f

    const v13, 0x3e4ccccd    # 0.2f

    const v14, 0x3eb33333    # 0.35f

    const v15, 0x3d4ccccd    # 0.05f

    const v16, 0x3dcccccd    # 0.1f

    const v17, 0x3f666666    # 0.9f

    const v18, 0x3ecccccd    # 0.4f

    const v19, 0x3f1eb852    # 0.62f

    const v20, 0x3e8f5c29    # 0.28f

    const v21, 0x3ee66666    # 0.45f

    const v22, 0x3f4ccccd    # 0.8f

    const v23, 0x3f59999a    # 0.85f

    const v24, 0x3f733333    # 0.95f

    const v25, 0x3f19999a    # 0.6f

    packed-switch v2, :pswitch_data_0

    .line 244
    move v1, v9

    move/from16 v17, v10

    mul-float v8, v8, v22

    iget-object v2, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    move/from16 v3, v17

    invoke-virtual {v7, v1, v3, v8, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 234
    :pswitch_0
    mul-float v25, v25, v8

    add-float v1, v9, v25

    sub-float v2, v10, v25

    const v3, 0x3e75c28f    # 0.24f

    mul-float/2addr v3, v8

    iget-object v4, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 235
    sub-float v2, v9, v25

    iget-object v4, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v10, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 236
    add-float v2, v10, v25

    iget-object v4, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 237
    mul-float v18, v18, v8

    sub-float v1, v9, v18

    mul-float v16, v16, v8

    sub-float v2, v10, v16

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 238
    add-float v9, v9, v18

    const v2, 0x3ef5c28f    # 0.48f

    mul-float/2addr v8, v2

    sub-float v2, v10, v8

    invoke-virtual {v11, v9, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 239
    add-float v2, v10, v16

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 240
    add-float/2addr v10, v8

    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 241
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 242
    goto/16 :goto_1

    .line 227
    :pswitch_1
    new-instance v2, Landroid/graphics/RectF;

    mul-float v22, v22, v8

    sub-float v1, v9, v22

    sub-float v3, v10, v22

    add-float v4, v9, v22

    add-float v5, v10, v22

    invoke-direct {v2, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, -0x3d900000    # -60.0f

    const/high16 v4, 0x438c0000    # 280.0f

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 228
    mul-float/2addr v13, v8

    add-float/2addr v13, v9

    mul-float v24, v24, v8

    sub-float v1, v10, v24

    invoke-virtual {v11, v13, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 229
    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v1, v8

    add-float/2addr v9, v1

    mul-float v25, v25, v8

    sub-float v1, v10, v25

    invoke-virtual {v11, v9, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 230
    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v8, v1

    sub-float/2addr v10, v8

    invoke-virtual {v11, v13, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 231
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 232
    goto/16 :goto_1

    .line 216
    :pswitch_2
    new-instance v1, Landroid/graphics/RectF;

    mul-float v22, v22, v8

    sub-float v2, v9, v22

    mul-float v24, v24, v8

    sub-float v3, v10, v24

    add-float v4, v9, v22

    add-float v5, v10, v24

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 217
    mul-float v2, v8, v20

    iget-object v3, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 218
    mul-float v21, v21, v8

    sub-float v1, v9, v21

    mul-float/2addr v14, v8

    sub-float v2, v10, v14

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 219
    add-float v3, v9, v21

    invoke-virtual {v11, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 220
    mul-float/2addr v15, v8

    add-float/2addr v15, v10

    invoke-virtual {v11, v1, v15}, Landroid/graphics/Path;->moveTo(FF)V

    .line 221
    invoke-virtual {v11, v3, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 222
    add-float v10, v10, v21

    invoke-virtual {v11, v1, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 223
    mul-float v8, v8, v16

    add-float/2addr v9, v8

    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 224
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 225
    goto/16 :goto_1

    .line 207
    :pswitch_3
    mul-float v23, v23, v8

    sub-float v1, v9, v23

    add-float v2, v10, v23

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 208
    mul-float v25, v25, v8

    sub-float v1, v9, v25

    mul-float/2addr v13, v8

    add-float v2, v10, v13

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 209
    mul-float v8, v8, v21

    add-float v1, v9, v8

    sub-float v2, v10, v23

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 210
    add-float v1, v9, v23

    sub-float v2, v10, v8

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 211
    sub-float/2addr v9, v13

    add-float v10, v10, v25

    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 212
    invoke-virtual {v11}, Landroid/graphics/Path;->close()V

    .line 213
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 214
    goto/16 :goto_1

    .line 191
    :pswitch_4
    mul-float v17, v17, v8

    sub-float v1, v9, v17

    mul-float v23, v23, v8

    sub-float v2, v10, v23

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 192
    add-float v3, v9, v17

    invoke-virtual {v11, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 193
    add-float v2, v10, v23

    invoke-virtual {v11, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 194
    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 195
    invoke-virtual {v11}, Landroid/graphics/Path;->close()V

    .line 196
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 197
    invoke-virtual {v11}, Landroid/graphics/Path;->reset()V

    .line 198
    mul-float v25, v25, v8

    sub-float v1, v9, v25

    mul-float v18, v18, v8

    sub-float v2, v10, v18

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 199
    mul-float/2addr v13, v8

    add-float/2addr v13, v9

    invoke-virtual {v11, v13, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 200
    invoke-virtual {v11, v1, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 201
    add-float v2, v9, v25

    invoke-virtual {v11, v2, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 202
    add-float v10, v10, v18

    invoke-virtual {v11, v1, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 203
    mul-float/2addr v8, v14

    add-float/2addr v9, v8

    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 204
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 205
    goto/16 :goto_1

    .line 182
    :pswitch_5
    new-instance v1, Landroid/graphics/RectF;

    mul-float v24, v24, v8

    sub-float v2, v9, v24

    mul-float v23, v23, v8

    sub-float v4, v10, v23

    add-float v6, v9, v24

    mul-float v12, v8, v21

    add-float v13, v10, v12

    invoke-direct {v1, v2, v4, v6, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 183
    iget-object v2, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v12, v12, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 184
    mul-float/2addr v14, v8

    sub-float v1, v9, v14

    invoke-virtual {v11, v1, v13}, Landroid/graphics/Path;->moveTo(FF)V

    .line 185
    mul-float/2addr v5, v8

    sub-float v1, v9, v5

    add-float v10, v10, v24

    invoke-virtual {v11, v1, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 186
    mul-float/2addr v8, v3

    add-float/2addr v9, v8

    invoke-virtual {v11, v9, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 187
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 188
    goto/16 :goto_1

    .line 176
    :pswitch_6
    mul-float v22, v22, v8

    sub-float v1, v9, v22

    mul-float/2addr v15, v8

    add-float/2addr v15, v10

    invoke-virtual {v11, v1, v15}, Landroid/graphics/Path;->moveTo(FF)V

    .line 177
    mul-float/2addr v3, v8

    sub-float v1, v9, v3

    mul-float/2addr v6, v8

    add-float/2addr v6, v10

    invoke-virtual {v11, v1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 178
    mul-float v23, v23, v8

    add-float v9, v9, v23

    const v1, 0x3f266666    # 0.65f

    mul-float/2addr v8, v1

    sub-float/2addr v10, v8

    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 179
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 180
    goto/16 :goto_1

    .line 162
    :pswitch_7
    mul-float v24, v24, v8

    sub-float v1, v10, v24

    invoke-virtual {v11, v9, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 163
    mul-float/2addr v5, v8

    add-float/2addr v5, v10

    invoke-virtual {v11, v9, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 164
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 165
    invoke-virtual {v11}, Landroid/graphics/Path;->reset()V

    .line 166
    mul-float v19, v19, v8

    sub-float v1, v9, v19

    mul-float/2addr v15, v8

    sub-float v2, v10, v15

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 167
    mul-float v25, v25, v8

    add-float v1, v10, v25

    invoke-virtual {v11, v9, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 168
    add-float v1, v9, v19

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 169
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 170
    invoke-virtual {v11}, Landroid/graphics/Path;->reset()V

    .line 171
    mul-float v8, v8, v23

    sub-float v1, v9, v8

    add-float v10, v10, v24

    invoke-virtual {v11, v1, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 172
    add-float/2addr v9, v8

    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 173
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 174
    goto/16 :goto_1

    .line 158
    :pswitch_8
    new-instance v1, Landroid/graphics/RectF;

    mul-float v25, v25, v8

    sub-float v2, v9, v25

    sub-float v3, v10, v25

    add-float v9, v9, v25

    add-float v10, v10, v25

    invoke-direct {v1, v2, v3, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 159
    const v2, 0x3e3851ec    # 0.18f

    mul-float/2addr v8, v2

    iget-object v2, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v8, v8, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 160
    goto/16 :goto_1

    .line 147
    :pswitch_9
    mul-float v17, v17, v8

    sub-float v2, v9, v17

    mul-float/2addr v12, v8

    sub-float v3, v10, v12

    invoke-virtual {v11, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 148
    sub-float v1, v9, v1

    invoke-virtual {v11, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 149
    mul-float v16, v16, v8

    add-float v3, v9, v16

    sub-float v4, v10, v17

    invoke-virtual {v11, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 150
    add-float v4, v10, v17

    invoke-virtual {v11, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 151
    add-float/2addr v12, v10

    invoke-virtual {v11, v1, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 152
    invoke-virtual {v11, v2, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 153
    invoke-virtual {v11}, Landroid/graphics/Path;->close()V

    .line 154
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 155
    new-instance v2, Landroid/graphics/RectF;

    mul-float v25, v25, v8

    sub-float v1, v10, v25

    const v4, 0x3f8ccccd    # 1.1f

    mul-float/2addr v8, v4

    add-float/2addr v9, v8

    add-float v10, v10, v25

    invoke-direct {v2, v3, v1, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, -0x3d900000    # -60.0f

    const/high16 v4, 0x42f00000    # 120.0f

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 156
    goto/16 :goto_1

    .line 140
    :pswitch_a
    mul-float/2addr v8, v6

    sub-float v1, v9, v8

    sub-float v2, v10, v8

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 141
    add-float/2addr v9, v8

    add-float/2addr v10, v8

    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 142
    invoke-virtual {v11, v9, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 143
    invoke-virtual {v11, v1, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 144
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 145
    goto/16 :goto_1

    .line 125
    :pswitch_b
    mul-float v22, v22, v8

    sub-float v1, v9, v22

    mul-float v25, v25, v8

    sub-float v2, v10, v25

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 126
    add-float v1, v9, v22

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 127
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 128
    invoke-virtual {v11}, Landroid/graphics/Path;->reset()V

    .line 129
    mul-float v20, v20, v8

    sub-float v1, v9, v20

    mul-float v24, v24, v8

    sub-float v3, v10, v24

    invoke-virtual {v11, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 130
    add-float v1, v9, v20

    invoke-virtual {v11, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 131
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 132
    invoke-virtual {v11}, Landroid/graphics/Path;->reset()V

    .line 133
    const v1, 0x3f147ae1    # 0.58f

    mul-float/2addr v1, v8

    sub-float v3, v9, v1

    invoke-virtual {v11, v3, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 134
    mul-float v21, v21, v8

    sub-float v3, v9, v21

    mul-float v8, v8, v17

    add-float/2addr v10, v8

    invoke-virtual {v11, v3, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 135
    add-float v3, v9, v21

    invoke-virtual {v11, v3, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 136
    add-float/2addr v9, v1

    invoke-virtual {v11, v9, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 137
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 138
    goto/16 :goto_1

    .line 119
    :pswitch_c
    mul-float v21, v21, v8

    add-float v1, v9, v21

    mul-float v22, v22, v8

    sub-float v2, v10, v22

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 120
    mul-float v8, v8, v18

    sub-float/2addr v9, v8

    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 121
    add-float v10, v10, v22

    invoke-virtual {v11, v1, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 122
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 123
    goto/16 :goto_1

    .line 112
    :pswitch_d
    mul-float v8, v8, v23

    sub-float v1, v9, v8

    invoke-virtual {v11, v1, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 113
    add-float v1, v9, v8

    invoke-virtual {v11, v1, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 114
    sub-float v1, v10, v8

    invoke-virtual {v11, v9, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 115
    add-float/2addr v10, v8

    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 116
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 117
    goto/16 :goto_1

    .line 105
    :pswitch_e
    const v2, 0x3f6b851f    # 0.92f

    mul-float/2addr v2, v8

    iget-object v3, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v10, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 106
    mul-float/2addr v4, v8

    sub-float v2, v10, v4

    invoke-virtual {v11, v9, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 107
    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 108
    add-float/2addr v9, v1

    mul-float v8, v8, v20

    add-float/2addr v10, v8

    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 109
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 110
    goto/16 :goto_1

    .line 92
    :pswitch_f
    const v1, 0x3ee147ae    # 0.44f

    mul-float/2addr v1, v8

    iget-object v2, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v10, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 93
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    .line 94
    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v4, v1

    mul-double/2addr v4, v2

    const-wide/high16 v2, 0x4020000000000000L    # 8.0

    div-double/2addr v4, v2

    .line 95
    float-to-double v2, v9

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    float-to-double v14, v8

    mul-double/2addr v12, v14

    const-wide v16, 0x3fe5c28f60000000L    # 0.6800000071525574

    mul-double v12, v12, v16

    add-double/2addr v12, v2

    double-to-float v6, v12

    .line 96
    float-to-double v12, v10

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v18

    mul-double v18, v18, v14

    mul-double v18, v18, v16

    move/from16 v16, v9

    move/from16 v17, v10

    add-double v9, v12, v18

    double-to-float v9, v9

    .line 97
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v18

    mul-double v18, v18, v14

    const-wide v20, 0x3fef5c2900000000L    # 0.9800000190734863

    mul-double v18, v18, v20

    add-double v2, v2, v18

    double-to-float v2, v2

    .line 98
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double/2addr v3, v14

    mul-double v3, v3, v20

    add-double/2addr v12, v3

    double-to-float v3, v12

    .line 99
    invoke-virtual {v11, v6, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 100
    invoke-virtual {v11, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 93
    add-int/lit8 v1, v1, 0x1

    move/from16 v9, v16

    move/from16 v10, v17

    goto :goto_0

    .line 102
    :cond_0
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 103
    goto/16 :goto_1

    .line 83
    :pswitch_10
    move/from16 v16, v9

    move/from16 v17, v10

    new-instance v1, Landroid/graphics/RectF;

    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v2, v8

    sub-float v9, v16, v2

    const v3, 0x3f828f5c    # 1.02f

    mul-float/2addr v3, v8

    sub-float v10, v17, v3

    add-float v3, v16, v2

    mul-float v20, v20, v8

    add-float v4, v17, v20

    invoke-direct {v1, v9, v10, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 84
    iget-object v3, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 85
    new-instance v2, Landroid/graphics/RectF;

    const v1, 0x3f28f5c3    # 0.66f

    mul-float/2addr v1, v8

    sub-float v9, v16, v1

    const v3, 0x3f051eb8    # 0.52f

    mul-float/2addr v3, v8

    sub-float v10, v17, v3

    add-float v1, v16, v1

    mul-float v19, v19, v8

    add-float v12, v17, v19

    invoke-direct {v2, v9, v10, v1, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 86
    const/4 v3, 0x0

    const/high16 v4, 0x43340000    # 180.0f

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 87
    move/from16 v1, v16

    invoke-virtual {v11, v1, v12}, Landroid/graphics/Path;->moveTo(FF)V

    .line 88
    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v8, v2

    add-float v10, v17, v8

    invoke-virtual {v11, v1, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 89
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 90
    goto :goto_1

    .line 73
    :pswitch_11
    move v1, v9

    move/from16 v17, v10

    mul-float v24, v24, v8

    add-float v10, v17, v24

    invoke-virtual {v11, v1, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 74
    sub-float v10, v17, v24

    invoke-virtual {v11, v1, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 75
    iget-object v2, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 76
    invoke-virtual {v11}, Landroid/graphics/Path;->reset()V

    .line 77
    mul-float v19, v19, v8

    sub-float v9, v1, v19

    mul-float/2addr v12, v8

    sub-float v10, v17, v12

    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 78
    const v2, 0x3f7ae148    # 0.98f

    mul-float/2addr v8, v2

    sub-float v2, v17, v8

    invoke-virtual {v11, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 79
    add-float v9, v1, v19

    invoke-virtual {v11, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 80
    iget-object v1, v0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 81
    nop

    .line 247
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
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

.method protected onMeasure(II)V
    .locals 1

    .line 57
    invoke-virtual {p0}, Lcom/ajmal/ajuone/IconView;->getSuggestedMinimumWidth()I

    move-result v0

    .line 58
    invoke-static {v0, p1}, Lcom/ajmal/ajuone/IconView;->resolveSize(II)I

    move-result p1

    invoke-static {v0, p2}, Lcom/ajmal/ajuone/IconView;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/ajmal/ajuone/IconView;->setMeasuredDimension(II)V

    .line 59
    return-void
.end method

.method public setColor(I)V
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/ajmal/ajuone/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 52
    invoke-virtual {p0}, Lcom/ajmal/ajuone/IconView;->invalidate()V

    .line 53
    return-void
.end method

.method public setIcon(I)V
    .locals 0

    .line 46
    iput p1, p0, Lcom/ajmal/ajuone/IconView;->icon:I

    .line 47
    invoke-virtual {p0}, Lcom/ajmal/ajuone/IconView;->invalidate()V

    .line 48
    return-void
.end method
