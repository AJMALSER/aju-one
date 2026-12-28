package com.ajmal.ajuone;

import android.app.Dialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.TextView;
import java.util.HashMap;

/* loaded from: classes.dex */
public final class Ui {
    public static final int ACCENT = -11541567;
    public static final int ACCENT_DEEP = -15222640;
    public static final int BG = -16316404;
    public static final int BG2 = -16118508;
    public static final int CARD = -15657698;
    public static final int CARD_HI = -15328474;
    public static final int CYAN = -14494738;
    public static final int DANGER = -38037;
    private static final HashMap<String, Typeface> FONTS = new HashMap<>();
    public static final int OK = -11870592;
    public static final int STROKE = -14801356;
    public static final int TEXT = -1445896;
    public static final int TEXT_DIM = -7496784;
    public static final int TEXT_FAINT = -10786695;
    public static final int VIOLET = -7643914;

    private Ui() {
    }

    public static int dp(Context context, float f) {
        return Math.round(TypedValue.applyDimension(1, f, context.getResources().getDisplayMetrics()));
    }

    public static Typeface font(Context context, String str) {
        Typeface typeface = FONTS.get(str);
        if (typeface == null) {
            try {
                typeface = Typeface.createFromAsset(context.getAssets(), "fonts/" + str);
            } catch (Exception e) {
                typeface = Typeface.DEFAULT;
            }
            FONTS.put(str, typeface);
        }
        return typeface;
    }

    public static Typeface display(Context context) {
        return font(context, "SpaceGrotesk-Medium.ttf");
    }

    public static Typeface displayBold(Context context) {
        return font(context, "SpaceGrotesk-Bold.ttf");
    }

    public static Typeface body(Context context) {
        return font(context, "Inter-Regular.ttf");
    }

    public static Typeface bodyMedium(Context context) {
        return font(context, "Inter-Medium.ttf");
    }

    public static Typeface bodySemi(Context context) {
        return font(context, "Inter-SemiBold.ttf");
    }

    public static GradientDrawable round(int i, float f, Context context) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(context, f));
        return gradientDrawable;
    }

    public static GradientDrawable roundStroke(int i, int i2, float f, int i3, Context context) {
        GradientDrawable round = round(i, f, context);
        round.setStroke(dp(context, i3), i2);
        return round;
    }

    public static GradientDrawable gradient(int i, int i2, float f, Context context) {
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{i, i2});
        gradientDrawable.setCornerRadius(dp(context, f));
        return gradientDrawable;
    }

    public static Drawable ripple(Drawable drawable, int i) {
        return new RippleDrawable(ColorStateList.valueOf(i), drawable, null);
    }

    public static View spacer(Context context, int i) {
        View view = new View(context);
        view.setLayoutParams(new ViewGroup.LayoutParams(1, dp(context, i)));
        return view;
    }

    public static TextView label(Context context, String str, float f, int i, Typeface typeface) {
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        textView.setTypeface(typeface);
        textView.setIncludeFontPadding(false);
        return textView;
    }

    public static Dialog showCard(Context context, View view) {
        Dialog dialog = new Dialog(context);
        dialog.requestWindowFeature(1);
        dialog.setContentView(view);
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.addFlags(2);
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.dimAmount = 0.66f;
            window.setAttributes(attributes);
        }
        dialog.show();
        Window window2 = dialog.getWindow();
        if (window2 != null) {
            window2.setLayout((int) (context.getResources().getDisplayMetrics().widthPixels * 0.9f), -2);
        }
        return dialog;
    }

    public static int alpha(int i, float f) {
        return (i & 16777215) | (Math.round(Math.max(0.0f, Math.min(1.0f, f)) * 255.0f) << 24);
    }

    public static int mix(int i, int i2, float f) {
        float max = Math.max(0.0f, Math.min(1.0f, f));
        return Color.rgb((int) (Color.red(i) + ((Color.red(i2) - r0) * max)), (int) (Color.green(i) + ((Color.green(i2) - r1) * max)), (int) (Color.blue(i) + ((Color.blue(i2) - r5) * max)));
    }
}
