package com.ajmal.ajuone;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.view.View;

/* loaded from: classes.dex */
public class IconView extends View {
    public static final int BACK = 6;
    public static final int CHAT = 13;
    public static final int CHECK = 12;
    public static final int CLOCK = 4;
    public static final int CLOSE = 8;
    public static final int DOWNLOAD = 11;
    public static final int GEAR = 3;
    public static final int MIC = 2;
    public static final int NEWS = 14;
    public static final int NOTE = 16;
    public static final int PEN = 15;
    public static final int PLUS = 5;
    public static final int REFRESH = 17;
    public static final int SEND = 1;
    public static final int SHARE = 18;
    public static final int SPEAKER = 9;
    public static final int STOP = 10;
    public static final int TRASH = 7;
    private int icon;
    private final Paint paint;

    public IconView(Context context, int i, int i2) {
        super(context);
        Paint paint = new Paint(1);
        this.paint = paint;
        this.icon = 1;
        this.icon = i;
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setStrokeJoin(Paint.Join.ROUND);
        paint.setColor(i2);
        paint.setStrokeWidth(Ui.dp(context, 2.0f));
    }

    public void setIcon(int i) {
        this.icon = i;
        invalidate();
    }

    public void setColor(int i) {
        this.paint.setColor(i);
        invalidate();
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int suggestedMinimumWidth = getSuggestedMinimumWidth();
        setMeasuredDimension(resolveSize(suggestedMinimumWidth, i), resolveSize(suggestedMinimumWidth, i2));
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int width = getWidth();
        float min = Math.min(width, r2) * 0.46f;
        float f = width / 2.0f;
        float height = getHeight() / 2.0f;
        float f2 = 0.42f * min;
        this.paint.setStrokeWidth(f2);
        Path path = new Path();
        switch (this.icon) {
            case 1:
                float f3 = 0.95f * min;
                path.moveTo(f, height + f3);
                path.lineTo(f, height - f3);
                canvas.drawPath(path, this.paint);
                path.reset();
                float f4 = 0.62f * min;
                float f5 = height - (0.32f * min);
                path.moveTo(f - f4, f5);
                path.lineTo(f, height - (min * 0.98f));
                path.lineTo(f + f4, f5);
                canvas.drawPath(path, this.paint);
                return;
            case 2:
                float f6 = 0.34f * min;
                canvas.drawRoundRect(new RectF(f - f6, height - (1.02f * min), f + f6, height + (0.28f * min)), f6, f6, this.paint);
                float f7 = 0.66f * min;
                float f8 = height + (0.62f * min);
                canvas.drawArc(new RectF(f - f7, height - (0.52f * min), f + f7, f8), 0.0f, 180.0f, false, this.paint);
                path.moveTo(f, f8);
                path.lineTo(f, height + (min * 1.0f));
                canvas.drawPath(path, this.paint);
                return;
            case 3:
                canvas.drawCircle(f, height, 0.44f * min, this.paint);
                int i = 0;
                while (i < 8) {
                    double d = (i * 6.283185307179586d) / 8.0d;
                    double d2 = f;
                    double d3 = min;
                    float cos = (float) ((Math.cos(d) * d3 * 0.6800000071525574d) + d2);
                    double d4 = height;
                    float f9 = f;
                    float sin = (float) (d4 + (Math.sin(d) * d3 * 0.6800000071525574d));
                    float cos2 = (float) (d2 + (Math.cos(d) * d3 * 0.9800000190734863d));
                    float sin2 = (float) (d4 + (Math.sin(d) * d3 * 0.9800000190734863d));
                    path.moveTo(cos, sin);
                    path.lineTo(cos2, sin2);
                    i++;
                    f = f9;
                    height = height;
                }
                canvas.drawPath(path, this.paint);
                return;
            case 4:
                canvas.drawCircle(f, height, 0.92f * min, this.paint);
                path.moveTo(f, height - (0.46f * min));
                path.lineTo(f, height);
                path.lineTo(f + f2, height + (min * 0.28f));
                canvas.drawPath(path, this.paint);
                return;
            case 5:
                float f10 = min * 0.85f;
                path.moveTo(f - f10, height);
                path.lineTo(f + f10, height);
                path.moveTo(f, height - f10);
                path.lineTo(f, height + f10);
                canvas.drawPath(path, this.paint);
                return;
            case BACK /* 6 */:
                float f11 = f + (0.45f * min);
                float f12 = 0.8f * min;
                path.moveTo(f11, height - f12);
                path.lineTo(f - (min * 0.4f), height);
                path.lineTo(f11, height + f12);
                canvas.drawPath(path, this.paint);
                return;
            case TRASH /* 7 */:
                float f13 = 0.8f * min;
                float f14 = height - (0.6f * min);
                path.moveTo(f - f13, f14);
                path.lineTo(f + f13, f14);
                canvas.drawPath(path, this.paint);
                path.reset();
                float f15 = 0.28f * min;
                float f16 = height - (0.95f * min);
                path.moveTo(f - f15, f16);
                path.lineTo(f + f15, f16);
                canvas.drawPath(path, this.paint);
                path.reset();
                float f17 = 0.58f * min;
                path.moveTo(f - f17, f14);
                float f18 = 0.45f * min;
                float f19 = height + (min * 0.9f);
                path.lineTo(f - f18, f19);
                path.lineTo(f + f18, f19);
                path.lineTo(f + f17, f14);
                canvas.drawPath(path, this.paint);
                return;
            case CLOSE /* 8 */:
                float f20 = min * 0.7f;
                float f21 = f - f20;
                float f22 = height - f20;
                path.moveTo(f21, f22);
                float f23 = f + f20;
                float f24 = height + f20;
                path.lineTo(f23, f24);
                path.moveTo(f23, f22);
                path.lineTo(f21, f24);
                canvas.drawPath(path, this.paint);
                return;
            case SPEAKER /* 9 */:
                float f25 = 0.9f * min;
                float f26 = f - f25;
                float f27 = 0.32f * min;
                float f28 = height - f27;
                path.moveTo(f26, f28);
                float f29 = f - f2;
                path.lineTo(f29, f28);
                float f30 = f + (0.1f * min);
                path.lineTo(f30, height - f25);
                path.lineTo(f30, height + f25);
                float f31 = f27 + height;
                path.lineTo(f29, f31);
                path.lineTo(f26, f31);
                path.close();
                canvas.drawPath(path, this.paint);
                float f32 = 0.6f * min;
                canvas.drawArc(new RectF(f30, height - f32, f + (min * 1.1f), height + f32), -60.0f, 120.0f, false, this.paint);
                return;
            case STOP /* 10 */:
                float f33 = 0.6f * min;
                float f34 = min * 0.18f;
                canvas.drawRoundRect(new RectF(f - f33, height - f33, f + f33, height + f33), f34, f34, this.paint);
                return;
            case DOWNLOAD /* 11 */:
                float f35 = 0.95f * min;
                path.moveTo(f, height - f35);
                path.lineTo(f, (0.55f * min) + height);
                canvas.drawPath(path, this.paint);
                path.reset();
                float f36 = 0.62f * min;
                float f37 = height - (0.05f * min);
                path.moveTo(f - f36, f37);
                path.lineTo(f, height + (0.6f * min));
                path.lineTo(f + f36, f37);
                canvas.drawPath(path, this.paint);
                path.reset();
                float f38 = min * 0.85f;
                float f39 = height + f35;
                path.moveTo(f - f38, f39);
                path.lineTo(f + f38, f39);
                canvas.drawPath(path, this.paint);
                return;
            case CHECK /* 12 */:
                path.moveTo(f - (0.8f * min), (0.05f * min) + height);
                path.lineTo(f - (0.15f * min), (0.7f * min) + height);
                path.lineTo(f + (0.85f * min), height - (min * 0.65f));
                canvas.drawPath(path, this.paint);
                return;
            case CHAT /* 13 */:
                float f40 = 0.95f * min;
                float f41 = min * 0.45f;
                float f42 = height + f41;
                canvas.drawRoundRect(new RectF(f - f40, height - (0.85f * min), f + f40, f42), f41, f41, this.paint);
                path.moveTo(f - (0.35f * min), f42);
                path.lineTo(f - (0.55f * min), height + f40);
                path.lineTo(f + (min * 0.15f), f42);
                canvas.drawPath(path, this.paint);
                return;
            case NEWS /* 14 */:
                float f43 = 0.9f * min;
                float f44 = f - f43;
                float f45 = 0.85f * min;
                float f46 = height - f45;
                path.moveTo(f44, f46);
                float f47 = f + f43;
                path.lineTo(f47, f46);
                float f48 = height + f45;
                path.lineTo(f47, f48);
                path.lineTo(f44, f48);
                path.close();
                canvas.drawPath(path, this.paint);
                path.reset();
                float f49 = 0.6f * min;
                float f50 = f - f49;
                float f51 = 0.4f * min;
                float f52 = height - f51;
                path.moveTo(f50, f52);
                path.lineTo((0.2f * min) + f, f52);
                path.moveTo(f50, height);
                path.lineTo(f + f49, height);
                float f53 = height + f51;
                path.moveTo(f50, f53);
                path.lineTo(f + (min * 0.35f), f53);
                canvas.drawPath(path, this.paint);
                return;
            case PEN /* 15 */:
                float f54 = 0.85f * min;
                path.moveTo(f - f54, height + f54);
                float f55 = 0.6f * min;
                float f56 = 0.2f * min;
                path.lineTo(f - f55, height + f56);
                float f57 = min * 0.45f;
                path.lineTo(f + f57, height - f54);
                path.lineTo(f + f54, height - f57);
                path.lineTo(f - f56, height + f55);
                path.close();
                canvas.drawPath(path, this.paint);
                return;
            case NOTE /* 16 */:
                float f58 = 0.8f * min;
                float f59 = 0.95f * min;
                float f60 = min * 0.28f;
                canvas.drawRoundRect(new RectF(f - f58, height - f59, f + f58, height + f59), f60, f60, this.paint);
                float f61 = 0.45f * min;
                float f62 = f - f61;
                float f63 = height - (0.35f * min);
                path.moveTo(f62, f63);
                float f64 = f + f61;
                path.lineTo(f64, f63);
                float f65 = (0.05f * min) + height;
                path.moveTo(f62, f65);
                path.lineTo(f64, f65);
                float f66 = height + f61;
                path.moveTo(f62, f66);
                path.lineTo(f + (min * 0.1f), f66);
                canvas.drawPath(path, this.paint);
                return;
            case REFRESH /* 17 */:
                float f67 = 0.8f * min;
                canvas.drawArc(new RectF(f - f67, height - f67, f + f67, height + f67), -60.0f, 280.0f, false, this.paint);
                float f68 = (0.2f * min) + f;
                path.moveTo(f68, height - (0.95f * min));
                path.lineTo(f + (0.78f * min), height - (0.6f * min));
                path.lineTo(f68, height - (min * 0.25f));
                canvas.drawPath(path, this.paint);
                return;
            case SHARE /* 18 */:
                float f69 = 0.6f * min;
                float f70 = f + f69;
                float f71 = 0.24f * min;
                canvas.drawCircle(f70, height - f69, f71, this.paint);
                canvas.drawCircle(f - f69, height, f71, this.paint);
                canvas.drawCircle(f70, height + f69, f71, this.paint);
                float f72 = 0.4f * min;
                float f73 = f - f72;
                float f74 = 0.1f * min;
                path.moveTo(f73, height - f74);
                float f75 = f + f72;
                float f76 = min * 0.48f;
                path.lineTo(f75, height - f76);
                path.moveTo(f73, height + f74);
                path.lineTo(f75, height + f76);
                canvas.drawPath(path, this.paint);
                return;
            default:
                canvas.drawCircle(f, height, min * 0.8f, this.paint);
                return;
        }
    }
}
