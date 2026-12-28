package com.ajmal.ajuone;

import android.app.Dialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.drawable.ColorDrawable;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.ajmal.ajuone.ApiService;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.Objects;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class StudioScreen {
    private final MainActivity act;
    private final SharedPreferences prefs;
    private LinearLayout resultCard;
    private TextView resultMeta;
    private TextView resultText;
    private TextView resultTitle;
    private LinearLayout savedList;
    private final Store store;
    private String lastText = "";
    private String lastKind = "";

    public StudioScreen(MainActivity mainActivity, Store store) {
        this.act = mainActivity;
        this.store = store;
        this.prefs = mainActivity.getSharedPreferences("studio", 0);
    }

    public View build() {
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(Ui.dp(this.act, 18.0f), Ui.dp(this.act, 14.0f), Ui.dp(this.act, 18.0f), 0);
        MainActivity mainActivity = this.act;
        linearLayout.addView(Ui.label(mainActivity, "Studio", 22.0f, Ui.TEXT, Ui.displayBold(mainActivity)));
        MainActivity mainActivity2 = this.act;
        TextView label = Ui.label(mainActivity2, "Scripts and captions for your content work", 12.5f, Ui.TEXT_FAINT, Ui.body(mainActivity2));
        label.setPadding(0, Ui.dp(this.act, 3.0f), 0, Ui.dp(this.act, 14.0f));
        linearLayout.addView(label);
        ScrollView scrollView = new ScrollView(this.act);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout2 = new LinearLayout(this.act);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(0, 0, 0, Ui.dp(this.act, 24.0f));
        scrollView.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        linearLayout2.addView(toolCard(15, "Short film script", "Give a one-line idea. You get a Malayalam script with scenes and dialogue.", "Write a script", false));
        linearLayout2.addView(new View(this.act), new LinearLayout.LayoutParams(-1, Ui.dp(this.act, 10.0f)));
        linearLayout2.addView(toolCard(13, "Reel caption", "Three Malayalam captions with hashtags for an Instagram reel.", "Write captions", true));
        LinearLayout linearLayout3 = new LinearLayout(this.act);
        this.resultCard = linearLayout3;
        linearLayout3.setOrientation(1);
        this.resultCard.setPadding(Ui.dp(this.act, 16.0f), Ui.dp(this.act, 16.0f), Ui.dp(this.act, 16.0f), Ui.dp(this.act, 12.0f));
        this.resultCard.setBackground(Ui.roundStroke(Ui.CARD, Ui.STROKE, 20.0f, 1, this.act));
        this.resultCard.setVisibility(8);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = Ui.dp(this.act, 14.0f);
        linearLayout2.addView(this.resultCard, layoutParams);
        MainActivity mainActivity3 = this.act;
        TextView label2 = Ui.label(mainActivity3, "", 15.0f, Ui.TEXT, Ui.displayBold(mainActivity3));
        this.resultTitle = label2;
        this.resultCard.addView(label2);
        MainActivity mainActivity4 = this.act;
        TextView label3 = Ui.label(mainActivity4, "", 11.0f, Ui.TEXT_FAINT, Ui.body(mainActivity4));
        this.resultMeta = label3;
        label3.setPadding(0, Ui.dp(this.act, 3.0f), 0, Ui.dp(this.act, 8.0f));
        this.resultCard.addView(this.resultMeta);
        MainActivity mainActivity5 = this.act;
        TextView label4 = Ui.label(mainActivity5, "", 14.0f, Ui.TEXT, Ui.body(mainActivity5));
        this.resultText = label4;
        label4.setLineSpacing(Ui.dp(this.act, 4.0f), 1.0f);
        this.resultText.setTextIsSelectable(true);
        this.resultCard.addView(this.resultText);
        LinearLayout linearLayout4 = new LinearLayout(this.act);
        linearLayout4.setOrientation(0);
        linearLayout4.setPadding(0, Ui.dp(this.act, 12.0f), 0, 0);
        linearLayout4.addView(smallButton("Copy", new Runnable() { // from class: com.ajmal.ajuone.StudioScreen$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                StudioScreen.this.m93lambda$build$0$comajmalajuoneStudioScreen();
            }
        }));
        linearLayout4.addView(smallButton("Share", new Runnable() { // from class: com.ajmal.ajuone.StudioScreen$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                StudioScreen.this.shareLast();
            }
        }));
        linearLayout4.addView(smallButton("Save", new Runnable() { // from class: com.ajmal.ajuone.StudioScreen$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                StudioScreen.this.saveLast();
            }
        }));
        this.resultCard.addView(linearLayout4);
        MainActivity mainActivity6 = this.act;
        TextView label5 = Ui.label(mainActivity6, "SAVED", 10.5f, Ui.TEXT_FAINT, Ui.bodySemi(mainActivity6));
        label5.setLetterSpacing(0.16f);
        label5.setPadding(0, Ui.dp(this.act, 24.0f), 0, Ui.dp(this.act, 8.0f));
        linearLayout2.addView(label5);
        LinearLayout linearLayout5 = new LinearLayout(this.act);
        this.savedList = linearLayout5;
        linearLayout5.setOrientation(1);
        linearLayout2.addView(this.savedList);
        renderSaved();
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$0$com-ajmal-ajuone-StudioScreen, reason: not valid java name */
    public /* synthetic */ void m93lambda$build$0$comajmalajuoneStudioScreen() {
        this.act.copy(this.lastText);
    }

    private View toolCard(int i, String str, String str2, String str3, final boolean z) {
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(Ui.dp(this.act, 16.0f), Ui.dp(this.act, 16.0f), Ui.dp(this.act, 16.0f), Ui.dp(this.act, 14.0f));
        linearLayout.setBackground(Ui.roundStroke(Ui.CARD, Ui.STROKE, 20.0f, 1, this.act));
        LinearLayout linearLayout2 = new LinearLayout(this.act);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        FrameLayout frameLayout = new FrameLayout(this.act);
        frameLayout.setBackground(Ui.roundStroke(Ui.alpha(Ui.ACCENT, 0.1f), Ui.alpha(Ui.ACCENT, 0.28f), 14.0f, 1, this.act));
        frameLayout.addView(new IconView(this.act, i, Ui.ACCENT), new FrameLayout.LayoutParams(Ui.dp(this.act, 22.0f), Ui.dp(this.act, 22.0f), 17));
        linearLayout2.addView(frameLayout, new LinearLayout.LayoutParams(Ui.dp(this.act, 38.0f), Ui.dp(this.act, 38.0f)));
        MainActivity mainActivity = this.act;
        TextView label = Ui.label(mainActivity, str, 15.5f, Ui.TEXT, Ui.displayBold(mainActivity));
        label.setPadding(Ui.dp(this.act, 12.0f), 0, 0, 0);
        linearLayout2.addView(label, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(linearLayout2);
        MainActivity mainActivity2 = this.act;
        TextView label2 = Ui.label(mainActivity2, str2, 12.5f, Ui.TEXT_DIM, Ui.body(mainActivity2));
        label2.setLineSpacing(Ui.dp(this.act, 3.0f), 1.0f);
        label2.setPadding(0, Ui.dp(this.act, 10.0f), 0, Ui.dp(this.act, 12.0f));
        linearLayout.addView(label2);
        MainActivity mainActivity3 = this.act;
        TextView label3 = Ui.label(mainActivity3, str3, 13.0f, -16379110, Ui.bodySemi(mainActivity3));
        label3.setGravity(17);
        label3.setPadding(Ui.dp(this.act, 16.0f), Ui.dp(this.act, 11.0f), Ui.dp(this.act, 16.0f), Ui.dp(this.act, 11.0f));
        label3.setBackground(Ui.ripple(Ui.gradient(Ui.ACCENT, Ui.CYAN, 16.0f, this.act), Ui.alpha(-1, 0.3f)));
        label3.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.StudioScreen$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                StudioScreen.this.m95lambda$toolCard$1$comajmalajuoneStudioScreen(z, view);
            }
        });
        linearLayout.addView(label3, new LinearLayout.LayoutParams(-1, -2));
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$toolCard$1$com-ajmal-ajuone-StudioScreen, reason: not valid java name */
    public /* synthetic */ void m95lambda$toolCard$1$comajmalajuoneStudioScreen(boolean z, View view) {
        askIdea(z);
    }

    private TextView smallButton(String str, final Runnable runnable) {
        MainActivity mainActivity = this.act;
        TextView label = Ui.label(mainActivity, str, 12.5f, Ui.TEXT, Ui.bodyMedium(mainActivity));
        label.setGravity(17);
        label.setPadding(Ui.dp(this.act, 14.0f), Ui.dp(this.act, 9.0f), Ui.dp(this.act, 14.0f), Ui.dp(this.act, 9.0f));
        label.setBackground(Ui.ripple(Ui.roundStroke(Ui.CARD_HI, Ui.STROKE, 14.0f, 1, this.act), Ui.alpha(Ui.ACCENT, 0.14f)));
        label.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.StudioScreen$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = Ui.dp(this.act, 8.0f);
        label.setLayoutParams(layoutParams);
        return label;
    }

    private void askIdea(final boolean z) {
        String str;
        final Dialog dialog = new Dialog(this.act);
        dialog.requestWindowFeature(1);
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(Ui.dp(this.act, 20.0f), Ui.dp(this.act, 20.0f), Ui.dp(this.act, 20.0f), Ui.dp(this.act, 16.0f));
        linearLayout.setBackground(Ui.roundStroke(Ui.CARD_HI, Ui.STROKE, 22.0f, 1, this.act));
        MainActivity mainActivity = this.act;
        linearLayout.addView(Ui.label(mainActivity, z ? "Caption idea" : "One-line idea", 18.0f, Ui.TEXT, Ui.displayBold(mainActivity)));
        MainActivity mainActivity2 = this.act;
        if (z) {
            str = "For example: rain, a scooter and a borrowed umbrella.";
        } else {
            str = "For example: a boy waits for a bus that never comes.";
        }
        TextView label = Ui.label(mainActivity2, str, 12.0f, Ui.TEXT_FAINT, Ui.body(mainActivity2));
        label.setPadding(0, Ui.dp(this.act, 6.0f), 0, 0);
        linearLayout.addView(label);
        final EditText editText = new EditText(this.act);
        editText.setHint("Type the idea");
        editText.setHintTextColor(Ui.TEXT_FAINT);
        editText.setTextColor(Ui.TEXT);
        editText.setTextSize(14.5f);
        editText.setTypeface(Ui.body(this.act));
        editText.setBackground(Ui.roundStroke(Ui.CARD, Ui.STROKE, 14.0f, 1, this.act));
        editText.setPadding(Ui.dp(this.act, 12.0f), Ui.dp(this.act, 10.0f), Ui.dp(this.act, 12.0f), Ui.dp(this.act, 10.0f));
        editText.setMinLines(2);
        editText.setMaxLines(4);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = Ui.dp(this.act, 12.0f);
        linearLayout.addView(editText, layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(this.act);
        linearLayout2.setOrientation(0);
        linearLayout2.setPadding(0, Ui.dp(this.act, 14.0f), 0, 0);
        MainActivity mainActivity3 = this.act;
        TextView label2 = Ui.label(mainActivity3, "Cancel", 13.5f, Ui.TEXT, Ui.bodyMedium(mainActivity3));
        label2.setGravity(17);
        label2.setPadding(Ui.dp(this.act, 16.0f), Ui.dp(this.act, 11.0f), Ui.dp(this.act, 16.0f), Ui.dp(this.act, 11.0f));
        label2.setBackground(Ui.ripple(Ui.roundStroke(Ui.CARD, Ui.STROKE, 16.0f, 1, this.act), Ui.alpha(Ui.ACCENT, 0.12f)));
        label2.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.StudioScreen$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                dialog.dismiss();
            }
        });
        linearLayout2.addView(label2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        MainActivity mainActivity4 = this.act;
        TextView label3 = Ui.label(mainActivity4, "Write", 13.5f, -16379110, Ui.bodySemi(mainActivity4));
        label3.setGravity(17);
        label3.setPadding(Ui.dp(this.act, 16.0f), Ui.dp(this.act, 11.0f), Ui.dp(this.act, 16.0f), Ui.dp(this.act, 11.0f));
        label3.setBackground(Ui.ripple(Ui.gradient(Ui.ACCENT, Ui.CYAN, 16.0f, this.act), Ui.alpha(-1, 0.3f)));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.leftMargin = Ui.dp(this.act, 10.0f);
        label3.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.StudioScreen$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                StudioScreen.this.m92lambda$askIdea$4$comajmalajuoneStudioScreen(editText, dialog, z, view);
            }
        });
        linearLayout2.addView(label3, layoutParams2);
        linearLayout.addView(linearLayout2);
        dialog.setContentView(linearLayout);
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
            window2.setLayout((int) (this.act.getResources().getDisplayMetrics().widthPixels * 0.92f), -2);
        }
        Objects.requireNonNull(editText);
        editText.postDelayed(new Runnable() { // from class: com.ajmal.ajuone.StudioScreen$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                editText.requestFocus();
            }
        }, 180L);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$askIdea$4$com-ajmal-ajuone-StudioScreen, reason: not valid java name */
    public /* synthetic */ void m92lambda$askIdea$4$comajmalajuoneStudioScreen(EditText editText, Dialog dialog, boolean z, View view) {
        String trim = editText.getText().toString().trim();
        if (trim.isEmpty()) {
            this.act.toast("Type the idea first");
        } else {
            dialog.dismiss();
            generate(trim, z);
        }
    }

    private void generate(String str, boolean z) {
        if (!this.store.hasKey()) {
            this.act.toast("Add your device key in Settings first");
            this.act.openSettings();
            return;
        }
        this.lastKind = z ? "caption" : "script";
        this.resultCard.setVisibility(0);
        this.resultTitle.setText(z ? "Reel caption" : "Short film script");
        this.resultMeta.setText("writing…");
        this.resultText.setText("");
        ApiService.ask(this.store.baseUrl(), this.store.apiKey(), Prompts.CHAT_SYSTEM_MALAYALAM, (z ? Prompts.CAPTION : Prompts.SCRIPT) + str, false, new ApiService.Cb() { // from class: com.ajmal.ajuone.StudioScreen.1
            @Override // com.ajmal.ajuone.ApiService.Cb
            public void onText(String str2) {
                StudioScreen.this.lastText = str2;
                StudioScreen.this.resultMeta.setText(new SimpleDateFormat("d MMM, h:mm a", Locale.getDefault()).format(new Date()));
                StudioScreen.this.resultText.setText(str2);
            }

            @Override // com.ajmal.ajuone.ApiService.Cb
            public void onError(String str2) {
                StudioScreen.this.lastText = "";
                StudioScreen.this.resultMeta.setText(str2);
                StudioScreen.this.resultText.setText("");
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void shareLast() {
        if (this.lastText.isEmpty()) {
            this.act.toast("Nothing to share yet");
            return;
        }
        Intent intent = new Intent("android.intent.action.SEND");
        intent.setType("text/plain");
        intent.putExtra("android.intent.extra.TEXT", this.lastText);
        this.act.startActivity(Intent.createChooser(intent, "Share"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void saveLast() {
        if (this.lastText.isEmpty()) {
            this.act.toast("Nothing to save yet");
            return;
        }
        JSONArray readSaved = readSaved();
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("kind", this.lastKind);
            jSONObject.put(ReminderScheduler.EXTRA_TEXT, this.lastText);
            jSONObject.put("ts", System.currentTimeMillis());
            readSaved.put(jSONObject);
        } catch (Exception e) {
        }
        JSONArray jSONArray = new JSONArray();
        for (int max = Math.max(0, readSaved.length() - 20); max < readSaved.length(); max++) {
            JSONObject optJSONObject = readSaved.optJSONObject(max);
            if (optJSONObject != null) {
                jSONArray.put(optJSONObject);
            }
        }
        this.prefs.edit().putString("saved", jSONArray.toString()).apply();
        renderSaved();
        this.act.toast("Saved");
    }

    private JSONArray readSaved() {
        try {
            return new JSONArray(this.prefs.getString("saved", "[]"));
        } catch (Exception e) {
            return new JSONArray();
        }
    }

    private void renderSaved() {
        LinearLayout linearLayout = this.savedList;
        if (linearLayout == null) {
            return;
        }
        linearLayout.removeAllViews();
        JSONArray readSaved = readSaved();
        if (readSaved.length() == 0) {
            MainActivity mainActivity = this.act;
            TextView label = Ui.label(mainActivity, "Nothing saved yet. Write something and tap Save.", 12.5f, Ui.TEXT_FAINT, Ui.body(mainActivity));
            label.setPadding(0, Ui.dp(this.act, 4.0f), 0, 0);
            this.savedList.addView(label);
            return;
        }
        for (int length = readSaved.length() - 1; length >= 0; length--) {
            final JSONObject optJSONObject = readSaved.optJSONObject(length);
            if (optJSONObject != null) {
                LinearLayout linearLayout2 = new LinearLayout(this.act);
                linearLayout2.setOrientation(1);
                linearLayout2.setPadding(Ui.dp(this.act, 14.0f), Ui.dp(this.act, 12.0f), Ui.dp(this.act, 14.0f), Ui.dp(this.act, 12.0f));
                linearLayout2.setBackground(Ui.roundStroke(Ui.CARD, Ui.STROKE, 16.0f, 1, this.act));
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
                layoutParams.bottomMargin = Ui.dp(this.act, 8.0f);
                linearLayout2.setLayoutParams(layoutParams);
                final String optString = optJSONObject.optString(ReminderScheduler.EXTRA_TEXT);
                TextView label2 = Ui.label(this.act, optString.length() > 180 ? optString.substring(0, 180) + "…" : optString, 13.0f, Ui.TEXT, Ui.body(this.act));
                label2.setLineSpacing(Ui.dp(this.act, 3.0f), 1.0f);
                linearLayout2.addView(label2);
                TextView label3 = Ui.label(this.act, ("caption".equals(optJSONObject.optString("kind")) ? "Caption" : "Script") + " · " + new SimpleDateFormat("d MMM, h:mm a", Locale.getDefault()).format(new Date(optJSONObject.optLong("ts"))), 11.0f, Ui.TEXT_FAINT, Ui.body(this.act));
                label3.setPadding(0, Ui.dp(this.act, 5.0f), 0, 0);
                linearLayout2.addView(label3);
                linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.StudioScreen$$ExternalSyntheticLambda7
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        StudioScreen.this.m94lambda$renderSaved$5$comajmalajuoneStudioScreen(optString, optJSONObject, view);
                    }
                });
                this.savedList.addView(linearLayout2);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$renderSaved$5$com-ajmal-ajuone-StudioScreen, reason: not valid java name */
    public /* synthetic */ void m94lambda$renderSaved$5$comajmalajuoneStudioScreen(String str, JSONObject jSONObject, View view) {
        this.lastText = str;
        this.lastKind = jSONObject.optString("kind");
        this.resultCard.setVisibility(0);
        this.resultTitle.setText("caption".equals(this.lastKind) ? "Reel caption" : "Short film script");
        this.resultMeta.setText("saved");
        this.resultText.setText(str);
    }
}
