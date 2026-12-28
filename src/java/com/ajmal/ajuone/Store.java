package com.ajmal.ajuone;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class Store {
    private static final String K_BASE = "base_url";
    private static final String K_CURRENT = "current_conv";
    private static final String K_KEY = "api_key_enc";
    private static final String K_LANG = "lang";
    private static final String K_LAST_UPDATE_CHECK = "last_update_check";
    private static final String K_MODE = "mode";
    private static final String K_REPLY_LANG = "reply_lang";
    private static final String K_VOICE = "voice_on";
    private static final String PREFS = "ajuone";
    private JSONArray conversations = read();
    private final File file;
    private final SharedPreferences sp;

    public Store(Context context) {
        this.sp = context.getSharedPreferences(PREFS, 0);
        this.file = new File(context.getFilesDir(), "chats.json");
    }

    public String baseUrl() {
        String string = this.sp.getString(K_BASE, "");
        return (string == null || string.trim().isEmpty()) ? ApiClient.DEFAULT_BASE : string;
    }

    public void setBaseUrl(String str) {
        this.sp.edit().putString(K_BASE, str == null ? "" : str.trim()).apply();
    }

    public String apiKey() {
        String decrypt;
        String string = this.sp.getString(K_KEY, "");
        return (string == null || string.isEmpty() || (decrypt = Crypto.decrypt(string)) == null) ? "" : decrypt;
    }

    public boolean hasKey() {
        return !apiKey().isEmpty();
    }

    public void setApiKey(String str) {
        String trim = str == null ? "" : str.trim();
        if (trim.isEmpty()) {
            this.sp.edit().remove(K_KEY).apply();
        } else {
            this.sp.edit().putString(K_KEY, Crypto.encrypt(trim)).apply();
        }
    }

    public boolean voiceOn() {
        return this.sp.getBoolean(K_VOICE, true);
    }

    public void setVoiceOn(boolean z) {
        this.sp.edit().putBoolean(K_VOICE, z).apply();
    }

    public String mode() {
        return this.sp.getString(K_MODE, "auto");
    }

    public void setMode(String str) {
        this.sp.edit().putString(K_MODE, str).apply();
    }

    public String lang() {
        return this.sp.getString(K_LANG, "en-IN");
    }

    public void setLang(String str) {
        this.sp.edit().putString(K_LANG, str).apply();
    }

    public String replyLang() {
        return this.sp.getString(K_REPLY_LANG, "auto");
    }

    public void setReplyLang(String str) {
        this.sp.edit().putString(K_REPLY_LANG, str).apply();
    }

    public long lastUpdateCheck() {
        return this.sp.getLong(K_LAST_UPDATE_CHECK, 0L);
    }

    public void setLastUpdateCheck(long j) {
        this.sp.edit().putLong(K_LAST_UPDATE_CHECK, j).apply();
    }

    private JSONArray read() {
        if (!this.file.exists()) {
            return new JSONArray();
        }
        try {
            RandomAccessFile randomAccessFile = new RandomAccessFile(this.file, "r");
            byte[] bArr = new byte[(int) randomAccessFile.length()];
            randomAccessFile.readFully(bArr);
            randomAccessFile.close();
            return new JSONArray(new String(bArr, StandardCharsets.UTF_8));
        } catch (Exception e) {
            return new JSONArray();
        }
    }

    public void save() {
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(this.file);
            fileOutputStream.write(this.conversations.toString().getBytes(StandardCharsets.UTF_8));
            fileOutputStream.flush();
            fileOutputStream.close();
        } catch (IOException e) {
        }
    }

    public JSONArray all() {
        return this.conversations;
    }

    public JSONObject byId(String str) {
        for (int i = 0; i < this.conversations.length(); i++) {
            JSONObject optJSONObject = this.conversations.optJSONObject(i);
            if (optJSONObject != null && str != null && str.equals(optJSONObject.optString(ReminderScheduler.EXTRA_ID))) {
                return optJSONObject;
            }
        }
        return null;
    }

    public JSONObject current() {
        JSONObject byId = byId(this.sp.getString(K_CURRENT, ""));
        if (byId == null) {
            byId = newest();
            if (byId == null) {
                byId = create();
            }
            this.sp.edit().putString(K_CURRENT, byId.optString(ReminderScheduler.EXTRA_ID)).apply();
        }
        return byId;
    }

    private JSONObject newest() {
        JSONObject jSONObject = null;
        long j = -1;
        for (int i = 0; i < this.conversations.length(); i++) {
            JSONObject optJSONObject = this.conversations.optJSONObject(i);
            if (optJSONObject != null) {
                long optLong = optJSONObject.optLong("updated", 0L);
                if (optLong > j) {
                    jSONObject = optJSONObject;
                    j = optLong;
                }
            }
        }
        return jSONObject;
    }

    public void setCurrent(String str) {
        this.sp.edit().putString(K_CURRENT, str).apply();
    }

    public JSONObject create() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(ReminderScheduler.EXTRA_ID, "c" + System.currentTimeMillis() + "-" + ((int) (Math.random() * 1000.0d)));
            jSONObject.put("title", "");
            jSONObject.put("created", System.currentTimeMillis());
            jSONObject.put("updated", System.currentTimeMillis());
            jSONObject.put("messages", new JSONArray());
        } catch (JSONException e) {
        }
        this.conversations.put(jSONObject);
        this.sp.edit().putString(K_CURRENT, jSONObject.optString(ReminderScheduler.EXTRA_ID)).apply();
        save();
        return jSONObject;
    }

    public JSONArray messages(JSONObject jSONObject) {
        JSONArray optJSONArray = jSONObject.optJSONArray("messages");
        if (optJSONArray == null) {
            optJSONArray = new JSONArray();
            try {
                jSONObject.put("messages", optJSONArray);
            } catch (JSONException e) {
            }
        }
        return optJSONArray;
    }

    public void addMessage(JSONObject jSONObject, String str, String str2, String str3) {
        String str4 = "";
        JSONObject jSONObject2 = new JSONObject();
        try {
            jSONObject2.put("r", str);
            jSONObject2.put("t", str2 == null ? "" : str2);
            jSONObject2.put("ts", System.currentTimeMillis());
            if (str3 == null) {
                str3 = "chat";
            }
            jSONObject2.put("m", str3);
        } catch (JSONException e) {
        }
        messages(jSONObject).put(jSONObject2);
        try {
            jSONObject.put("updated", System.currentTimeMillis());
            if (jSONObject.optString("title").isEmpty() && "u".equals(str)) {
                if (str2 != null) {
                    str4 = str2.replace('\n', ' ').trim();
                }
                if (str4.length() > 60) {
                    str4 = str4.substring(0, 60) + "…";
                }
                jSONObject.put("title", str4);
            }
        } catch (JSONException e2) {
        }
        save();
    }

    public void delete(String str) {
        JSONArray jSONArray = new JSONArray();
        for (int i = 0; i < this.conversations.length(); i++) {
            JSONObject optJSONObject = this.conversations.optJSONObject(i);
            if (optJSONObject != null && (str == null || !str.equals(optJSONObject.optString(ReminderScheduler.EXTRA_ID)))) {
                jSONArray.put(optJSONObject);
            }
        }
        this.conversations = jSONArray;
        if (str != null && str.equals(this.sp.getString(K_CURRENT, ""))) {
            this.sp.edit().remove(K_CURRENT).apply();
        }
        save();
    }

    public void clearAll() {
        this.conversations = new JSONArray();
        this.sp.edit().remove(K_CURRENT).apply();
        save();
    }
}
