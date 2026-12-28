package com.ajmal.ajuone;

import android.content.SharedPreferences;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.ajmal.ajuone.ApiService;
import com.ajmal.ajuone.Weather;

/* loaded from: classes.dex */
public class BriefScreen {
    private final MainActivity act;
    private TextView newsMeta;
    private View newsRefresh;
    private TextView newsText;
    private EditText place;
    private final SharedPreferences prefs;
    private final Store store;
    private TextView weatherMeta;
    private View weatherRefresh;
    private TextView weatherText;

    public BriefScreen(MainActivity mainActivity, Store store) {
        this.act = mainActivity;
        this.store = store;
        this.prefs = mainActivity.getSharedPreferences("brief", 0);
    }

    public View build() {
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(Ui.dp(this.act, 18.0f), Ui.dp(this.act, 14.0f), Ui.dp(this.act, 18.0f), 0);
        MainActivity mainActivity = this.act;
        linearLayout.addView(Ui.label(mainActivity, "Brief", 22.0f, Ui.TEXT, Ui.displayBold(mainActivity)));
        MainActivity mainActivity2 = this.act;
        TextView label = Ui.label(mainActivity2, "Weather and Kerala news, Malayalam first", 12.5f, Ui.TEXT_FAINT, Ui.body(mainActivity2));
        label.setPadding(0, Ui.dp(this.act, 3.0f), 0, Ui.dp(this.act, 14.0f));
        linearLayout.addView(label);
        ScrollView scrollView = new ScrollView(this.act);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout2 = new LinearLayout(this.act);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(0, 0, 0, Ui.dp(this.act, 24.0f));
        scrollView.addView(linearLayout2, new LinearLayout.LayoutParams(-1, -2));
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout card = card();
        LinearLayout linearLayout3 = new LinearLayout(this.act);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        MainActivity mainActivity3 = this.act;
        linearLayout3.addView(Ui.label(mainActivity3, "Weather", 15.5f, Ui.TEXT, Ui.displayBold(mainActivity3)), new LinearLayout.LayoutParams(0, -2, 1.0f));
        View refreshButton = refreshButton(new Runnable() { // from class: com.ajmal.ajuone.BriefScreen$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                BriefScreen.this.m9lambda$build$0$comajmalajuoneBriefScreen();
            }
        });
        this.weatherRefresh = refreshButton;
        linearLayout3.addView(refreshButton);
        card.addView(linearLayout3);
        LinearLayout linearLayout4 = new LinearLayout(this.act);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout4.setPadding(0, Ui.dp(this.act, 10.0f), 0, Ui.dp(this.act, 10.0f));
        EditText editText = new EditText(this.act);
        this.place = editText;
        editText.setText(this.prefs.getString("place", "Kochi"));
        this.place.setSingleLine(true);
        this.place.setTextColor(Ui.TEXT);
        this.place.setTextSize(13.0f);
        this.place.setTypeface(Ui.body(this.act));
        this.place.setHint("Place");
        this.place.setHintTextColor(Ui.TEXT_FAINT);
        this.place.setBackground(Ui.roundStroke(Ui.CARD_HI, Ui.STROKE, 12.0f, 1, this.act));
        this.place.setPadding(Ui.dp(this.act, 10.0f), Ui.dp(this.act, 7.0f), Ui.dp(this.act, 10.0f), Ui.dp(this.act, 7.0f));
        linearLayout4.addView(this.place, new LinearLayout.LayoutParams(0, -2, 1.0f));
        card.addView(linearLayout4);
        MainActivity mainActivity4 = this.act;
        TextView label2 = Ui.label(mainActivity4, "", 14.0f, Ui.TEXT, Ui.body(mainActivity4));
        this.weatherText = label2;
        label2.setLineSpacing(Ui.dp(this.act, 4.0f), 1.0f);
        card.addView(this.weatherText);
        MainActivity mainActivity5 = this.act;
        TextView label3 = Ui.label(mainActivity5, "", 11.0f, Ui.TEXT_FAINT, Ui.body(mainActivity5));
        this.weatherMeta = label3;
        label3.setPadding(0, Ui.dp(this.act, 8.0f), 0, 0);
        card.addView(this.weatherMeta);
        linearLayout2.addView(card);
        linearLayout2.addView(new View(this.act), new LinearLayout.LayoutParams(-1, Ui.dp(this.act, 10.0f)));
        LinearLayout card2 = card();
        LinearLayout linearLayout5 = new LinearLayout(this.act);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        MainActivity mainActivity6 = this.act;
        linearLayout5.addView(Ui.label(mainActivity6, "Kerala news", 15.5f, Ui.TEXT, Ui.displayBold(mainActivity6)), new LinearLayout.LayoutParams(0, -2, 1.0f));
        View refreshButton2 = refreshButton(new Runnable() { // from class: com.ajmal.ajuone.BriefScreen$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                BriefScreen.this.m10lambda$build$1$comajmalajuoneBriefScreen();
            }
        });
        this.newsRefresh = refreshButton2;
        linearLayout5.addView(refreshButton2);
        card2.addView(linearLayout5);
        MainActivity mainActivity7 = this.act;
        TextView label4 = Ui.label(mainActivity7, "", 14.0f, Ui.TEXT, Ui.body(mainActivity7));
        this.newsText = label4;
        label4.setLineSpacing(Ui.dp(this.act, 5.0f), 1.0f);
        this.newsText.setPadding(0, Ui.dp(this.act, 10.0f), 0, 0);
        card2.addView(this.newsText);
        MainActivity mainActivity8 = this.act;
        TextView label5 = Ui.label(mainActivity8, "", 11.0f, Ui.TEXT_FAINT, Ui.body(mainActivity8));
        this.newsMeta = label5;
        label5.setPadding(0, Ui.dp(this.act, 8.0f), 0, 0);
        card2.addView(this.newsMeta);
        linearLayout2.addView(card2);
        renderWeather();
        renderNews();
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$0$com-ajmal-ajuone-BriefScreen, reason: not valid java name */
    public /* synthetic */ void m9lambda$build$0$comajmalajuoneBriefScreen() {
        loadWeather(true);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$1$com-ajmal-ajuone-BriefScreen, reason: not valid java name */
    public /* synthetic */ void m10lambda$build$1$comajmalajuoneBriefScreen() {
        loadNews(true);
    }

    public void refresh() {
        renderWeather();
        renderNews();
    }

    private LinearLayout card() {
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(Ui.dp(this.act, 16.0f), Ui.dp(this.act, 15.0f), Ui.dp(this.act, 16.0f), Ui.dp(this.act, 14.0f));
        linearLayout.setBackground(Ui.roundStroke(Ui.CARD, Ui.STROKE, 20.0f, 1, this.act));
        return linearLayout;
    }

    private View refreshButton(final Runnable runnable) {
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(Ui.dp(this.act, 10.0f), Ui.dp(this.act, 6.0f), Ui.dp(this.act, 10.0f), Ui.dp(this.act, 6.0f));
        linearLayout.setBackground(Ui.ripple(Ui.roundStroke(Ui.CARD_HI, Ui.STROKE, 14.0f, 1, this.act), Ui.alpha(Ui.ACCENT, 0.14f)));
        linearLayout.addView(new IconView(this.act, 17, Ui.ACCENT), new LinearLayout.LayoutParams(Ui.dp(this.act, 14.0f), Ui.dp(this.act, 14.0f)));
        MainActivity mainActivity = this.act;
        TextView label = Ui.label(mainActivity, "Refresh", 11.5f, Ui.ACCENT, Ui.bodyMedium(mainActivity));
        label.setPadding(Ui.dp(this.act, 6.0f), 0, 0, 0);
        linearLayout.addView(label);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.BriefScreen$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderWeather() {
        String string = this.prefs.getString("weather", "");
        long j = this.prefs.getLong("weather_ts", 0L);
        if (string.isEmpty()) {
            this.weatherText.setTextColor(Ui.TEXT_FAINT);
            this.weatherText.setText("Tap Refresh to see today's weather.");
            this.weatherMeta.setText("");
        } else {
            this.weatherText.setTextColor(Ui.TEXT);
            this.weatherText.setText(string);
            this.weatherMeta.setText("updated " + ago(j));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderNews() {
        String string = this.prefs.getString("news", "");
        long j = this.prefs.getLong("news_ts", 0L);
        if (string.isEmpty()) {
            this.newsText.setTextColor(Ui.TEXT_FAINT);
            this.newsText.setText("Tap Refresh for today's Kerala headlines in Malayalam.");
            this.newsMeta.setText("");
        } else {
            this.newsText.setTextColor(Ui.TEXT);
            this.newsText.setText(string);
            this.newsMeta.setText("updated " + ago(j));
        }
    }

    private String ago(long j) {
        if (j <= 0) {
            return "never";
        }
        long currentTimeMillis = System.currentTimeMillis() - j;
        if (currentTimeMillis < 60000) {
            return "just now";
        }
        if (currentTimeMillis < 3600000) {
            return (currentTimeMillis / 60000) + " min ago";
        }
        if (currentTimeMillis < 86400000) {
            return (currentTimeMillis / 3600000) + " h ago";
        }
        return (currentTimeMillis / 86400000) + " d ago";
    }

    private void loadWeather(boolean z) {
        String trim = this.place.getText().toString().trim();
        if (trim.isEmpty()) {
            trim = "Kochi";
        }
        this.prefs.edit().putString("place", trim).apply();
        this.weatherText.setTextColor(Ui.TEXT_DIM);
        this.weatherText.setText("Looking up the weather in " + trim + "…");
        this.weatherMeta.setText("");
        Weather.fetch(trim, new Weather.Cb() { // from class: com.ajmal.ajuone.BriefScreen.1
            @Override // com.ajmal.ajuone.Weather.Cb
            public void onText(String str) {
                BriefScreen.this.prefs.edit().putString("weather", str).putLong("weather_ts", System.currentTimeMillis()).apply();
                BriefScreen.this.renderWeather();
            }

            @Override // com.ajmal.ajuone.Weather.Cb
            public void onError(String str) {
                BriefScreen.this.weatherText.setTextColor(Ui.DANGER);
                BriefScreen.this.weatherText.setText(str);
                BriefScreen.this.weatherMeta.setText("");
            }
        });
    }

    private void loadNews(boolean z) {
        if (!this.store.hasKey()) {
            this.act.toast("Add your device key in Settings first");
            this.act.openSettings();
        } else {
            this.newsText.setTextColor(Ui.TEXT_DIM);
            this.newsText.setText("Fetching today's Kerala headlines…");
            this.newsMeta.setText("");
            ApiService.ask(this.store.baseUrl(), this.store.apiKey(), Prompts.CHAT_SYSTEM_MALAYALAM, Prompts.NEWS, true, new ApiService.Cb() { // from class: com.ajmal.ajuone.BriefScreen.2
                @Override // com.ajmal.ajuone.ApiService.Cb
                public void onText(String str) {
                    BriefScreen.this.prefs.edit().putString("news", str).putLong("news_ts", System.currentTimeMillis()).apply();
                    BriefScreen.this.renderNews();
                }

                @Override // com.ajmal.ajuone.ApiService.Cb
                public void onError(String str) {
                    BriefScreen.this.newsText.setTextColor(Ui.DANGER);
                    BriefScreen.this.newsText.setText(str);
                    BriefScreen.this.newsMeta.setText("");
                }
            });
        }
    }
}
