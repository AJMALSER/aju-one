package com.ajmal.ajuone;

import android.app.Dialog;
import android.app.TimePickerDialog;
import android.graphics.drawable.ColorDrawable;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.TimePicker;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class NotesScreen {
    private final MainActivity act;
    private LinearLayout list;
    private final NotesStore notes;
    private View root;
    private boolean showingReminders;
    private TextView tabNotes;
    private TextView tabReminders;

    public NotesScreen(MainActivity mainActivity, NotesStore notesStore) {
        this.act = mainActivity;
        this.notes = notesStore;
    }

    public View build() {
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(Ui.dp(this.act, 18.0f), Ui.dp(this.act, 14.0f), Ui.dp(this.act, 18.0f), 0);
        LinearLayout linearLayout2 = new LinearLayout(this.act);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        MainActivity mainActivity = this.act;
        linearLayout2.addView(Ui.label(mainActivity, "Notes", 22.0f, Ui.TEXT, Ui.displayBold(mainActivity)), new LinearLayout.LayoutParams(0, -2, 1.0f));
        MainActivity mainActivity2 = this.act;
        TextView label = Ui.label(mainActivity2, "+", 22.0f, -16379110, Ui.displayBold(mainActivity2));
        label.setGravity(17);
        label.setBackground(Ui.ripple(Ui.gradient(Ui.ACCENT, Ui.CYAN, 20.0f, this.act), Ui.alpha(-1, 0.3f)));
        label.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.NotesScreen$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                NotesScreen.this.m78lambda$build$0$comajmalajuoneNotesScreen(view);
            }
        });
        linearLayout2.addView(label, new LinearLayout.LayoutParams(Ui.dp(this.act, 40.0f), Ui.dp(this.act, 40.0f)));
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout3 = new LinearLayout(this.act);
        linearLayout3.setOrientation(0);
        linearLayout3.setPadding(0, Ui.dp(this.act, 14.0f), 0, Ui.dp(this.act, 10.0f));
        this.tabNotes = tab("Notes");
        this.tabReminders = tab("Reminders");
        this.tabNotes.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.NotesScreen$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                NotesScreen.this.m79lambda$build$1$comajmalajuoneNotesScreen(view);
            }
        });
        this.tabReminders.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.NotesScreen$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                NotesScreen.this.m80lambda$build$2$comajmalajuoneNotesScreen(view);
            }
        });
        linearLayout3.addView(this.tabNotes);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = Ui.dp(this.act, 8.0f);
        linearLayout3.addView(this.tabReminders, layoutParams);
        linearLayout.addView(linearLayout3);
        ScrollView scrollView = new ScrollView(this.act);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout4 = new LinearLayout(this.act);
        this.list = linearLayout4;
        linearLayout4.setOrientation(1);
        this.list.setPadding(0, 0, 0, Ui.dp(this.act, 24.0f));
        scrollView.addView(this.list, new LinearLayout.LayoutParams(-1, -2));
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.root = linearLayout;
        switchTo(false);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$0$com-ajmal-ajuone-NotesScreen, reason: not valid java name */
    public /* synthetic */ void m78lambda$build$0$comajmalajuoneNotesScreen(View view) {
        addDialog();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$1$com-ajmal-ajuone-NotesScreen, reason: not valid java name */
    public /* synthetic */ void m79lambda$build$1$comajmalajuoneNotesScreen(View view) {
        switchTo(false);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$2$com-ajmal-ajuone-NotesScreen, reason: not valid java name */
    public /* synthetic */ void m80lambda$build$2$comajmalajuoneNotesScreen(View view) {
        switchTo(true);
    }

    private TextView tab(String str) {
        MainActivity mainActivity = this.act;
        TextView label = Ui.label(mainActivity, str, 13.0f, Ui.TEXT_DIM, Ui.bodySemi(mainActivity));
        label.setGravity(17);
        label.setPadding(Ui.dp(this.act, 16.0f), Ui.dp(this.act, 8.0f), Ui.dp(this.act, 16.0f), Ui.dp(this.act, 8.0f));
        return label;
    }

    private void switchTo(boolean z) {
        this.showingReminders = z;
        styleTab(this.tabNotes, !z);
        styleTab(this.tabReminders, z);
        refresh();
    }

    private void styleTab(TextView textView, boolean z) {
        textView.setTextColor(z ? -16379110 : Ui.TEXT_DIM);
        textView.setBackground(z ? Ui.ripple(Ui.gradient(Ui.ACCENT, Ui.CYAN, 18.0f, this.act), Ui.alpha(-1, 0.3f)) : Ui.ripple(Ui.roundStroke(Ui.CARD, Ui.STROKE, 18.0f, 1, this.act), Ui.alpha(Ui.ACCENT, 0.12f)));
    }

    public void refresh() {
        LinearLayout linearLayout = this.list;
        if (linearLayout == null) {
            return;
        }
        linearLayout.removeAllViews();
        if (this.showingReminders) {
            JSONArray reminders = this.notes.reminders();
            if (reminders.length() == 0) {
                this.list.addView(empty("No reminders yet. Tap + to add one."));
                return;
            }
            for (int length = reminders.length() - 1; length >= 0; length--) {
                final JSONObject optJSONObject = reminders.optJSONObject(length);
                if (optJSONObject != null) {
                    long optLong = optJSONObject.optLong("at");
                    boolean z = optLong < System.currentTimeMillis();
                    LinearLayout card = card(optJSONObject.optString(ReminderScheduler.EXTRA_TEXT), (z ? "was due " : "at ") + when(optLong), z);
                    TextView trash = trash();
                    trash.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.NotesScreen$$ExternalSyntheticLambda7
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            NotesScreen.this.m81lambda$refresh$3$comajmalajuoneNotesScreen(optJSONObject, view);
                        }
                    });
                    card.addView(trash, new LinearLayout.LayoutParams(Ui.dp(this.act, 34.0f), Ui.dp(this.act, 34.0f)));
                    this.list.addView(card);
                }
            }
            return;
        }
        JSONArray notes = this.notes.notes();
        if (notes.length() == 0) {
            this.list.addView(empty("No notes yet. Tap + to write one."));
            return;
        }
        for (int length2 = notes.length() - 1; length2 >= 0; length2--) {
            final JSONObject optJSONObject2 = notes.optJSONObject(length2);
            if (optJSONObject2 != null) {
                LinearLayout card2 = card(optJSONObject2.optString(ReminderScheduler.EXTRA_TEXT), when(optJSONObject2.optLong("ts")), false);
                TextView trash2 = trash();
                trash2.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.NotesScreen$$ExternalSyntheticLambda8
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        NotesScreen.this.m82lambda$refresh$4$comajmalajuoneNotesScreen(optJSONObject2, view);
                    }
                });
                card2.addView(trash2, new LinearLayout.LayoutParams(Ui.dp(this.act, 34.0f), Ui.dp(this.act, 34.0f)));
                this.list.addView(card2);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$refresh$3$com-ajmal-ajuone-NotesScreen, reason: not valid java name */
    public /* synthetic */ void m81lambda$refresh$3$comajmalajuoneNotesScreen(JSONObject jSONObject, View view) {
        ReminderScheduler.cancel(this.act, jSONObject.optString(ReminderScheduler.EXTRA_ID));
        this.notes.deleteReminder(jSONObject.optString(ReminderScheduler.EXTRA_ID));
        refresh();
        this.act.toast("Reminder removed");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$refresh$4$com-ajmal-ajuone-NotesScreen, reason: not valid java name */
    public /* synthetic */ void m82lambda$refresh$4$comajmalajuoneNotesScreen(JSONObject jSONObject, View view) {
        this.notes.deleteNote(jSONObject.optString(ReminderScheduler.EXTRA_ID));
        refresh();
        this.act.toast("Note deleted");
    }

    private TextView empty(String str) {
        MainActivity mainActivity = this.act;
        TextView label = Ui.label(mainActivity, str, 13.0f, Ui.TEXT_FAINT, Ui.body(mainActivity));
        label.setGravity(17);
        label.setPadding(0, Ui.dp(this.act, 40.0f), 0, 0);
        return label;
    }

    private LinearLayout card(String str, String str2, boolean z) {
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(Ui.dp(this.act, 14.0f), Ui.dp(this.act, 13.0f), Ui.dp(this.act, 8.0f), Ui.dp(this.act, 13.0f));
        linearLayout.setBackground(Ui.roundStroke(Ui.CARD, Ui.STROKE, 16.0f, 1, this.act));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = Ui.dp(this.act, 8.0f);
        linearLayout.setLayoutParams(layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(this.act);
        linearLayout2.setOrientation(1);
        MainActivity mainActivity = this.act;
        TextView label = Ui.label(mainActivity, str, 14.0f, z ? -10786695 : Ui.TEXT, Ui.body(mainActivity));
        label.setLineSpacing(Ui.dp(this.act, 3.0f), 1.0f);
        linearLayout2.addView(label);
        MainActivity mainActivity2 = this.act;
        TextView label2 = Ui.label(mainActivity2, str2, 11.0f, Ui.TEXT_FAINT, Ui.body(mainActivity2));
        label2.setPadding(0, Ui.dp(this.act, 5.0f), 0, 0);
        linearLayout2.addView(label2);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        return linearLayout;
    }

    private TextView trash() {
        MainActivity mainActivity = this.act;
        TextView label = Ui.label(mainActivity, "✕", 15.0f, Ui.TEXT_FAINT, Ui.body(mainActivity));
        label.setGravity(17);
        label.setBackground(Ui.ripple(Ui.round(0, 17.0f, this.act), Ui.alpha(Ui.DANGER, 0.2f)));
        return label;
    }

    private String when(long j) {
        String str;
        StringBuilder append;
        String str2;
        if (j <= 0) {
            return "";
        }
        long currentTimeMillis = j - System.currentTimeMillis();
        boolean z = currentTimeMillis > 0;
        long abs = Math.abs(currentTimeMillis);
        if (abs < 60000) {
            str = "now";
        } else if (abs < 3600000) {
            str = (abs / 60000) + " min";
        } else if (abs < 86400000) {
            str = (abs / 3600000) + " h";
        } else {
            str = (abs / 86400000) + " d";
        }
        String format = new SimpleDateFormat("d MMM, h:mm a", Locale.getDefault()).format(new Date(j));
        if (z) {
            append = new StringBuilder().append("in ").append(str);
            str2 = " · ";
        } else {
            append = new StringBuilder().append(str);
            str2 = " ago · ";
        }
        return append.append(str2).toString() + format;
    }

    private void addDialog() {
        final Dialog dialog = new Dialog(this.act);
        dialog.requestWindowFeature(1);
        LinearLayout linearLayout = new LinearLayout(this.act);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(Ui.dp(this.act, 20.0f), Ui.dp(this.act, 20.0f), Ui.dp(this.act, 20.0f), Ui.dp(this.act, 16.0f));
        linearLayout.setBackground(Ui.roundStroke(Ui.CARD_HI, Ui.STROKE, 22.0f, 1, this.act));
        MainActivity mainActivity = this.act;
        linearLayout.addView(Ui.label(mainActivity, this.showingReminders ? "New reminder" : "New note", 18.0f, Ui.TEXT, Ui.displayBold(mainActivity)));
        final EditText editText = new EditText(this.act);
        editText.setHint(this.showingReminders ? "What should I remind you about?" : "Write a note");
        editText.setHintTextColor(Ui.TEXT_FAINT);
        editText.setTextColor(Ui.TEXT);
        editText.setTextSize(14.5f);
        editText.setTypeface(Ui.body(this.act));
        editText.setBackground(Ui.roundStroke(Ui.CARD, Ui.STROKE, 14.0f, 1, this.act));
        editText.setPadding(Ui.dp(this.act, 12.0f), Ui.dp(this.act, 10.0f), Ui.dp(this.act, 12.0f), Ui.dp(this.act, 10.0f));
        editText.setInputType(147457);
        editText.setMinLines(2);
        editText.setMaxLines(5);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = Ui.dp(this.act, 12.0f);
        linearLayout.addView(editText, layoutParams);
        final long[] jArr = {0};
        if (this.showingReminders) {
            Calendar calendar = Calendar.getInstance();
            calendar.add(12, 30);
            jArr[0] = calendar.getTimeInMillis();
            final TextView label = Ui.label(this.act, "Remind me at " + new SimpleDateFormat("h:mm a", Locale.getDefault()).format(calendar.getTime()), 13.0f, Ui.ACCENT, Ui.bodyMedium(this.act));
            label.setPadding(Ui.dp(this.act, 2.0f), Ui.dp(this.act, 12.0f), 0, Ui.dp(this.act, 4.0f));
            label.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.NotesScreen$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    NotesScreen.this.m75lambda$addDialog$6$comajmalajuoneNotesScreen(jArr, label, view);
                }
            });
            linearLayout.addView(label);
        }
        LinearLayout linearLayout2 = new LinearLayout(this.act);
        linearLayout2.setOrientation(0);
        linearLayout2.setPadding(0, Ui.dp(this.act, 16.0f), 0, 0);
        MainActivity mainActivity2 = this.act;
        TextView label2 = Ui.label(mainActivity2, "Cancel", 13.5f, Ui.TEXT, Ui.bodyMedium(mainActivity2));
        label2.setGravity(17);
        label2.setPadding(Ui.dp(this.act, 16.0f), Ui.dp(this.act, 11.0f), Ui.dp(this.act, 16.0f), Ui.dp(this.act, 11.0f));
        label2.setBackground(Ui.ripple(Ui.roundStroke(Ui.CARD, Ui.STROKE, 16.0f, 1, this.act), Ui.alpha(Ui.ACCENT, 0.12f)));
        label2.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.NotesScreen$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                dialog.dismiss();
            }
        });
        linearLayout2.addView(label2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        MainActivity mainActivity3 = this.act;
        TextView label3 = Ui.label(mainActivity3, "Save", 13.5f, -16379110, Ui.bodySemi(mainActivity3));
        label3.setGravity(17);
        label3.setPadding(Ui.dp(this.act, 16.0f), Ui.dp(this.act, 11.0f), Ui.dp(this.act, 16.0f), Ui.dp(this.act, 11.0f));
        label3.setBackground(Ui.ripple(Ui.gradient(Ui.ACCENT, Ui.CYAN, 16.0f, this.act), Ui.alpha(-1, 0.3f)));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.leftMargin = Ui.dp(this.act, 10.0f);
        label3.setOnClickListener(new View.OnClickListener() { // from class: com.ajmal.ajuone.NotesScreen$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                NotesScreen.this.m76lambda$addDialog$8$comajmalajuoneNotesScreen(editText, jArr, dialog, view);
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
        editText.postDelayed(new Runnable() { // from class: com.ajmal.ajuone.NotesScreen$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                NotesScreen.this.m77lambda$addDialog$9$comajmalajuoneNotesScreen(editText);
            }
        }, 180L);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$addDialog$6$com-ajmal-ajuone-NotesScreen, reason: not valid java name */
    public /* synthetic */ void m75lambda$addDialog$6$comajmalajuoneNotesScreen(final long[] jArr, final TextView textView, View view) {
        Calendar.getInstance();
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(jArr[0]);
        new TimePickerDialog(this.act, new TimePickerDialog.OnTimeSetListener() { // from class: com.ajmal.ajuone.NotesScreen$$ExternalSyntheticLambda9
            @Override // android.app.TimePickerDialog.OnTimeSetListener
            public final void onTimeSet(TimePicker timePicker, int i, int i2) {
                NotesScreen.this.m74lambda$addDialog$5$comajmalajuoneNotesScreen(jArr, textView, timePicker, i, i2);
            }
        }, calendar.get(11), calendar.get(12), false).show();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$addDialog$5$com-ajmal-ajuone-NotesScreen, reason: not valid java name */
    public /* synthetic */ void m74lambda$addDialog$5$comajmalajuoneNotesScreen(long[] jArr, TextView textView, TimePicker timePicker, int i, int i2) {
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, i);
        calendar.set(12, i2);
        calendar.set(13, 0);
        if (calendar.getTimeInMillis() <= System.currentTimeMillis()) {
            calendar.add(5, 1);
        }
        jArr[0] = calendar.getTimeInMillis();
        textView.setText("Remind me at " + new SimpleDateFormat("h:mm a", Locale.getDefault()).format(calendar.getTime()) + (isTomorrow(calendar) ? " tomorrow" : ""));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$addDialog$8$com-ajmal-ajuone-NotesScreen, reason: not valid java name */
    public /* synthetic */ void m76lambda$addDialog$8$comajmalajuoneNotesScreen(EditText editText, long[] jArr, Dialog dialog, View view) {
        String trim = editText.getText().toString().trim();
        if (trim.isEmpty()) {
            this.act.toast("Write something first");
            return;
        }
        if (this.showingReminders) {
            long j = jArr[0];
            if (j <= 0) {
                j = System.currentTimeMillis() + 1800000;
            }
            JSONObject addReminder = this.notes.addReminder(trim, j);
            ReminderScheduler.ensureChannel(this.act);
            ReminderScheduler.schedule(this.act, addReminder.optString(ReminderScheduler.EXTRA_ID), trim, j);
            this.act.ensureNotificationPermission();
            this.act.toast("Reminder set for " + new SimpleDateFormat("h:mm a", Locale.getDefault()).format(new Date(j)));
        } else {
            this.notes.addNote(trim);
            this.act.toast("Note saved");
        }
        dialog.dismiss();
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$addDialog$9$com-ajmal-ajuone-NotesScreen, reason: not valid java name */
    public /* synthetic */ void m77lambda$addDialog$9$comajmalajuoneNotesScreen(EditText editText) {
        editText.requestFocus();
        InputMethodManager inputMethodManager = (InputMethodManager) this.act.getSystemService("input_method");
        if (inputMethodManager != null) {
            inputMethodManager.showSoftInput(editText, 1);
        }
    }

    private boolean isTomorrow(Calendar calendar) {
        return calendar.get(6) != Calendar.getInstance().get(6);
    }
}
