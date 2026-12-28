package com.ajmal.ajuone;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.view.View;
import android.view.animation.LinearInterpolator;

/* loaded from: classes.dex */
public class AuroraView extends View {
    private ValueAnimator anim;
    private final Paint paint;
    private float phase;
    private float radius;
    private final RadialGradient[] shaders;
    private final int[] tints;

    public AuroraView(Context context) {
        super(context);
        this.paint = new Paint(1);
        this.tints = new int[]{Ui.CYAN, Ui.VIOLET, Ui.ACCENT_DEEP};
        this.shaders = new RadialGradient[3];
        this.radius = 1.0f;
        setBackgroundColor(Ui.BG);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.radius = Math.max(i, i2) * 0.62f;
        int i5 = 0;
        while (true) {
            int[] iArr = this.tints;
            if (i5 < iArr.length) {
                this.shaders[i5] = new RadialGradient(0.0f, 0.0f, this.radius, Color.argb(64 - (i5 * 10), Color.red(iArr[i5]), Color.green(this.tints[i5]), Color.blue(this.tints[i5])), 0, Shader.TileMode.CLAMP);
                i5++;
            } else {
                return;
            }
        }
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        start();
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        stop();
        super.onDetachedFromWindow();
    }

    private void start() {
        if (this.anim != null) {
            return;
        }
        ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.anim = ofFloat;
        ofFloat.setDuration(26000L);
        this.anim.setRepeatCount(-1);
        this.anim.setInterpolator(new LinearInterpolator());
        this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.ajmal.ajuone.AuroraView$$ExternalSyntheticLambda0
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                AuroraView.this.m1lambda$start$0$comajmalajuoneAuroraView(valueAnimator);
            }
        });
        this.anim.start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$start$0$com-ajmal-ajuone-AuroraView, reason: not valid java name */
    public /* synthetic */ void m1lambda$start$0$comajmalajuoneAuroraView(ValueAnimator valueAnimator) {
        this.phase = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        invalidate();
    }

    private void stop() {
        ValueAnimator valueAnimator = this.anim;
        if (valueAnimator != null) {
            valueAnimator.cancel();
            this.anim = null;
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int width = getWidth();
        int height = getHeight();
        if (width == 0 || height == 0) {
            return;
        }
        canvas.drawColor(Ui.BG);
        int i = 0;
        while (true) {
            RadialGradient[] radialGradientArr = this.shaders;
            if (i < radialGradientArr.length) {
                if (radialGradientArr[i] != null) {
                    double d = i;
                    double d2 = (this.phase * 3.141592653589793d * 2.0d) + (2.2d * d);
                    float cos = (float) (width * ((Math.cos((0.9d * d2) + (1.3d * d)) * 0.36d) + 0.5d));
                    float sin = (float) (height * ((Math.sin((d2 * 0.7d) + (d * 1.9d)) * 0.32d) + 0.38d));
                    canvas.save();
                    canvas.translate(cos, sin);
                    this.paint.setShader(this.shaders[i]);
                    canvas.drawCircle(0.0f, 0.0f, this.radius, this.paint);
                    canvas.restore();
                }
                i++;
            } else {
                return;
            }
        }
    }
}
