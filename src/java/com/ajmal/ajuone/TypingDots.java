package com.ajmal.ajuone;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.view.View;
import android.view.animation.LinearInterpolator;

/* loaded from: classes.dex */
public class TypingDots extends View {
    private ValueAnimator anim;
    private final Paint paint;
    private float phase;

    public TypingDots(Context context) {
        super(context);
        Paint paint = new Paint(1);
        this.paint = paint;
        paint.setColor(Ui.ACCENT);
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.anim = ofFloat;
        ofFloat.setDuration(1100L);
        this.anim.setRepeatCount(-1);
        this.anim.setInterpolator(new LinearInterpolator());
        this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.ajmal.ajuone.TypingDots$$ExternalSyntheticLambda0
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                TypingDots.this.m96lambda$onAttachedToWindow$0$comajmalajuoneTypingDots(valueAnimator);
            }
        });
        this.anim.start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$onAttachedToWindow$0$com-ajmal-ajuone-TypingDots, reason: not valid java name */
    public /* synthetic */ void m96lambda$onAttachedToWindow$0$comajmalajuoneTypingDots(ValueAnimator valueAnimator) {
        this.phase = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        invalidate();
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        ValueAnimator valueAnimator = this.anim;
        if (valueAnimator != null) {
            valueAnimator.cancel();
            this.anim = null;
        }
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(Ui.dp(getContext(), 46.0f), Ui.dp(getContext(), 22.0f));
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float dp = Ui.dp(getContext(), 3.4f);
        float dp2 = Ui.dp(getContext(), 8.5f);
        float height = getHeight() / 2.0f;
        float dp3 = Ui.dp(getContext(), 2.0f) + dp;
        for (int i = 0; i < 3; i++) {
            float max = (float) ((Math.max(0.0d, Math.sin(((this.phase * 3.141592653589793d) * 2.0d) - (i * 0.9d))) * 0.65d) + 0.35d);
            this.paint.setAlpha((int) (255.0f * max));
            canvas.drawCircle((i * dp2) + dp3, height, ((max * 0.35f) + 0.75f) * dp, this.paint);
        }
    }
}
