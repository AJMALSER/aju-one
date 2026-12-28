package com.ajmal.ajuone;

import android.content.Context;
import java.io.File;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class NotesStore {
    private JSONObject data = read();
    private final File file;

    public NotesStore(Context context) {
        this.file = new File(context.getFilesDir(), "notes.json");
    }

    private JSONObject read() {
        try {
            if (!this.file.exists()) {
                return empty();
            }
            RandomAccessFile randomAccessFile = new RandomAccessFile(this.file, "r");
            byte[] bArr = new byte[(int) randomAccessFile.length()];
            randomAccessFile.readFully(bArr);
            randomAccessFile.close();
            JSONObject jSONObject = new JSONObject(new String(bArr, StandardCharsets.UTF_8));
            if (jSONObject.optJSONArray("notes") == null) {
                jSONObject.put("notes", new JSONArray());
            }
            if (jSONObject.optJSONArray("reminders") == null) {
                jSONObject.put("reminders", new JSONArray());
            }
            return jSONObject;
        } catch (Exception e) {
            return empty();
        }
    }

    private JSONObject empty() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("notes", new JSONArray());
            jSONObject.put("reminders", new JSONArray());
        } catch (Exception e) {
        }
        return jSONObject;
    }

    public void save() {
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(this.file);
            fileOutputStream.write(this.data.toString().getBytes(StandardCharsets.UTF_8));
            fileOutputStream.flush();
            fileOutputStream.close();
        } catch (Exception e) {
        }
    }

    public JSONArray notes() {
        JSONArray optJSONArray = this.data.optJSONArray("notes");
        return optJSONArray == null ? new JSONArray() : optJSONArray;
    }

    public JSONArray reminders() {
        JSONArray optJSONArray = this.data.optJSONArray("reminders");
        return optJSONArray == null ? new JSONArray() : optJSONArray;
    }

    public JSONObject addNote(String str) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(ReminderScheduler.EXTRA_ID, "n" + System.currentTimeMillis());
            jSONObject.put(ReminderScheduler.EXTRA_TEXT, str);
            jSONObject.put("ts", System.currentTimeMillis());
            notes().put(jSONObject);
        } catch (Exception e) {
        }
        save();
        return jSONObject;
    }

    public void deleteNote(String str) {
        removeFrom("notes", str);
    }

    public JSONObject addReminder(String str, long j) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(ReminderScheduler.EXTRA_ID, "r" + System.currentTimeMillis());
            jSONObject.put(ReminderScheduler.EXTRA_TEXT, str);
            jSONObject.put("at", j);
            jSONObject.put("ts", System.currentTimeMillis());
            reminders().put(jSONObject);
        } catch (Exception e) {
        }
        save();
        return jSONObject;
    }

    public void deleteReminder(String str) {
        removeFrom("reminders", str);
    }

    private void removeFrom(String str, String str2) {
        JSONArray optJSONArray = this.data.optJSONArray(str);
        if (optJSONArray == null) {
            return;
        }
        JSONArray jSONArray = new JSONArray();
        for (int i = 0; i < optJSONArray.length(); i++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            if (optJSONObject != null && (str2 == null || !str2.equals(optJSONObject.optString(ReminderScheduler.EXTRA_ID)))) {
                jSONArray.put(optJSONObject);
            }
        }
        try {
            this.data.put(str, jSONArray);
        } catch (Exception e) {
        }
        save();
    }

    public int pendingReminderCount() {
        long currentTimeMillis = System.currentTimeMillis();
        JSONArray reminders = reminders();
        int i = 0;
        for (int i2 = 0; i2 < reminders.length(); i2++) {
            JSONObject optJSONObject = reminders.optJSONObject(i2);
            if (optJSONObject != null && optJSONObject.optLong("at") > currentTimeMillis) {
                i++;
            }
        }
        return i;
    }
}
