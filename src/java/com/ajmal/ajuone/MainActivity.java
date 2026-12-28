package com.ajmal.ajuone;

import android.app.Activity;
import android.app.Dialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.ajmal.ajuone.ApiClient;
import com.ajmal.ajuone.DeviceActions;
import com.ajmal.ajuone.MainActivity;
import com.ajmal.ajuone.SpeechHelper;
import com.ajmal.ajuone.UpdateManager;
import com.ajmal.ajuone.Weather;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class MainActivity extends Activity implements SpeechHelper.Listener {
    private static final int MATCH = -1;
    private static final int REQ_DEVICE = 42;
    private static final int REQ_MIC = 41;
    private static final int WRAP = -2;
    private ApiClient api;
    private EditText baseField;
    private BriefScreen briefScreen;
    private View briefView;
    private int bubbleMax;
    private boolean busy;
    private boolean cancelled;
    private LinearLayout chatScreen;
    private FrameLayout contentArea;
    private LinearLayout contentColumn;
    private int currentTab;
    private View emptyState;
    private View historyPanel;
    private EditText input;
    private EditText keyField;
    private TextView langChip;
    private boolean listening;
    private LinearLayout messageList;
    private View micButton;
    private IconView micIcon;
    private TextView modeChip;
    private LinearLayout nav;
    private NotesScreen notesScreen;
    private NotesStore notesStore;
    private View notesView;
    private DeviceActions.Command pendingCommand;
    private UpdateManager.Info pendingUpdate;
    private FrameLayout root;
    private FrameLayout screensHost;
    private ScrollView scroll;
    private View sendButton;
    private IconView sendIcon;
    private View settingsPanel;
    private SpeechHelper speech;
    private View splash;
    private TextView statusText;
    private Store store;
    private StringBuilder streamingBuf;
    private TextView streamingView;
    private StudioScreen studioScreen;
    private View studioView;
    private TextView testResult;
    private View typingRow;
    private TextView updatePill;
    private TextView updateResult;
    private TextView versionLine;
    private String pendingUserText = "";
    private final LinearLayout[] navItems = new LinearLayout[4];
    private final IconView[] navIcons = new IconView[4];
    private final TextView[] navLabels = new TextView[4];
    private String pendingCommandText = "";

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Store store = new Store(this);
        this.store = store;
        this.api = new ApiClient(store.baseUrl(), this.store.apiKey());
        this.bubbleMax = (int) (getResources().getDisplayMetrics().widthPixels * 0.78f);
        FrameLayout frameLayout = new FrameLayout(this);
        this.root = frameLayout;
        frameLayout.setBackgroundColor(Ui.BG);
        this.root.addView(new AuroraView(this), new FrameLayout.LayoutParams(MATCH, MATCH));
        setContentView(this.root);
        LinearLayout linearLayout = new LinearLayout(this);
        this.contentColumn = linearLayout;
        linearLayout.setOrientation(1);
        this.root.addView(this.contentColumn, new FrameLayout.LayoutParams(MATCH, MATCH));
        FrameLayout frameLayout2 = new FrameLayout(this);
        this.contentArea = frameLayout2;
        this.contentColumn.addView(frameLayout2, new LinearLayout.LayoutParams(MATCH, 0, 1.0f));
        this.notesStore = new NotesStore(this);
        buildChat();
        buildScreens();
        buildNav();
        showTab(0, false);
        buildSettings();
        buildHistory();
        buildSplash();
        SpeechHelper speechHelper = new SpeechHelper(this);
        this.speech = speechHelper;
        speechHelper.setListener(this);
        renderCurrentConversation();
        refreshStatus();
    }

    private void buildChat() {
        LinearLayout linearLayout = new LinearLayout(this);
        this.chatScreen = linearLayout;
        linearLayout.setOrientation(1);
        this.chatScreen.setBackgroundColor(0);
        this.contentArea.addView(this.chatScreen, new FrameLayout.LayoutParams(MATCH, MATCH));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(Ui.dp(this, 20.0f), Ui.dp(this, 14.0f), Ui.dp(this, 12.0f), Ui.dp(this, 10.0f));
        this.chatScreen.addView(linearLayout2, new LinearLayout.LayoutParams(MATCH, WRAP));
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        TextView label = Ui.label(this, "Aju One", 21.0f, Ui.TEXT, Ui.displayBold(this));
        label.setLetterSpacing(0.01f);
        linearLayout3.addView(label);
        TextView label2 = Ui.label(this, "starting", 11.5f, Ui.TEXT_FAINT, Ui.bodyMedium(this));
        this.statusText = label2;
        label2.setPadding(0, Ui.dp(this, 2.0f), 0, 0);
        linearLayout3.addView(this.statusText);
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        linearLayout2.addView(iconButton(5, Ui.TEXT_DIM, new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m27lambda$buildChat$0$comajmalajuoneMainActivity(view);
            }
        }));
        linearLayout2.addView(iconButton(4, Ui.TEXT_DIM, new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m28lambda$buildChat$1$comajmalajuoneMainActivity(view);
            }
        }));
        linearLayout2.addView(iconButton(3, Ui.TEXT_DIM, new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda31
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m29lambda$buildChat$2$comajmalajuoneMainActivity(view);
            }
        }));
        ScrollView scrollView = new ScrollView(this);
        this.scroll = scrollView;
        scrollView.setVerticalScrollBarEnabled(false);
        this.scroll.setClipToPadding(false);
        this.scroll.setPadding(0, 0, 0, Ui.dp(this, 4.0f));
        LinearLayout linearLayout4 = new LinearLayout(this);
        this.messageList = linearLayout4;
        linearLayout4.setOrientation(1);
        this.messageList.setPadding(Ui.dp(this, 16.0f), Ui.dp(this, 8.0f), Ui.dp(this, 16.0f), Ui.dp(this, 8.0f));
        this.scroll.addView(this.messageList, new LinearLayout.LayoutParams(MATCH, WRAP));
        this.chatScreen.addView(this.scroll, new LinearLayout.LayoutParams(MATCH, 0, 1.0f));
        LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(1);
        linearLayout5.setPadding(Ui.dp(this, 14.0f), Ui.dp(this, 6.0f), Ui.dp(this, 14.0f), Ui.dp(this, 14.0f));
        this.chatScreen.addView(linearLayout5, new LinearLayout.LayoutParams(MATCH, WRAP));
        LinearLayout linearLayout6 = new LinearLayout(this);
        linearLayout6.setOrientation(0);
        linearLayout6.setGravity(16);
        linearLayout6.setPadding(Ui.dp(this, 4.0f), 0, Ui.dp(this, 4.0f), Ui.dp(this, 8.0f));
        TextView chip = chip(modeLabel(), Ui.ACCENT);
        this.modeChip = chip;
        chip.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m30lambda$buildChat$3$comajmalajuoneMainActivity(view);
            }
        });
        linearLayout6.addView(this.modeChip);
        TextView chip2 = chip(this.store.lang().startsWith("ml") ? "ML" : "EN", Ui.VIOLET);
        this.langChip = chip2;
        chip2.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda33
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m31lambda$buildChat$4$comajmalajuoneMainActivity(view);
            }
        });
        linearLayout6.addView(this.langChip);
        linearLayout6.addView(new View(this), new LinearLayout.LayoutParams(0, 1, 1.0f));
        linearLayout6.addView(Ui.label(this, "hold to copy a reply", 10.5f, Ui.TEXT_FAINT, Ui.body(this)));
        linearLayout5.addView(linearLayout6, new LinearLayout.LayoutParams(MATCH, WRAP));
        LinearLayout linearLayout7 = new LinearLayout(this);
        linearLayout7.setOrientation(0);
        linearLayout7.setGravity(80);
        linearLayout7.setPadding(Ui.dp(this, 6.0f), Ui.dp(this, 4.0f), Ui.dp(this, 6.0f), Ui.dp(this, 4.0f));
        linearLayout7.setBackground(Ui.roundStroke(Ui.CARD, Ui.STROKE, 26.0f, 1, this));
        linearLayout5.addView(linearLayout7, new LinearLayout.LayoutParams(MATCH, WRAP));
        EditText editText = new EditText(this);
        this.input = editText;
        editText.setBackground(null);
        this.input.setHint("Ask anything");
        this.input.setHintTextColor(Ui.TEXT_FAINT);
        this.input.setTextColor(Ui.TEXT);
        this.input.setTextSize(15.0f);
        this.input.setTypeface(Ui.body(this));
        this.input.setInputType(180225);
        this.input.setMaxLines(5);
        this.input.setMinLines(1);
        this.input.setPadding(Ui.dp(this, 12.0f), Ui.dp(this, 10.0f), Ui.dp(this, 6.0f), Ui.dp(this, 10.0f));
        this.input.setImeOptions(4);
        this.input.setSingleLine(false);
        this.input.addTextChangedListener(new TextWatcher() { // from class: com.ajmal.ajuone.MainActivity.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                if (MainActivity.this.sendButton == null) {
                    return;
                }
                MainActivity.this.sendButton.setAlpha((MainActivity.this.busy || (editable.toString().trim().length() > 0)) ? 1.0f : 0.45f);
            }
        });
        this.input.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda34
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return MainActivity.this.m32lambda$buildChat$5$comajmalajuoneMainActivity(textView, i, keyEvent);
            }
        });
        linearLayout7.addView(this.input, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        this.micButton = new FrameLayout(this);
        this.micIcon = new IconView(this, 2, Ui.TEXT_DIM);
        ((FrameLayout) this.micButton).addView(this.micIcon, new FrameLayout.LayoutParams(Ui.dp(this, 22.0f), Ui.dp(this, 22.0f), 17));
        this.micButton.setBackground(Ui.ripple(circle(Ui.alpha(Ui.TEXT_DIM, 0.06f)), Ui.alpha(Ui.ACCENT, 0.18f)));
        this.micButton.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda35
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m33lambda$buildChat$6$comajmalajuoneMainActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(Ui.dp(this, 42.0f), Ui.dp(this, 42.0f));
        layoutParams.setMargins(0, 0, Ui.dp(this, 2.0f), 0);
        linearLayout7.addView(this.micButton, layoutParams);
        this.sendButton = new FrameLayout(this);
        IconView iconView = new IconView(this, 1, -16379110);
        this.sendIcon = iconView;
        ((FrameLayout) this.sendButton).addView(iconView, new FrameLayout.LayoutParams(Ui.dp(this, 22.0f), Ui.dp(this, 22.0f), 17));
        this.sendButton.setBackground(Ui.ripple(Ui.gradient(Ui.ACCENT, Ui.CYAN, 21.0f, this), Ui.alpha(MATCH, 0.35f)));
        this.sendButton.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda36
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m34lambda$buildChat$7$comajmalajuoneMainActivity(view);
            }
        });
        linearLayout7.addView(this.sendButton, new LinearLayout.LayoutParams(Ui.dp(this, 42.0f), Ui.dp(this, 42.0f)));
        this.sendButton.setAlpha(0.45f);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildChat$0$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m27lambda$buildChat$0$comajmalajuoneMainActivity(View view) {
        newChat();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildChat$1$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m28lambda$buildChat$1$comajmalajuoneMainActivity(View view) {
        openHistory();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildChat$2$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m29lambda$buildChat$2$comajmalajuoneMainActivity(View view) {
        openSettings();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildChat$3$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m30lambda$buildChat$3$comajmalajuoneMainActivity(View view) {
        String str;
        String str2;
        String mode = this.store.mode();
        if (mode.equals("auto")) {
            str = "chat";
        } else {
            str = mode.equals("chat") ? "lookup" : "auto";
        }
        this.store.setMode(str);
        this.modeChip.setText(modeLabel());
        if (str.equals("auto")) {
            str2 = "Auto: lookups go to the tool route";
        } else {
            str2 = str.equals("chat") ? "Chat only: no web lookups" : "Lookup: web, weather, pages, translation";
        }
        toast(str2);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildChat$4$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m31lambda$buildChat$4$comajmalajuoneMainActivity(View view) {
        boolean startsWith = this.store.lang().startsWith("ml");
        this.store.setLang(startsWith ? "en-IN" : "ml-IN");
        this.langChip.setText(startsWith ? "EN" : "ML");
        toast(startsWith ? "Voice language: English" : "Voice language: Malayalam");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildChat$5$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ boolean m32lambda$buildChat$5$comajmalajuoneMainActivity(TextView textView, int i, KeyEvent keyEvent) {
        if (i == 4 || (keyEvent != null && keyEvent.getKeyCode() == 66 && keyEvent.getAction() == 0 && !keyEvent.isShiftPressed())) {
            send();
            return true;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildChat$6$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m33lambda$buildChat$6$comajmalajuoneMainActivity(View view) {
        onMic();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildChat$7$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m34lambda$buildChat$7$comajmalajuoneMainActivity(View view) {
        if (!this.busy) {
            send();
        } else {
            stopStreaming();
        }
    }

    private String modeLabel() {
        String mode = this.store.mode();
        return mode.equals("chat") ? "Chat" : mode.equals("lookup") ? "Lookup" : "Auto";
    }

    private TextView chip(String str, int i) {
        TextView label = Ui.label(this, str, 11.5f, i, Ui.bodySemi(this));
        label.setLetterSpacing(0.06f);
        label.setGravity(17);
        label.setPadding(Ui.dp(this, 11.0f), Ui.dp(this, 5.0f), Ui.dp(this, 11.0f), Ui.dp(this, 5.0f));
        label.setBackground(Ui.ripple(Ui.roundStroke(Ui.alpha(i, 0.1f), Ui.alpha(i, 0.32f), 20.0f, 1, this), Ui.alpha(i, 0.22f)));
        return label;
    }

    private GradientDrawable circle(int i) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(i);
        return gradientDrawable;
    }

    private View iconButton(int i, int i2, View.OnClickListener onClickListener) {
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.addView(new IconView(this, i, i2), new FrameLayout.LayoutParams(Ui.dp(this, 21.0f), Ui.dp(this, 21.0f), 17));
        frameLayout.setBackground(Ui.ripple(circle(Ui.alpha(i2, 0.05f)), Ui.alpha(Ui.ACCENT, 0.16f)));
        frameLayout.setOnClickListener(onClickListener);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(Ui.dp(this, 40.0f), Ui.dp(this, 40.0f));
        layoutParams.setMargins(Ui.dp(this, 2.0f), 0, 0, 0);
        frameLayout.setLayoutParams(layoutParams);
        return frameLayout;
    }

    private void renderCurrentConversation() {
        this.messageList.removeAllViews();
        this.emptyState = null;
        JSONArray messages = this.store.messages(this.store.current());
        if (messages.length() == 0) {
            showEmptyState();
            return;
        }
        for (int max = Math.max(0, messages.length() - 150); max < messages.length(); max++) {
            JSONObject optJSONObject = messages.optJSONObject(max);
            if (optJSONObject != null) {
                addBubble(optJSONObject.optString("r", "a"), optJSONObject.optString("t", ""), optJSONObject.optLong("ts", System.currentTimeMillis()), false, optJSONObject.optInt("e", 0) == 1);
            }
        }
        scrollToBottom();
    }

    private void showEmptyState() {
        String str;
        if (this.emptyState != null) {
            return;
        }
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        linearLayout.setPadding(Ui.dp(this, 22.0f), Ui.dp(this, 26.0f), Ui.dp(this, 22.0f), Ui.dp(this, 24.0f));
        linearLayout.setBackground(Ui.roundStroke(Ui.alpha(Ui.CARD, 0.85f), Ui.STROKE, 22.0f, 1, this));
        TextView label = Ui.label(this, "A", 26.0f, -16379110, Ui.displayBold(this));
        label.setGravity(17);
        label.setBackground(Ui.gradient(Ui.ACCENT, Ui.CYAN, 26.0f, this));
        linearLayout.addView(label, new LinearLayout.LayoutParams(Ui.dp(this, 52.0f), Ui.dp(this, 52.0f)));
        TextView label2 = Ui.label(this, "Aju One", 19.0f, Ui.TEXT, Ui.displayBold(this));
        label2.setPadding(0, Ui.dp(this, 14.0f), 0, 0);
        linearLayout.addView(label2);
        if (this.store.hasKey()) {
            str = "Ask anything. Lookups, weather, pages and translation run on your own private API.";
        } else {
            str = "Paste your device key in Settings to connect this app to your private API.";
        }
        TextView label3 = Ui.label(this, str, 13.5f, Ui.TEXT_DIM, Ui.body(this));
        label3.setGravity(17);
        label3.setLineSpacing(Ui.dp(this, 3.0f), 1.0f);
        label3.setPadding(0, Ui.dp(this, 8.0f), 0, 0);
        linearLayout.addView(label3);
        if (!this.store.hasKey()) {
            TextView label4 = Ui.label(this, "Open Settings", 13.5f, -16379110, Ui.bodySemi(this));
            label4.setGravity(17);
            label4.setPadding(Ui.dp(this, 18.0f), Ui.dp(this, 10.0f), Ui.dp(this, 18.0f), Ui.dp(this, 10.0f));
            label4.setBackground(Ui.ripple(Ui.gradient(Ui.ACCENT, Ui.CYAN, 20.0f, this), Ui.alpha(MATCH, 0.3f)));
            label4.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda16
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivity.this.m61lambda$showEmptyState$8$comajmalajuoneMainActivity(view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(WRAP, WRAP);
            layoutParams.topMargin = Ui.dp(this, 16.0f);
            linearLayout.addView(label4, layoutParams);
        }
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(MATCH, WRAP);
        layoutParams2.topMargin = Ui.dp(this, 18.0f);
        this.messageList.addView(linearLayout, layoutParams2);
        this.emptyState = linearLayout;
        linearLayout.setAlpha(0.0f);
        linearLayout.setTranslationY(Ui.dp(this, 14.0f));
        linearLayout.animate().alpha(1.0f).translationY(0.0f).setDuration(420L).setInterpolator(new DecelerateInterpolator()).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$showEmptyState$8$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m61lambda$showEmptyState$8$comajmalajuoneMainActivity(View view) {
        openSettings();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public View addBubble(String str, final String str2, long j, boolean z, boolean z2) {
        int i;
        int dp;
        View view = this.emptyState;
        if (view != null) {
            this.messageList.removeView(view);
            this.emptyState = null;
        }
        boolean z3 = !"u".equals(str);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(z3 ? 8388659 : 8388661);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(z3 ? 8388611 : 8388613);
        TextView textView = new TextView(this);
        textView.setText(str2);
        textView.setTextSize(15.0f);
        textView.setTypeface(Ui.body(this));
        textView.setLineSpacing(Ui.dp(this, 3.0f), 1.0f);
        textView.setTextIsSelectable(false);
        textView.setMaxWidth(this.bubbleMax);
        textView.setPadding(Ui.dp(this, 15.0f), Ui.dp(this, 11.0f), Ui.dp(this, 15.0f), Ui.dp(this, 11.0f));
        if (z2) {
            textView.setTextColor(-9767);
            textView.setBackground(Ui.roundStroke(Ui.alpha(Ui.DANGER, 0.1f), Ui.alpha(Ui.DANGER, 0.35f), 18.0f, 1, this));
        } else if (z3) {
            textView.setTextColor(Ui.TEXT);
            textView.setBackground(Ui.roundStroke(Ui.CARD, Ui.STROKE, 18.0f, 1, this));
        } else {
            textView.setTextColor(-16379110);
            textView.setBackground(Ui.gradient(Ui.ACCENT, Ui.CYAN, 18.0f, this));
        }
        textView.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda11
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view2) {
                return MainActivity.this.m26lambda$addBubble$9$comajmalajuoneMainActivity(str2, view2);
            }
        });
        linearLayout2.addView(textView);
        TextView label = Ui.label(this, timeOf(j), 10.0f, Ui.alpha(Ui.TEXT_FAINT, 0.9f), Ui.body(this));
        if (z3) {
            i = Ui.dp(this, 4.0f);
        } else {
            i = 0;
        }
        int dp2 = Ui.dp(this, 4.0f);
        if (!z3) {
            dp = Ui.dp(this, 4.0f);
        } else {
            dp = 0;
        }
        label.setPadding(i, dp2, dp, 0);
        linearLayout2.addView(label);
        if (z3) {
            TextView label2 = Ui.label(this, "A", 11.0f, -16379110, Ui.displayBold(this));
            label2.setGravity(17);
            label2.setBackground(Ui.gradient(Ui.ACCENT, Ui.VIOLET, 13.0f, this));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(Ui.dp(this, 26.0f), Ui.dp(this, 26.0f));
            layoutParams.setMargins(0, Ui.dp(this, 3.0f), Ui.dp(this, 9.0f), 0);
            linearLayout.addView(label2, layoutParams);
        }
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(WRAP, WRAP));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(MATCH, WRAP);
        layoutParams2.bottomMargin = Ui.dp(this, 12.0f);
        this.messageList.addView(linearLayout, layoutParams2);
        if (z) {
            linearLayout.setAlpha(0.0f);
            linearLayout.setTranslationY(Ui.dp(this, 16.0f));
            linearLayout.animate().alpha(1.0f).translationY(0.0f).setDuration(280L).setInterpolator(new DecelerateInterpolator()).start();
        }
        scrollToBottom();
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$addBubble$9$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ boolean m26lambda$addBubble$9$comajmalajuoneMainActivity(String str, View view) {
        copy(str);
        return true;
    }

    private String timeOf(long j) {
        return new SimpleDateFormat("h:mm a", Locale.getDefault()).format(new Date(j));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void scrollToBottom() {
        this.scroll.post(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda48
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m60lambda$scrollToBottom$10$comajmalajuoneMainActivity();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$scrollToBottom$10$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m60lambda$scrollToBottom$10$comajmalajuoneMainActivity() {
        this.scroll.fullScroll(130);
    }

    public void copy(String str) {
        ClipboardManager clipboardManager = (ClipboardManager) getSystemService("clipboard");
        if (clipboardManager != null) {
            clipboardManager.setPrimaryClip(ClipData.newPlainText("Aju One", str));
        }
        toast("Copied");
    }

    private void send() {
        if (this.busy) {
            return;
        }
        String trim = this.input.getText().toString().trim();
        if (trim.isEmpty()) {
            return;
        }
        DeviceActions.Command parse = DeviceActions.parse(trim);
        if (parse != null) {
            String[] permissionsFor = permissionsFor(parse);
            if (permissionsFor != null && !hasAll(permissionsFor)) {
                this.pendingCommand = parse;
                this.pendingCommandText = trim;
                requestPermissions(permissionsFor, REQ_DEVICE);
                return;
            } else {
                hideKeyboard();
                this.input.setText("");
                runDeviceCommand(trim, parse);
                return;
            }
        }
        if (isWeatherAsk(trim)) {
            hideKeyboard();
            this.input.setText("");
            handleWeather(trim);
        } else {
            if (!this.store.hasKey()) {
                toast("Add your device key in Settings first");
                openSettings();
                return;
            }
            hideKeyboard();
            this.input.setText("");
            this.pendingUserText = trim;
            this.store.addMessage(this.store.current(), "u", trim, routeOf(trim));
            addBubble("u", trim, System.currentTimeMillis(), true, false);
            runRequest(trim, routeOf(trim));
        }
    }

    private String routeOf(String str) {
        String mode = this.store.mode();
        if (mode.equals("chat")) {
            return "chat";
        }
        if (!mode.equals("lookup") && !looksLikeLookup(str)) {
            return "chat";
        }
        return "lookup";
    }

    static boolean looksLikeLookup(String str) {
        String lowerCase = str.toLowerCase(Locale.ROOT);
        if (lowerCase.contains("http://") || lowerCase.contains("https://") || lowerCase.contains("www.")) {
            return true;
        }
        String[] strArr = {"weather", "forecast", "temperature", "rain", "news", "latest", "today", "tonight", "right now", "current price", "price of", "how much is", "score", "stock", "who is", "who won", "what happened", "search", "look up", "lookup", "google", "translate", "meaning of", "when is", "where is", "open now", "release date", "trending", "summarise this", "summarize this"};
        for (int i = 0; i < 30; i++) {
            if (lowerCase.contains(strArr[i])) {
                return true;
            }
        }
        String[] strArr2 = {"കാലാവസ്ഥ", "വാർത്ത", "ഇന്ന്", "വില", "എത്രയാണ്", "ആരാണ്", "എവിടെ", "എപ്പോൾ", "പരിഭാഷ", "തിരയുക", "ഫലം", "മഴ"};
        for (int i2 = 0; i2 < 12; i2++) {
            if (str.contains(strArr2[i2])) {
                return true;
            }
        }
        return false;
    }

    private void runRequest(String str, final String str2) {
        this.busy = true;
        this.cancelled = false;
        updateSendButton();
        View typingIndicator = typingIndicator();
        this.typingRow = typingIndicator;
        this.messageList.addView(typingIndicator);
        scrollToBottom();
        JSONArray buildApiMessages = buildApiMessages(str);
        final ArrayList arrayList = new ArrayList();
        for (int i = 0; i < buildApiMessages.length(); i++) {
            JSONObject optJSONObject = buildApiMessages.optJSONObject(i);
            if (optJSONObject != null) {
                arrayList.add(optJSONObject);
            }
        }
        final AnonymousClass2 anonymousClass2 = new AnonymousClass2(str2, new boolean[]{false}, arrayList);
        new Thread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m59lambda$runRequest$11$comajmalajuoneMainActivity(str2, arrayList, anonymousClass2);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.ajmal.ajuone.MainActivity$2, reason: invalid class name */
    /* loaded from: classes.dex */
    public class AnonymousClass2 implements ApiClient.ChatListener {
        final /* synthetic */ List val$payload;
        final /* synthetic */ boolean[] val$retried;
        final /* synthetic */ String val$route;

        AnonymousClass2(String str, boolean[] zArr, List list) {
            this.val$route = str;
            this.val$retried = zArr;
            this.val$payload = list;
        }

        @Override // com.ajmal.ajuone.ApiClient.ChatListener
        public void onDelta(final String str) {
            MainActivity.this.runOnUiThread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$2$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.AnonymousClass2.this.m68lambda$onDelta$0$comajmalajuoneMainActivity$2(str);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$onDelta$0$com-ajmal-ajuone-MainActivity$2, reason: not valid java name */
        public /* synthetic */ void m68lambda$onDelta$0$comajmalajuoneMainActivity$2(String str) {
            if (MainActivity.this.cancelled) {
                return;
            }
            if (MainActivity.this.streamingView == null) {
                MainActivity.this.removeTyping();
                MainActivity.this.streamingBuf = new StringBuilder();
                MainActivity mainActivity = MainActivity.this;
                mainActivity.streamingView = (TextView) mainActivity.addBubble("a", "", System.currentTimeMillis(), true, false);
            }
            MainActivity.this.streamingBuf.append(str);
            MainActivity.this.streamingView.setText(MainActivity.this.streamingBuf.toString());
            MainActivity.this.scrollToBottom();
        }

        @Override // com.ajmal.ajuone.ApiClient.ChatListener
        public void onDone(final String str, final JSONArray jSONArray) {
            MainActivity mainActivity = MainActivity.this;
            final String str2 = this.val$route;
            final boolean[] zArr = this.val$retried;
            final List list = this.val$payload;
            mainActivity.runOnUiThread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$2$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.AnonymousClass2.this.m69lambda$onDone$1$comajmalajuoneMainActivity$2(str2, zArr, str, list, jSONArray);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$onDone$1$com-ajmal-ajuone-MainActivity$2, reason: not valid java name */
        public /* synthetic */ void m69lambda$onDone$1$comajmalajuoneMainActivity$2(String str, boolean[] zArr, String str2, List list, JSONArray jSONArray) {
            if (!"lookup".equals(str) && !zArr[0] && MainActivity.looksLikeRefusal(str2)) {
                zArr[0] = true;
                if (MainActivity.this.streamingView != null) {
                    MainActivity.this.streamingBuf = new StringBuilder();
                    MainActivity.this.streamingView.setText("ഒന്ന് നോക്കട്ടെ…");
                }
                MainActivity.this.retryWithLookup(list);
                return;
            }
            MainActivity.this.finishReply(str2, jSONArray, str, null);
        }

        @Override // com.ajmal.ajuone.ApiClient.ChatListener
        public void onError(final String str, final String str2) {
            MainActivity mainActivity = MainActivity.this;
            final String str3 = this.val$route;
            mainActivity.runOnUiThread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$2$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.AnonymousClass2.this.m70lambda$onError$2$comajmalajuoneMainActivity$2(str, str3, str2);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$onError$2$com-ajmal-ajuone-MainActivity$2, reason: not valid java name */
        public /* synthetic */ void m70lambda$onError$2$comajmalajuoneMainActivity$2(String str, String str2, String str3) {
            if (ApiClient.ERR_CANCELLED.equals(str)) {
                MainActivity mainActivity = MainActivity.this;
                mainActivity.finishReply(mainActivity.streamingBuf == null ? "" : MainActivity.this.streamingBuf.toString(), null, str2, "stopped");
            } else {
                MainActivity.this.finishReply(null, null, str2, str3);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$runRequest$11$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m59lambda$runRequest$11$comajmalajuoneMainActivity(String str, List list, ApiClient.ChatListener chatListener) {
        if (!"lookup".equals(str)) {
            this.api.chat(list, chatListener);
        } else {
            this.api.agent(list, chatListener);
        }
    }

    private JSONArray buildApiMessages(String str) {
        JSONArray jSONArray = new JSONArray();
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("role", "system");
            jSONObject.put("content", "ml".equals(this.store.replyLang()) ? Prompts.CHAT_SYSTEM_MALAYALAM : Prompts.CHAT_SYSTEM);
            jSONArray.put(jSONObject);
            JSONArray messages = this.store.messages(this.store.current());
            int length = messages.length();
            JSONObject optJSONObject = length > 0 ? messages.optJSONObject(length + MATCH) : null;
            if (optJSONObject != null && "u".equals(optJSONObject.optString("r")) && str.equals(optJSONObject.optString("t"))) {
                length += MATCH;
            }
            int max = Math.max(0, length - 40);
            while (true) {
                String str2 = "user";
                if (max >= length) {
                    break;
                }
                JSONObject optJSONObject2 = messages.optJSONObject(max);
                if (optJSONObject2 != null && optJSONObject2.optInt("e", 0) != 1) {
                    String optString = optJSONObject2.optString("t", "");
                    if (!optString.trim().isEmpty()) {
                        JSONObject jSONObject2 = new JSONObject();
                        if (!"u".equals(optJSONObject2.optString("r"))) {
                            str2 = "assistant";
                        }
                        jSONObject2.put("role", str2);
                        jSONObject2.put("content", optString);
                        jSONArray.put(jSONObject2);
                    }
                }
                max++;
            }
            JSONObject jSONObject3 = new JSONObject();
            jSONObject3.put("role", "user");
            jSONObject3.put("content", str);
            jSONArray.put(jSONObject3);
        } catch (Exception e) {
        }
        return jSONArray;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void finishReply(String str, JSONArray jSONArray, final String str2, String str3) {
        this.busy = false;
        updateSendButton();
        removeTyping();
        if (str3 != null) {
            this.streamingView = null;
            this.streamingBuf = null;
            if ("stopped".equals(str3)) {
                if (str != null && !str.trim().isEmpty()) {
                    this.store.addMessage(this.store.current(), "a", str + "\n\n(stopped)", str2);
                    return;
                }
                return;
            }
            final TextView textView = (TextView) addBubble("a", str3 + (this.pendingUserText.isEmpty() ? "" : "\n\nTap to retry."), System.currentTimeMillis(), true, true);
            if (!this.pendingUserText.isEmpty()) {
                textView.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda4
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MainActivity.this.m53lambda$finishReply$12$comajmalajuoneMainActivity(textView, str2, view);
                    }
                });
                return;
            }
            return;
        }
        String trim = str != null ? str.trim() : "";
        TextView textView2 = this.streamingView;
        if (textView2 != null) {
            textView2.setText(trim);
            this.streamingView = null;
            this.streamingBuf = null;
        } else if (!trim.isEmpty()) {
            addBubble("a", trim, System.currentTimeMillis(), true, false);
        }
        if (!trim.isEmpty()) {
            this.store.addMessage(this.store.current(), "a", trim, str2);
            if (this.store.voiceOn()) {
                this.speech.speak(trim, "auto".equals(this.store.replyLang()) ? null : this.store.replyLang());
            }
            scrollToBottom();
            return;
        }
        addBubble("a", "The API answered with an empty message. Try again.", System.currentTimeMillis(), true, true);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$finishReply$12$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m53lambda$finishReply$12$comajmalajuoneMainActivity(TextView textView, String str, View view) {
        this.messageList.removeView((View) textView.getParent().getParent());
        runRequest(this.pendingUserText, str);
    }

    private View typingIndicator() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(Ui.dp(this, 12.0f), Ui.dp(this, 6.0f), Ui.dp(this, 12.0f), Ui.dp(this, 6.0f));
        linearLayout2.setBackground(Ui.roundStroke(Ui.CARD, Ui.STROKE, 18.0f, 1, this));
        linearLayout2.addView(new TypingDots(this));
        TextView label = Ui.label(this, "thinking", 11.0f, Ui.TEXT_FAINT, Ui.body(this));
        label.setPadding(Ui.dp(this, 2.0f), 0, 0, 0);
        linearLayout2.addView(label);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(WRAP, WRAP);
        layoutParams.leftMargin = Ui.dp(this, 35.0f);
        linearLayout.addView(linearLayout2, layoutParams);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(MATCH, WRAP);
        layoutParams2.bottomMargin = Ui.dp(this, 12.0f);
        linearLayout.setLayoutParams(layoutParams2);
        linearLayout.setAlpha(0.0f);
        linearLayout.animate().alpha(1.0f).setDuration(200L).start();
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeTyping() {
        View view = this.typingRow;
        if (view != null) {
            this.messageList.removeView(view);
            this.typingRow = null;
        }
    }

    private void updateSendButton() {
        IconView iconView = this.sendIcon;
        if (iconView == null) {
            return;
        }
        iconView.setIcon(this.busy ? 10 : 1);
        this.sendButton.setAlpha((this.busy || this.input.getText().toString().trim().length() > 0) ? 1.0f : 0.45f);
        this.sendButton.animate().scaleX(this.busy ? 0.94f : 1.0f).scaleY(this.busy ? 0.94f : 1.0f).setDuration(140L).start();
    }

    private void stopStreaming() {
        this.cancelled = true;
        this.api.cancel();
        this.busy = false;
        updateSendButton();
        removeTyping();
        toast("Stopped");
    }

    private void newChat() {
        if (this.busy) {
            stopStreaming();
        }
        this.store.create();
        renderCurrentConversation();
        refreshStatus();
        toast("New chat");
    }

    private void buildSettings() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(Ui.BG);
        linearLayout.setVisibility(8);
        this.root.addView(linearLayout, new FrameLayout.LayoutParams(MATCH, MATCH));
        this.settingsPanel = linearLayout;
        linearLayout.addView(panelHeader("Settings", new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda38
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.closeSettings();
            }
        }), new LinearLayout.LayoutParams(MATCH, WRAP));
        ScrollView scrollView = new ScrollView(this);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(Ui.dp(this, 20.0f), Ui.dp(this, 4.0f), Ui.dp(this, 20.0f), Ui.dp(this, 28.0f));
        scrollView.addView(linearLayout2, new LinearLayout.LayoutParams(MATCH, WRAP));
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(MATCH, 0, 1.0f));
        linearLayout2.addView(sectionLabel("CONNECTION"));
        linearLayout2.addView(fieldLabel("Base URL"));
        EditText field = field(this.store.baseUrl(), 16, false);
        this.baseField = field;
        linearLayout2.addView(field);
        linearLayout2.addView(fieldLabel("Device key"));
        EditText field2 = field("", 129, true);
        this.keyField = field2;
        field2.setHint(this.store.hasKey() ? "Saved key in use. Paste a new key to replace" : "Paste your device key");
        linearLayout2.addView(this.keyField);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        linearLayout3.setPadding(0, Ui.dp(this, 14.0f), 0, 0);
        TextView primaryButton = primaryButton("Save", Ui.ACCENT);
        primaryButton.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda39
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m36lambda$buildSettings$13$comajmalajuoneMainActivity(view);
            }
        });
        linearLayout3.addView(primaryButton, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        TextView outlineButton = outlineButton("Test connection");
        outlineButton.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda40
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m37lambda$buildSettings$14$comajmalajuoneMainActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, WRAP, 1.0f);
        layoutParams.leftMargin = Ui.dp(this, 10.0f);
        linearLayout3.addView(outlineButton, layoutParams);
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(MATCH, WRAP));
        TextView label = Ui.label(this, "", 12.5f, Ui.TEXT_DIM, Ui.body(this));
        this.testResult = label;
        label.setPadding(0, Ui.dp(this, 12.0f), 0, 0);
        this.testResult.setLineSpacing(Ui.dp(this, 2.0f), 1.0f);
        linearLayout2.addView(this.testResult);
        linearLayout2.addView(sectionLabel("VOICE"));
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout4.addView(Ui.label(this, "Speak replies aloud", 14.0f, Ui.TEXT, Ui.body(this)), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        final TextView label2 = Ui.label(this, this.store.voiceOn() ? "On" : "Off", 12.0f, this.store.voiceOn() ? -16379110 : -7496784, Ui.bodySemi(this));
        label2.setGravity(17);
        label2.setPadding(Ui.dp(this, 14.0f), Ui.dp(this, 6.0f), Ui.dp(this, 14.0f), Ui.dp(this, 6.0f));
        final Runnable[] runnableArr = {new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m38lambda$buildSettings$15$comajmalajuoneMainActivity(label2);
            }
        }};
        runnableArr[0].run();
        label2.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda42
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m39lambda$buildSettings$16$comajmalajuoneMainActivity(runnableArr, view);
            }
        });
        linearLayout4.addView(label2);
        linearLayout2.addView(linearLayout4, new LinearLayout.LayoutParams(MATCH, WRAP));
        linearLayout2.addView(sectionLabel("REPLIES"));
        LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        linearLayout5.addView(Ui.label(this, "Reply language", 14.0f, Ui.TEXT, Ui.body(this)), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        final TextView[] textViewArr = new TextView[3];
        final String[] strArr = {"auto", "ml", "en"};
        String[] strArr2 = {"Auto", "ML", "EN"};
        final Runnable[] runnableArr2 = {new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda43
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m40lambda$buildSettings$17$comajmalajuoneMainActivity(strArr, textViewArr);
            }
        }};
        int i = 0;
        for (int i2 = 3; i < i2; i2 = 3) {
            final String str = strArr[i];
            TextView label3 = Ui.label(this, strArr2[i], 11.5f, Ui.TEXT_DIM, Ui.bodySemi(this));
            label3.setGravity(17);
            label3.setPadding(Ui.dp(this, 12.0f), Ui.dp(this, 7.0f), Ui.dp(this, 12.0f), Ui.dp(this, 7.0f));
            label3.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda44
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivity.this.m41lambda$buildSettings$18$comajmalajuoneMainActivity(str, runnableArr2, view);
                }
            });
            textViewArr[i] = label3;
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(WRAP, WRAP);
            layoutParams2.leftMargin = Ui.dp(this, 6.0f);
            linearLayout5.addView(label3, layoutParams2);
            i++;
        }
        runnableArr2[0].run();
        linearLayout2.addView(linearLayout5, new LinearLayout.LayoutParams(MATCH, WRAP));
        linearLayout2.addView(sectionLabel("UPDATES"));
        TextView label4 = Ui.label(this, "Aju One 2.0.1 (build 3)", 13.0f, Ui.TEXT_DIM, Ui.body(this));
        this.versionLine = label4;
        linearLayout2.addView(label4);
        if (!AppInfo.RELEASE_NOTES.isEmpty()) {
            TextView label5 = Ui.label(this, AppInfo.RELEASE_NOTES, 12.5f, Ui.TEXT_DIM, Ui.body(this));
            label5.setLineSpacing(Ui.dp(this, 3.0f), 1.0f);
            label5.setPadding(0, Ui.dp(this, 10.0f), 0, 0);
            linearLayout2.addView(label5);
        }
        TextView outlineButton2 = outlineButton("Check for updates");
        outlineButton2.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda45
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m42lambda$buildSettings$19$comajmalajuoneMainActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(WRAP, WRAP);
        layoutParams3.topMargin = Ui.dp(this, 12.0f);
        linearLayout2.addView(outlineButton2, layoutParams3);
        TextView label6 = Ui.label(this, "", 12.5f, Ui.TEXT_DIM, Ui.body(this));
        this.updateResult = label6;
        label6.setPadding(0, Ui.dp(this, 10.0f), 0, 0);
        linearLayout2.addView(this.updateResult);
        linearLayout2.addView(sectionLabel("DATA"));
        TextView label7 = Ui.label(this, "Clear all chats", 13.5f, Ui.DANGER, Ui.bodySemi(this));
        label7.setGravity(17);
        label7.setPadding(Ui.dp(this, 16.0f), Ui.dp(this, 11.0f), Ui.dp(this, 16.0f), Ui.dp(this, 11.0f));
        label7.setBackground(Ui.ripple(Ui.roundStroke(Ui.alpha(Ui.DANGER, 0.08f), Ui.alpha(Ui.DANGER, 0.35f), 18.0f, 1, this), Ui.alpha(Ui.DANGER, 0.16f)));
        label7.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda46
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m44lambda$buildSettings$21$comajmalajuoneMainActivity(view);
            }
        });
        linearLayout2.addView(label7, new LinearLayout.LayoutParams(WRAP, WRAP));
        TextView label8 = Ui.label(this, "The device key is encrypted with this phone's keystore and never leaves it. Chats stay in this app's private storage.", 11.5f, Ui.TEXT_FAINT, Ui.body(this));
        label8.setLineSpacing(Ui.dp(this, 3.0f), 1.0f);
        label8.setPadding(0, Ui.dp(this, 22.0f), 0, 0);
        linearLayout2.addView(label8);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildSettings$13$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m36lambda$buildSettings$13$comajmalajuoneMainActivity(View view) {
        saveSettings();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildSettings$14$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m37lambda$buildSettings$14$comajmalajuoneMainActivity(View view) {
        testConnection();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildSettings$15$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m38lambda$buildSettings$15$comajmalajuoneMainActivity(TextView textView) {
        GradientDrawable roundStroke;
        boolean voiceOn = this.store.voiceOn();
        textView.setText(voiceOn ? "On" : "Off");
        textView.setTextColor(voiceOn ? -16379110 : Ui.TEXT_DIM);
        if (voiceOn) {
            roundStroke = Ui.gradient(Ui.ACCENT, Ui.CYAN, 18.0f, this);
        } else {
            roundStroke = Ui.roundStroke(Ui.CARD, Ui.STROKE, 18.0f, 1, this);
        }
        textView.setBackground(Ui.ripple(roundStroke, Ui.alpha(Ui.ACCENT, 0.2f)));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildSettings$16$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m39lambda$buildSettings$16$comajmalajuoneMainActivity(Runnable[] runnableArr, View view) {
        this.store.setVoiceOn(!r3.voiceOn());
        runnableArr[0].run();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildSettings$17$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m40lambda$buildSettings$17$comajmalajuoneMainActivity(String[] strArr, TextView[] textViewArr) {
        String replyLang = this.store.replyLang();
        for (int i = 0; i < 3; i++) {
            boolean equals = strArr[i].equals(replyLang);
            TextView textView = textViewArr[i];
            textView.setTextColor(equals ? -16379110 : Ui.TEXT_DIM);
            textView.setBackground(equals ? Ui.ripple(Ui.gradient(Ui.ACCENT, Ui.CYAN, 16.0f, this), Ui.alpha(MATCH, 0.3f)) : Ui.ripple(Ui.roundStroke(Ui.CARD, Ui.STROKE, 16.0f, 1, this), Ui.alpha(Ui.ACCENT, 0.12f)));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildSettings$18$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m41lambda$buildSettings$18$comajmalajuoneMainActivity(String str, Runnable[] runnableArr, View view) {
        this.store.setReplyLang(str);
        runnableArr[0].run();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildSettings$19$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m42lambda$buildSettings$19$comajmalajuoneMainActivity(View view) {
        checkUpdates(true);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildSettings$21$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m44lambda$buildSettings$21$comajmalajuoneMainActivity(View view) {
        confirm("Clear all chats?", "Every saved conversation on this phone is deleted. This cannot be undone.", "Clear", new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m43lambda$buildSettings$20$comajmalajuoneMainActivity();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildSettings$20$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m43lambda$buildSettings$20$comajmalajuoneMainActivity() {
        this.store.clearAll();
        renderCurrentConversation();
        refreshStatus();
        toast("Chats cleared");
    }

    private View panelHeader(String str, final Runnable runnable) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(Ui.dp(this, 8.0f), Ui.dp(this, 10.0f), Ui.dp(this, 16.0f), Ui.dp(this, 8.0f));
        linearLayout.addView(iconButton(6, Ui.TEXT_DIM, new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        }));
        TextView label = Ui.label(this, str, 19.0f, Ui.TEXT, Ui.displayBold(this));
        label.setPadding(Ui.dp(this, 6.0f), 0, 0, 0);
        linearLayout.addView(label);
        return linearLayout;
    }

    private TextView sectionLabel(String str) {
        TextView label = Ui.label(this, str, 10.5f, Ui.TEXT_FAINT, Ui.bodySemi(this));
        label.setLetterSpacing(0.16f);
        label.setPadding(0, Ui.dp(this, 24.0f), 0, Ui.dp(this, 10.0f));
        return label;
    }

    private TextView fieldLabel(String str) {
        TextView label = Ui.label(this, str, 12.0f, Ui.TEXT_DIM, Ui.bodyMedium(this));
        label.setPadding(Ui.dp(this, 2.0f), Ui.dp(this, 6.0f), 0, Ui.dp(this, 6.0f));
        return label;
    }

    private EditText field(String str, int i, boolean z) {
        EditText editText = new EditText(this);
        editText.setText(str);
        editText.setInputType(i);
        editText.setTextColor(Ui.TEXT);
        editText.setHintTextColor(Ui.TEXT_FAINT);
        editText.setTextSize(13.5f);
        editText.setTypeface(Ui.body(this));
        editText.setBackground(Ui.roundStroke(Ui.CARD, Ui.STROKE, 16.0f, 1, this));
        editText.setPadding(Ui.dp(this, 14.0f), Ui.dp(this, 12.0f), Ui.dp(this, 14.0f), Ui.dp(this, 12.0f));
        editText.setSingleLine(true);
        if (z) {
            editText.setTypeface(Typeface.MONOSPACE);
        }
        return editText;
    }

    private TextView primaryButton(String str, int i) {
        TextView label = Ui.label(this, str, 13.5f, -16379110, Ui.bodySemi(this));
        label.setGravity(17);
        label.setPadding(Ui.dp(this, 18.0f), Ui.dp(this, 12.0f), Ui.dp(this, 18.0f), Ui.dp(this, 12.0f));
        label.setBackground(Ui.ripple(Ui.gradient(i, Ui.CYAN, 18.0f, this), Ui.alpha(MATCH, 0.3f)));
        return label;
    }

    private TextView outlineButton(String str) {
        TextView label = Ui.label(this, str, 13.5f, Ui.TEXT, Ui.bodyMedium(this));
        label.setGravity(17);
        label.setPadding(Ui.dp(this, 18.0f), Ui.dp(this, 12.0f), Ui.dp(this, 18.0f), Ui.dp(this, 12.0f));
        label.setBackground(Ui.ripple(Ui.roundStroke(Ui.CARD, Ui.STROKE, 18.0f, 1, this), Ui.alpha(Ui.ACCENT, 0.14f)));
        return label;
    }

    private void saveSettings() {
        this.store.setBaseUrl(ApiClient.normalizeRoot(this.baseField.getText().toString().trim()));
        this.baseField.setText(this.store.baseUrl());
        String trim = this.keyField.getText().toString().trim();
        if (!trim.isEmpty()) {
            this.store.setApiKey(trim);
            this.keyField.setText("");
            this.keyField.setHint("Saved key in use. Paste a new key to replace");
        }
        this.api = new ApiClient(this.store.baseUrl(), this.store.apiKey());
        refreshStatus();
        toast("Saved");
    }

    private void testConnection() {
        saveSettings();
        this.testResult.setTextColor(Ui.TEXT_DIM);
        this.testResult.setText("Testing " + this.api.root() + " …");
        new Thread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda28
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m67lambda$testConnection$24$comajmalajuoneMainActivity();
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$testConnection$24$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m67lambda$testConnection$24$comajmalajuoneMainActivity() {
        final ApiClient.Health health = this.api.health();
        final String models = health.ok ? this.api.models() : null;
        runOnUiThread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m66lambda$testConnection$23$comajmalajuoneMainActivity(health, models);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$testConnection$23$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m66lambda$testConnection$23$comajmalajuoneMainActivity(ApiClient.Health health, String str) {
        if (health.ok) {
            if (!health.model.isEmpty()) {
                str = health.model;
            } else if (str == null) {
                str = "";
            }
            this.testResult.setTextColor(Ui.OK);
            this.testResult.setText("Connected." + (str.isEmpty() ? "" : " Model: " + str));
        } else {
            this.testResult.setTextColor(Ui.DANGER);
            this.testResult.setText(health.error);
        }
        refreshStatus();
    }

    public void openSettings() {
        this.baseField.setText(this.store.baseUrl());
        this.settingsPanel.setVisibility(0);
        this.settingsPanel.setTranslationX(getResources().getDisplayMetrics().widthPixels);
        this.settingsPanel.animate().translationX(0.0f).setDuration(320L).setInterpolator(new DecelerateInterpolator()).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeSettings() {
        hideKeyboard();
        this.settingsPanel.animate().translationX(getResources().getDisplayMetrics().widthPixels).setDuration(260L).setInterpolator(new DecelerateInterpolator()).withEndAction(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda47
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m50lambda$closeSettings$25$comajmalajuoneMainActivity();
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$closeSettings$25$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m50lambda$closeSettings$25$comajmalajuoneMainActivity() {
        this.settingsPanel.setVisibility(8);
    }

    private void buildHistory() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(Ui.BG);
        linearLayout.setVisibility(8);
        this.root.addView(linearLayout, new FrameLayout.LayoutParams(MATCH, MATCH));
        this.historyPanel = linearLayout;
        linearLayout.addView(panelHeader("Chats", new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.closeHistory();
            }
        }), new LinearLayout.LayoutParams(MATCH, WRAP));
        ScrollView scrollView = new ScrollView(this);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setId(1001);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(Ui.dp(this, 16.0f), Ui.dp(this, 8.0f), Ui.dp(this, 16.0f), Ui.dp(this, 24.0f));
        scrollView.addView(linearLayout2, new LinearLayout.LayoutParams(MATCH, WRAP));
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(MATCH, 0, 1.0f));
    }

    private void openHistory() {
        LinearLayout linearLayout = (LinearLayout) this.historyPanel.findViewById(1001);
        linearLayout.removeAllViews();
        JSONArray all = this.store.all();
        String optString = this.store.current().optString(ReminderScheduler.EXTRA_ID);
        float f = 13.0f;
        if (all.length() == 0) {
            linearLayout.addView(Ui.label(this, "No chats yet.", 13.0f, Ui.TEXT_DIM, Ui.body(this)));
        }
        int length = all.length() - 1;
        while (length >= 0) {
            final JSONObject optJSONObject = all.optJSONObject(length);
            if (optJSONObject != null) {
                LinearLayout linearLayout2 = new LinearLayout(this);
                linearLayout2.setOrientation(0);
                linearLayout2.setGravity(16);
                linearLayout2.setPadding(Ui.dp(this, 14.0f), Ui.dp(this, f), Ui.dp(this, 10.0f), Ui.dp(this, f));
                boolean equals = optJSONObject.optString(ReminderScheduler.EXTRA_ID).equals(optString);
                linearLayout2.setBackground(Ui.ripple(Ui.roundStroke(equals ? Ui.alpha(Ui.ACCENT, 0.07f) : Ui.CARD, equals ? Ui.alpha(Ui.ACCENT, 0.3f) : Ui.STROKE, 16.0f, 1, this), Ui.alpha(Ui.ACCENT, 0.12f)));
                LinearLayout linearLayout3 = new LinearLayout(this);
                linearLayout3.setOrientation(1);
                String optString2 = optJSONObject.optString("title");
                if (optString2.isEmpty()) {
                    optString2 = "New chat";
                }
                TextView label = Ui.label(this, optString2, 14.0f, Ui.TEXT, Ui.bodyMedium(this));
                label.setMaxLines(1);
                TextView label2 = Ui.label(this, stamp(optJSONObject.optLong("updated", 0L)), 11.0f, Ui.TEXT_FAINT, Ui.body(this));
                label2.setPadding(0, Ui.dp(this, 3.0f), 0, 0);
                linearLayout3.addView(label);
                linearLayout3.addView(label2);
                linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
                linearLayout2.addView(iconButton(7, Ui.TEXT_FAINT, new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda18
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MainActivity.this.m56lambda$openHistory$27$comajmalajuoneMainActivity(optJSONObject, view);
                    }
                }));
                linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda19
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MainActivity.this.m57lambda$openHistory$28$comajmalajuoneMainActivity(optJSONObject, view);
                    }
                });
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(MATCH, WRAP);
                layoutParams.bottomMargin = Ui.dp(this, 8.0f);
                linearLayout.addView(linearLayout2, layoutParams);
            }
            length += MATCH;
            f = 13.0f;
        }
        this.historyPanel.setVisibility(0);
        this.historyPanel.setTranslationX(-getResources().getDisplayMetrics().widthPixels);
        this.historyPanel.animate().translationX(0.0f).setDuration(320L).setInterpolator(new DecelerateInterpolator()).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openHistory$27$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m56lambda$openHistory$27$comajmalajuoneMainActivity(final JSONObject jSONObject, View view) {
        confirm("Delete this chat?", "This conversation is removed from the phone.", "Delete", new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda37
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m55lambda$openHistory$26$comajmalajuoneMainActivity(jSONObject);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openHistory$26$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m55lambda$openHistory$26$comajmalajuoneMainActivity(JSONObject jSONObject) {
        this.store.delete(jSONObject.optString(ReminderScheduler.EXTRA_ID));
        openHistory();
        renderCurrentConversation();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openHistory$28$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m57lambda$openHistory$28$comajmalajuoneMainActivity(JSONObject jSONObject, View view) {
        this.store.setCurrent(jSONObject.optString(ReminderScheduler.EXTRA_ID));
        renderCurrentConversation();
        closeHistory();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeHistory() {
        this.historyPanel.animate().translationX(-getResources().getDisplayMetrics().widthPixels).setDuration(260L).setInterpolator(new DecelerateInterpolator()).withEndAction(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda23
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m49lambda$closeHistory$29$comajmalajuoneMainActivity();
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$closeHistory$29$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m49lambda$closeHistory$29$comajmalajuoneMainActivity() {
        this.historyPanel.setVisibility(8);
    }

    private String stamp(long j) {
        if (j <= 0) {
            return "";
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
        return new SimpleDateFormat("d MMM, h:mm a", Locale.getDefault()).format(new Date(j));
    }

    private void buildSplash() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        linearLayout.setBackgroundColor(Ui.BG);
        TextView label = Ui.label(this, "A", 30.0f, -16379110, Ui.displayBold(this));
        label.setGravity(17);
        label.setBackground(Ui.gradient(Ui.ACCENT, Ui.VIOLET, 36.0f, this));
        linearLayout.addView(label, new LinearLayout.LayoutParams(Ui.dp(this, 76.0f), Ui.dp(this, 76.0f)));
        TextView label2 = Ui.label(this, "AJU ONE", 24.0f, Ui.TEXT, Ui.displayBold(this));
        label2.setLetterSpacing(0.22f);
        label2.setPadding(0, Ui.dp(this, 22.0f), 0, 0);
        linearLayout.addView(label2);
        TextView label3 = Ui.label(this, "private assistant", 11.5f, Ui.TEXT_FAINT, Ui.bodyMedium(this));
        label3.setLetterSpacing(0.18f);
        label3.setPadding(0, Ui.dp(this, 8.0f), 0, 0);
        linearLayout.addView(label3);
        this.root.addView(linearLayout, new FrameLayout.LayoutParams(MATCH, MATCH));
        this.splash = linearLayout;
        label.setScaleX(0.6f);
        label.setScaleY(0.6f);
        label.setAlpha(0.0f);
        label.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(520L).setInterpolator(new OvershootInterpolator(0.9f)).start();
        label2.setAlpha(0.0f);
        label2.setTranslationY(Ui.dp(this, 10.0f));
        label2.animate().alpha(1.0f).translationY(0.0f).setStartDelay(140L).setDuration(420L).start();
        label3.setAlpha(0.0f);
        label3.animate().alpha(1.0f).setStartDelay(260L).setDuration(420L).start();
        this.splash.postDelayed(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m46lambda$buildSplash$31$comajmalajuoneMainActivity();
            }
        }, 900L);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildSplash$31$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m46lambda$buildSplash$31$comajmalajuoneMainActivity() {
        this.splash.animate().alpha(0.0f).setDuration(320L).withEndAction(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m45lambda$buildSplash$30$comajmalajuoneMainActivity();
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildSplash$30$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m45lambda$buildSplash$30$comajmalajuoneMainActivity() {
        this.root.removeView(this.splash);
        this.splash = null;
        if (!this.store.hasKey()) {
            openSettings();
            toast("Paste your device key, then tap Test connection");
        } else {
            maybeAutoUpdateCheck();
        }
    }

    private void refreshStatus() {
        if (this.statusText == null) {
            return;
        }
        if (!this.store.hasKey()) {
            this.statusText.setText("no key yet");
            this.statusText.setTextColor(Ui.alpha(Ui.DANGER, 0.9f));
        } else {
            this.statusText.setText("ready · " + shortHost(this.api.root()));
            this.statusText.setTextColor(Ui.alpha(Ui.ACCENT, 0.9f));
        }
    }

    private String shortHost(String str) {
        try {
            String replace = str.replace("https://", "").replace("http://", "");
            int indexOf = replace.indexOf(47);
            return indexOf > 0 ? replace.substring(0, indexOf) : replace;
        } catch (Exception e) {
            return "private endpoint";
        }
    }

    private void onMic() {
        if (this.listening) {
            this.speech.stop();
            this.listening = false;
            paintMic(false);
        } else if (checkSelfPermission("android.permission.RECORD_AUDIO") != 0) {
            requestPermissions(new String[]{"android.permission.RECORD_AUDIO"}, REQ_MIC);
        } else {
            this.speech.start(this.store.lang());
        }
    }

    private void paintMic(boolean z) {
        IconView iconView = this.micIcon;
        if (iconView == null) {
            return;
        }
        iconView.setColor(z ? Ui.ACCENT : Ui.TEXT_DIM);
        this.micButton.animate().scaleX(z ? 1.08f : 1.0f).scaleY(z ? 1.08f : 1.0f).setDuration(180L).start();
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == REQ_DEVICE) {
            DeviceActions.Command command = this.pendingCommand;
            if (command != null) {
                this.pendingCommand = null;
                String[] permissionsFor = permissionsFor(command);
                if (permissionsFor == null || hasAll(permissionsFor)) {
                    hideKeyboard();
                    this.input.setText("");
                    runDeviceCommand(this.pendingCommandText, command);
                    return;
                }
                toast("That command needs a permission this phone did not grant");
                return;
            }
            return;
        }
        if (i == REQ_MIC) {
            if (iArr.length > 0 && iArr[0] == 0) {
                this.speech.start(this.store.lang());
            } else {
                toast("Microphone permission is needed for voice input");
            }
        }
    }

    @Override // com.ajmal.ajuone.SpeechHelper.Listener
    public void onPartial(String str) {
        this.input.setText(str);
        EditText editText = this.input;
        editText.setSelection(editText.getText().length());
    }

    @Override // com.ajmal.ajuone.SpeechHelper.Listener
    public void onFinal(String str) {
        this.input.setText(str);
        EditText editText = this.input;
        editText.setSelection(editText.getText().length());
        paintMic(false);
        if (!str.trim().isEmpty()) {
            send();
        }
    }

    @Override // com.ajmal.ajuone.SpeechHelper.Listener
    public void onError(String str) {
        paintMic(false);
        toast(str);
    }

    @Override // com.ajmal.ajuone.SpeechHelper.Listener
    public void onListening(boolean z) {
        this.listening = z;
        paintMic(z);
    }

    @Override // com.ajmal.ajuone.SpeechHelper.Listener
    public void onLevel(float f) {
        if (this.listening && this.micIcon != null) {
            float max = Math.max(0.0f, Math.min(0.22f, f * 0.22f)) + 1.0f;
            this.micIcon.setScaleX(max);
            this.micIcon.setScaleY(max);
        }
    }

    private void maybeAutoUpdateCheck() {
        if (System.currentTimeMillis() - this.store.lastUpdateCheck() < 600000) {
            return;
        }
        checkUpdates(false);
    }

    private void checkUpdates(final boolean z) {
        TextView textView;
        this.store.setLastUpdateCheck(System.currentTimeMillis());
        if (z && (textView = this.updateResult) != null) {
            textView.setTextColor(Ui.TEXT_DIM);
            this.updateResult.setText("Checking…");
        }
        UpdateManager.check(this, new UpdateManager.CheckCb() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda6
            @Override // com.ajmal.ajuone.UpdateManager.CheckCb
            public final void onResult(UpdateManager.Info info) {
                MainActivity.this.m48lambda$checkUpdates$33$comajmalajuoneMainActivity(z, info);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$checkUpdates$33$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m48lambda$checkUpdates$33$comajmalajuoneMainActivity(final boolean z, final UpdateManager.Info info) {
        runOnUiThread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m47lambda$checkUpdates$32$comajmalajuoneMainActivity(info, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$checkUpdates$32$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m47lambda$checkUpdates$32$comajmalajuoneMainActivity(UpdateManager.Info info, boolean z) {
        if (info.error != null && !info.error.isEmpty()) {
            TextView textView = this.updateResult;
            if (textView != null) {
                textView.setTextColor(Ui.TEXT_DIM);
                this.updateResult.setText(info.error);
            }
            if (z) {
                toast(info.error);
                return;
            }
            return;
        }
        if (info.available) {
            this.pendingUpdate = info;
            TextView textView2 = this.updatePill;
            if (textView2 != null) {
                textView2.setText("Update " + info.versionName + " ready");
                this.updatePill.setVisibility(0);
                this.updatePill.setAlpha(0.0f);
                this.updatePill.setTranslationY(Ui.dp(this, 10.0f));
                this.updatePill.animate().alpha(1.0f).translationY(0.0f).setDuration(280L).start();
            }
            TextView textView3 = this.updateResult;
            if (textView3 != null) {
                textView3.setTextColor(Ui.ACCENT);
                this.updateResult.setText("Version " + info.versionName + " is available.");
            }
            showUpdateDialog(info);
            return;
        }
        TextView textView4 = this.updateResult;
        if (textView4 != null) {
            textView4.setTextColor(Ui.OK);
            this.updateResult.setText("You are on the latest version (2.0.1).");
        }
        if (z) {
            toast("Already up to date");
        }
    }

    private void showUpdateDialog(final UpdateManager.Info info) {
        final Dialog dialog = new Dialog(this);
        dialog.requestWindowFeature(1);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(Ui.dp(this, 22.0f), Ui.dp(this, 22.0f), Ui.dp(this, 22.0f), Ui.dp(this, 18.0f));
        linearLayout.setBackground(Ui.roundStroke(Ui.CARD_HI, Ui.STROKE, 24.0f, 1, this));
        linearLayout.addView(Ui.label(this, "Update available", 19.0f, Ui.TEXT, Ui.displayBold(this)));
        TextView label = Ui.label(this, "Version " + info.versionName + " · you have 2.0.1", 12.5f, Ui.TEXT_DIM, Ui.body(this));
        label.setPadding(0, Ui.dp(this, 6.0f), 0, 0);
        linearLayout.addView(label);
        if (!info.notes.isEmpty()) {
            TextView label2 = Ui.label(this, info.notes, 13.0f, Ui.TEXT_DIM, Ui.body(this));
            label2.setLineSpacing(Ui.dp(this, 3.0f), 1.0f);
            label2.setPadding(0, Ui.dp(this, 12.0f), 0, 0);
            linearLayout.addView(label2);
        }
        final ProgressBar progressBar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        progressBar.setMax(100);
        progressBar.setProgress(0);
        progressBar.setVisibility(8);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(MATCH, Ui.dp(this, 4.0f));
        layoutParams.topMargin = Ui.dp(this, 16.0f);
        linearLayout.addView(progressBar, layoutParams);
        final TextView label3 = Ui.label(this, "", 11.5f, Ui.TEXT_FAINT, Ui.body(this));
        label3.setPadding(0, Ui.dp(this, 8.0f), 0, 0);
        linearLayout.addView(label3);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setPadding(0, Ui.dp(this, 18.0f), 0, 0);
        final TextView outlineButton = outlineButton("Later");
        outlineButton.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                dialog.dismiss();
            }
        });
        linearLayout2.addView(outlineButton, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        final TextView primaryButton = primaryButton("Update", Ui.ACCENT);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, WRAP, 1.0f);
        layoutParams2.leftMargin = Ui.dp(this, 10.0f);
        linearLayout2.addView(primaryButton, layoutParams2);
        linearLayout.addView(linearLayout2);
        primaryButton.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m65lambda$showUpdateDialog$39$comajmalajuoneMainActivity(primaryButton, outlineButton, progressBar, label3, info, dialog, view);
            }
        });
        dialog.setContentView(linearLayout);
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.addFlags(2);
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.dimAmount = 0.65f;
            window.setAttributes(attributes);
        }
        dialog.show();
        Window window2 = dialog.getWindow();
        if (window2 != null) {
            window2.setLayout((int) (getResources().getDisplayMetrics().widthPixels * 0.9f), WRAP);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$showUpdateDialog$39$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m65lambda$showUpdateDialog$39$comajmalajuoneMainActivity(final TextView textView, final TextView textView2, final ProgressBar progressBar, final TextView textView3, UpdateManager.Info info, final Dialog dialog, View view) {
        if (!UpdateManager.canInstall(this)) {
            toast("Allow installs for Aju One, then tap Update again");
            UpdateManager.openInstallPermission(this);
            return;
        }
        textView.setEnabled(false);
        textView.setAlpha(0.5f);
        textView2.setEnabled(false);
        progressBar.setVisibility(0);
        textView3.setText("Downloading…");
        UpdateManager.download(this, info, new UpdateManager.ProgressCb() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda24
            @Override // com.ajmal.ajuone.UpdateManager.ProgressCb
            public final void onProgress(int i, long j, long j2) {
                MainActivity.this.m62lambda$showUpdateDialog$36$comajmalajuoneMainActivity(progressBar, textView3, i, j, j2);
            }
        }, new UpdateManager.DoneCb() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda25
            @Override // com.ajmal.ajuone.UpdateManager.DoneCb
            public final void onDone(File file, String str) {
                MainActivity.this.m64lambda$showUpdateDialog$38$comajmalajuoneMainActivity(textView3, textView, textView2, dialog, file, str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$showUpdateDialog$36$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m62lambda$showUpdateDialog$36$comajmalajuoneMainActivity(final ProgressBar progressBar, final TextView textView, final int i, final long j, final long j2) {
        runOnUiThread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.lambda$showUpdateDialog$35(i, progressBar, textView, j2, j);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$showUpdateDialog$35(int i, ProgressBar progressBar, TextView textView, long j, long j2) {
        String str;
        if (i >= 0) {
            progressBar.setProgress(i);
        }
        if (j > 0) {
            str = "Downloading … " + i + "%";
        } else {
            str = "Downloading … " + (j2 / 1024) + " KB";
        }
        textView.setText(str);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$showUpdateDialog$38$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m64lambda$showUpdateDialog$38$comajmalajuoneMainActivity(final TextView textView, final TextView textView2, final TextView textView3, final Dialog dialog, final File file, final String str) {
        runOnUiThread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m63lambda$showUpdateDialog$37$comajmalajuoneMainActivity(str, textView, textView2, textView3, file, dialog);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$showUpdateDialog$37$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m63lambda$showUpdateDialog$37$comajmalajuoneMainActivity(String str, TextView textView, TextView textView2, TextView textView3, File file, Dialog dialog) {
        if (str != null) {
            textView.setText(str);
            textView2.setEnabled(true);
            textView2.setAlpha(1.0f);
            textView3.setEnabled(true);
            return;
        }
        if (!UpdateManager.isGenuine(this, file)) {
            textView.setText("This update is not signed with the app's key. Install cancelled.");
            textView2.setEnabled(true);
            textView2.setAlpha(1.0f);
            textView3.setEnabled(true);
            return;
        }
        dialog.dismiss();
        UpdateManager.install(this, file);
    }

    private void confirm(String str, String str2, String str3, final Runnable runnable) {
        final Dialog dialog = new Dialog(this);
        dialog.requestWindowFeature(1);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(Ui.dp(this, 22.0f), Ui.dp(this, 22.0f), Ui.dp(this, 22.0f), Ui.dp(this, 18.0f));
        linearLayout.setBackground(Ui.roundStroke(Ui.CARD_HI, Ui.STROKE, 24.0f, 1, this));
        linearLayout.addView(Ui.label(this, str, 18.0f, Ui.TEXT, Ui.displayBold(this)));
        TextView label = Ui.label(this, str2, 13.0f, Ui.TEXT_DIM, Ui.body(this));
        label.setLineSpacing(Ui.dp(this, 3.0f), 1.0f);
        label.setPadding(0, Ui.dp(this, 10.0f), 0, 0);
        linearLayout.addView(label);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setPadding(0, Ui.dp(this, 18.0f), 0, 0);
        TextView outlineButton = outlineButton("Cancel");
        outlineButton.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                dialog.dismiss();
            }
        });
        linearLayout2.addView(outlineButton, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        TextView label2 = Ui.label(this, str3, 13.5f, MATCH, Ui.bodySemi(this));
        label2.setGravity(17);
        label2.setPadding(Ui.dp(this, 18.0f), Ui.dp(this, 12.0f), Ui.dp(this, 18.0f), Ui.dp(this, 12.0f));
        label2.setBackground(Ui.ripple(Ui.gradient(-1750963, Ui.DANGER, 18.0f, this), Ui.alpha(MATCH, 0.3f)));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, WRAP, 1.0f);
        layoutParams.leftMargin = Ui.dp(this, 10.0f);
        label2.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.lambda$confirm$41(dialog, runnable, view);
            }
        });
        linearLayout2.addView(label2, layoutParams);
        linearLayout.addView(linearLayout2);
        dialog.setContentView(linearLayout);
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.addFlags(2);
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.dimAmount = 0.65f;
            window.setAttributes(attributes);
        }
        dialog.show();
        Window window2 = dialog.getWindow();
        if (window2 != null) {
            window2.setLayout((int) (getResources().getDisplayMetrics().widthPixels * 0.9f), WRAP);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$confirm$41(Dialog dialog, Runnable runnable, View view) {
        dialog.dismiss();
        runnable.run();
    }

    public void toast(String str) {
        Toast.makeText(this, str, 0).show();
    }

    private void hideKeyboard() {
        try {
            InputMethodManager inputMethodManager = (InputMethodManager) getSystemService("input_method");
            if (inputMethodManager != null) {
                inputMethodManager.hideSoftInputFromWindow(this.input.getWindowToken(), 0);
            }
        } catch (Exception e) {
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.settingsPanel.getVisibility() == 0) {
            closeSettings();
            return;
        }
        if (this.historyPanel.getVisibility() == 0) {
            closeHistory();
        } else {
            if (this.listening) {
                this.speech.stop();
                this.listening = false;
                paintMic(false);
                return;
            }
            super.onBackPressed();
        }
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        Store store = this.store;
        if (store != null) {
            store.save();
        }
        SpeechHelper speechHelper = this.speech;
        if (speechHelper != null) {
            speechHelper.stopSpeaking();
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        SpeechHelper speechHelper = this.speech;
        if (speechHelper != null) {
            speechHelper.shutdown();
        }
        ApiClient apiClient = this.api;
        if (apiClient != null) {
            apiClient.cancel();
        }
        super.onDestroy();
    }

    private void buildScreens() {
        FrameLayout frameLayout = new FrameLayout(this);
        this.screensHost = frameLayout;
        this.contentArea.addView(frameLayout, new FrameLayout.LayoutParams(MATCH, MATCH));
        BriefScreen briefScreen = new BriefScreen(this, this.store);
        this.briefScreen = briefScreen;
        View build = briefScreen.build();
        this.briefView = build;
        build.setVisibility(8);
        this.screensHost.addView(this.briefView, new FrameLayout.LayoutParams(MATCH, MATCH));
        StudioScreen studioScreen = new StudioScreen(this, this.store);
        this.studioScreen = studioScreen;
        View build2 = studioScreen.build();
        this.studioView = build2;
        build2.setVisibility(8);
        this.screensHost.addView(this.studioView, new FrameLayout.LayoutParams(MATCH, MATCH));
        NotesScreen notesScreen = new NotesScreen(this, this.notesStore);
        this.notesScreen = notesScreen;
        View build3 = notesScreen.build();
        this.notesView = build3;
        build3.setVisibility(8);
        this.screensHost.addView(this.notesView, new FrameLayout.LayoutParams(MATCH, MATCH));
        TextView label = Ui.label(this, "", 12.0f, -16379110, Ui.bodySemi(this));
        this.updatePill = label;
        label.setGravity(17);
        this.updatePill.setPadding(Ui.dp(this, 16.0f), Ui.dp(this, 9.0f), Ui.dp(this, 16.0f), Ui.dp(this, 9.0f));
        this.updatePill.setBackground(Ui.ripple(Ui.gradient(Ui.ACCENT, Ui.CYAN, 20.0f, this), Ui.alpha(MATCH, 0.3f)));
        this.updatePill.setVisibility(8);
        this.updatePill.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m35lambda$buildScreens$42$comajmalajuoneMainActivity(view);
            }
        });
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(WRAP, WRAP, 81);
        layoutParams.bottomMargin = Ui.dp(this, 108.0f);
        this.contentArea.addView(this.updatePill, layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$buildScreens$42$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m35lambda$buildScreens$42$comajmalajuoneMainActivity(View view) {
        UpdateManager.Info info = this.pendingUpdate;
        if (info != null) {
            showUpdateDialog(info);
        }
    }

    private void buildNav() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        View view = new View(this);
        view.setBackgroundColor(Ui.STROKE);
        linearLayout.addView(view, new LinearLayout.LayoutParams(MATCH, Ui.dp(this, 1.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this);
        this.nav = linearLayout2;
        linearLayout2.setOrientation(0);
        this.nav.setBackgroundColor(Ui.BG2);
        this.nav.setPadding(Ui.dp(this, 6.0f), Ui.dp(this, 6.0f), Ui.dp(this, 6.0f), Ui.dp(this, 8.0f));
        linearLayout.addView(this.nav, new LinearLayout.LayoutParams(MATCH, WRAP));
        this.contentColumn.addView(linearLayout, new LinearLayout.LayoutParams(MATCH, WRAP));
        this.nav.addView(navItem(13, "Chat", 0));
        this.nav.addView(navItem(14, "Brief", 1));
        this.nav.addView(navItem(15, "Studio", 2));
        this.nav.addView(navItem(16, "Notes", 3));
    }

    private LinearLayout navItem(int i, String str, final int i2) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        linearLayout.setPadding(0, Ui.dp(this, 6.0f), 0, Ui.dp(this, 6.0f));
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        linearLayout.setBackground(Ui.ripple(Ui.round(0, 16.0f, this), Ui.alpha(Ui.ACCENT, 0.1f)));
        IconView iconView = new IconView(this, i, Ui.TEXT_FAINT);
        linearLayout.addView(iconView, new LinearLayout.LayoutParams(Ui.dp(this, 22.0f), Ui.dp(this, 22.0f)));
        TextView label = Ui.label(this, str, 10.0f, Ui.TEXT_FAINT, Ui.bodyMedium(this));
        label.setPadding(0, Ui.dp(this, 3.0f), 0, 0);
        linearLayout.addView(label);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m54lambda$navItem$43$comajmalajuoneMainActivity(i2, view);
            }
        });
        this.navIcons[i2] = iconView;
        this.navLabels[i2] = label;
        this.navItems[i2] = linearLayout;
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$navItem$43$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m54lambda$navItem$43$comajmalajuoneMainActivity(int i, View view) {
        showTab(i, true);
    }

    private void showTab(int i, boolean z) {
        int i2;
        NotesScreen notesScreen;
        BriefScreen briefScreen;
        this.currentTab = i;
        View[] viewArr = {this.chatScreen, this.briefView, this.studioView, this.notesView};
        int i3 = 0;
        while (true) {
            if (i3 >= 4) {
                break;
            }
            View view = viewArr[i3];
            if (view != null) {
                view.setVisibility(i3 == i ? 0 : 8);
            }
            i3++;
        }
        TextView textView = this.updatePill;
        if (textView != null) {
            if (i == 0 && this.pendingUpdate != null) {
                i2 = 0;
            }
            textView.setVisibility(i2);
        }
        View view2 = viewArr[i];
        if (view2 != null && z) {
            view2.setAlpha(0.0f);
            view2.setTranslationY(Ui.dp(this, 12.0f));
            view2.animate().alpha(1.0f).translationY(0.0f).setDuration(260L).setInterpolator(new DecelerateInterpolator()).start();
        }
        int i4 = 0;
        while (true) {
            IconView[] iconViewArr = this.navIcons;
            if (i4 >= iconViewArr.length) {
                break;
            }
            IconView iconView = iconViewArr[i4];
            if (iconView != null) {
                boolean z2 = i4 == i;
                int i5 = Ui.ACCENT;
                iconView.setColor(z2 ? -11541567 : -10786695);
                TextView textView2 = this.navLabels[i4];
                if (!z2) {
                    i5 = -10786695;
                }
                textView2.setTextColor(i5);
                this.navItems[i4].animate().scaleX(z2 ? 1.05f : 1.0f).scaleY(z2 ? 1.05f : 1.0f).setDuration(180L).start();
            }
            i4++;
        }
        if (i == 1 && (briefScreen = this.briefScreen) != null) {
            briefScreen.refresh();
        }
        if (i != 3 || (notesScreen = this.notesScreen) == null) {
            return;
        }
        notesScreen.refresh();
    }

    private String[] permissionsFor(DeviceActions.Command command) {
        if (command == null) {
            return null;
        }
        if (command.type == 4) {
            return new String[]{"android.permission.READ_CONTACTS", "android.permission.CALL_PHONE"};
        }
        if (command.type != 1) {
            return null;
        }
        return new String[]{"android.permission.CAMERA"};
    }

    private boolean hasAll(String[] strArr) {
        for (String str : strArr) {
            if (checkSelfPermission(str) != 0) {
                return false;
            }
        }
        return true;
    }

    public void ensureNotificationPermission() {
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 43);
        }
    }

    private void runDeviceCommand(String str, DeviceActions.Command command) {
        if (command != null && command.type == 4) {
            confirmCall(str, command);
            return;
        }
        if (str == null || str.trim().isEmpty()) {
            str = command.spoken;
        }
        String str2 = str;
        JSONObject current = this.store.current();
        this.store.addMessage(current, "u", str2, "device");
        addBubble("u", str2, System.currentTimeMillis(), true, false);
        String execute = DeviceActions.execute(this, command);
        if (execute == null || execute.trim().isEmpty()) {
            execute = "That command did not run.";
        }
        this.store.addMessage(current, "a", execute, "device");
        addBubble("a", execute, System.currentTimeMillis(), true, false);
        if (this.store.voiceOn()) {
            this.speech.speak(execute, "auto".equals(this.store.replyLang()) ? null : this.store.replyLang());
        }
    }

    private boolean isWeatherAsk(String str) {
        if (str == null) {
            return false;
        }
        String lowerCase = str.toLowerCase(Locale.ROOT);
        if (lowerCase.contains("weather") || lowerCase.contains("forecast") || lowerCase.contains("temperature") || lowerCase.contains("how hot") || lowerCase.contains("how cold") || lowerCase.contains("will it rain") || lowerCase.contains("rain today") || lowerCase.contains("raining")) {
            return true;
        }
        return str.contains("കാലാവസ്ഥ") || str.contains("താപനില") || str.contains("മഴയുണ്ടോ") || str.contains("മഴ ഉണ്ടോ") || str.contains("മഴ വരുമോ") || str.contains("ചൂട്");
    }

    private void handleWeather(String str) {
        final JSONObject current = this.store.current();
        this.store.addMessage(current, "u", str, "weather");
        addBubble("u", str, System.currentTimeMillis(), true, false);
        View typingIndicator = typingIndicator();
        this.typingRow = typingIndicator;
        this.messageList.addView(typingIndicator);
        scrollToBottom();
        Weather.fetch(Weather.placeFrom(str), new Weather.Cb() { // from class: com.ajmal.ajuone.MainActivity.3
            @Override // com.ajmal.ajuone.Weather.Cb
            public void onText(String str2) {
                MainActivity.this.removeTyping();
                MainActivity.this.store.addMessage(current, "a", str2, "weather");
                MainActivity.this.addBubble("a", str2, System.currentTimeMillis(), true, false);
                if (MainActivity.this.store.voiceOn()) {
                    MainActivity.this.speech.speak(str2, "ml");
                }
            }

            @Override // com.ajmal.ajuone.Weather.Cb
            public void onError(String str2) {
                MainActivity.this.removeTyping();
                MainActivity.this.store.addMessage(current, "a", str2, "weather");
                MainActivity.this.addBubble("a", str2, System.currentTimeMillis(), true, true);
            }
        });
    }

    static boolean looksLikeRefusal(String str) {
        if (str == null) {
            return false;
        }
        String lowerCase = str.toLowerCase(Locale.ROOT);
        String[] strArr = {"not capable", "cannot provide", "can't provide", "cannot access", "can't access", "don't have access", "do not have access", "i cannot", "i can't", "i'm unable", "i am unable", "unable to help", "cannot assist", "can't assist"};
        for (int i = 0; i < 14; i++) {
            if (lowerCase.contains(strArr[i])) {
                return true;
            }
        }
        String[] strArr2 = {"എനിക്ക് കഴിയില്ല", "എനിക്ക് സാധ്യമല്ല", "നൽകാൻ കഴിയില്ല", "ചെയ്യാൻ കഴിയില്ല", "സാധ്യമല്ല"};
        for (int i2 = 0; i2 < 5; i2++) {
            if (str.contains(strArr2[i2])) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String refusalLine() {
        return "ഇത് എന്റെ API-യുടെ പരിധിയിൽ ഇല്ല. നേരിട്ട് ചെയ്യാൻ കഴിയുന്നത്: കാലാവസ്ഥ, കേരള വാർത്ത, തർജ്ജമ, വെബ് തിരയൽ, അലാറം, ടൈമർ, ടോർച്ച്, കോൺടാക്ടിനെ വിളിക്കൽ, ആപ്പ് തുറക്കൽ, കുറിപ്പുകൾ, സ്ക്രിപ്റ്റ് എഴുത്ത്.";
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.ajmal.ajuone.MainActivity$4, reason: invalid class name */
    /* loaded from: classes.dex */
    public class AnonymousClass4 implements ApiClient.ChatListener {
        AnonymousClass4() {
        }

        @Override // com.ajmal.ajuone.ApiClient.ChatListener
        public void onDelta(final String str) {
            MainActivity.this.runOnUiThread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$4$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.AnonymousClass4.this.m71lambda$onDelta$0$comajmalajuoneMainActivity$4(str);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$onDelta$0$com-ajmal-ajuone-MainActivity$4, reason: not valid java name */
        public /* synthetic */ void m71lambda$onDelta$0$comajmalajuoneMainActivity$4(String str) {
            if (MainActivity.this.streamingView == null || MainActivity.this.cancelled) {
                return;
            }
            MainActivity.this.streamingBuf.append(str);
            MainActivity.this.streamingView.setText(MainActivity.this.streamingBuf.toString());
            MainActivity.this.scrollToBottom();
        }

        @Override // com.ajmal.ajuone.ApiClient.ChatListener
        public void onDone(final String str, final JSONArray jSONArray) {
            MainActivity.this.runOnUiThread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$4$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.AnonymousClass4.this.m72lambda$onDone$1$comajmalajuoneMainActivity$4(str, jSONArray);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$onDone$1$com-ajmal-ajuone-MainActivity$4, reason: not valid java name */
        public /* synthetic */ void m72lambda$onDone$1$comajmalajuoneMainActivity$4(String str, JSONArray jSONArray) {
            if (str != null && !str.trim().isEmpty() && !MainActivity.looksLikeRefusal(str)) {
                MainActivity.this.finishReply(str, jSONArray, "lookup", null);
            } else {
                MainActivity mainActivity = MainActivity.this;
                mainActivity.finishReply(mainActivity.refusalLine(), jSONArray, "lookup", null);
            }
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$onError$2$com-ajmal-ajuone-MainActivity$4, reason: not valid java name */
        public /* synthetic */ void m73lambda$onError$2$comajmalajuoneMainActivity$4() {
            MainActivity mainActivity = MainActivity.this;
            mainActivity.finishReply(mainActivity.refusalLine(), null, "lookup", null);
        }

        @Override // com.ajmal.ajuone.ApiClient.ChatListener
        public void onError(String str, String str2) {
            MainActivity.this.runOnUiThread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$4$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.AnonymousClass4.this.m73lambda$onError$2$comajmalajuoneMainActivity$4();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void retryWithLookup(final List<JSONObject> list) {
        final AnonymousClass4 anonymousClass4 = new AnonymousClass4();
        new Thread(new Runnable() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m58lambda$retryWithLookup$44$comajmalajuoneMainActivity(list, anonymousClass4);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$retryWithLookup$44$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m58lambda$retryWithLookup$44$comajmalajuoneMainActivity(List list, ApiClient.ChatListener chatListener) {
        this.api.agent(list, chatListener);
    }

    private void confirmCall(String str, DeviceActions.Command command) {
        String str2;
        final JSONObject current = this.store.current();
        if (str == null || str.trim().isEmpty()) {
            str2 = "call " + command.target;
        } else {
            str2 = str;
        }
        this.store.addMessage(current, "u", str2, "device");
        addBubble("u", str2, System.currentTimeMillis(), true, false);
        String[] findContact = DeviceActions.findContact(this, command.target);
        if (findContact == null) {
            String str3 = "\"" + command.target + "\" എന്ന പേരിൽ കോൺടാക്ട് കിട്ടിയില്ല. പേര് കുറച്ചുകൂടി വ്യക്തമാക്കാമോ?";
            this.store.addMessage(current, "a", str3, "device");
            addBubble("a", str3, System.currentTimeMillis(), true, true);
            if (this.store.voiceOn()) {
                this.speech.speak(str3, "ml");
                return;
            }
            return;
        }
        final String str4 = findContact[0];
        final String str5 = findContact[1];
        String str6 = str4 + " എന്ന കോൺടാക്ടിനെ വിളിക്കട്ടെ? (" + str5 + ")";
        TextView textView = (TextView) addBubble("a", str6, System.currentTimeMillis(), true, false);
        if (this.store.voiceOn()) {
            this.speech.speak(str6, "ml");
        }
        View view = (View) textView.getParent();
        if (view instanceof LinearLayout) {
            final LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(0);
            linearLayout.setPadding(0, Ui.dp(this, 8.0f), 0, 0);
            TextView actionChip = actionChip("വിളിക്കൂ", true);
            TextView actionChip2 = actionChip("വേണ്ട", false);
            linearLayout.addView(actionChip);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(WRAP, WRAP);
            layoutParams.leftMargin = Ui.dp(this, 8.0f);
            linearLayout.addView(actionChip2, layoutParams);
            ((LinearLayout) view).addView(linearLayout);
            actionChip.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    MainActivity.this.m51lambda$confirmCall$45$comajmalajuoneMainActivity(linearLayout, str4, str5, current, view2);
                }
            });
            actionChip2.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.MainActivity$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    MainActivity.this.m52lambda$confirmCall$46$comajmalajuoneMainActivity(linearLayout, current, view2);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$confirmCall$45$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m51lambda$confirmCall$45$comajmalajuoneMainActivity(LinearLayout linearLayout, String str, String str2, JSONObject jSONObject, View view) {
        linearLayout.setVisibility(8);
        String placeCall = DeviceActions.placeCall(this, str, str2);
        this.store.addMessage(jSONObject, "a", placeCall, "device");
        addBubble("a", placeCall, System.currentTimeMillis(), true, false);
        if (this.store.voiceOn()) {
            this.speech.speak(placeCall, "ml");
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$confirmCall$46$com-ajmal-ajuone-MainActivity, reason: not valid java name */
    public /* synthetic */ void m52lambda$confirmCall$46$comajmalajuoneMainActivity(LinearLayout linearLayout, JSONObject jSONObject, View view) {
        linearLayout.setVisibility(8);
        this.store.addMessage(jSONObject, "a", "ശരി, വിളിക്കുന്നില്ല.", "device");
        addBubble("a", "ശരി, വിളിക്കുന്നില്ല.", System.currentTimeMillis(), true, false);
    }

    private TextView actionChip(String str, boolean z) {
        TextView label = Ui.label(this, str, 13.0f, z ? -16379110 : Ui.TEXT, Ui.bodySemi(this));
        label.setGravity(17);
        label.setPadding(Ui.dp(this, 18.0f), Ui.dp(this, 9.0f), Ui.dp(this, 18.0f), Ui.dp(this, 9.0f));
        label.setBackground(z ? Ui.ripple(Ui.gradient(Ui.ACCENT, Ui.CYAN, 16.0f, this), Ui.alpha(MATCH, 0.3f)) : Ui.ripple(Ui.roundStroke(Ui.CARD_HI, Ui.STROKE, 16.0f, 1, this), Ui.alpha(Ui.ACCENT, 0.12f)));
        return label;
    }
}
