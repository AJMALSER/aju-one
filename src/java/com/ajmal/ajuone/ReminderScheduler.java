package com.ajmal.ajuone;

import android.app.AlarmManager;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class ReminderScheduler {
    public static final String CHANNEL = "ajuone_reminders";
    public static final String EXTRA_ID = "id";
    public static final String EXTRA_TEXT = "text";

    private ReminderScheduler() {
    }

    public static void ensureChannel(Context context) {
        NotificationManager notificationManager;
        if (Build.VERSION.SDK_INT >= 26 && (notificationManager = (NotificationManager) context.getSystemService("notification")) != null && notificationManager.getNotificationChannel(CHANNEL) == null) {
            NotificationChannel notificationChannel = new NotificationChannel(CHANNEL, "Reminders", 4);
            notificationChannel.setDescription("Reminders you set inside Aju One");
            notificationManager.createNotificationChannel(notificationChannel);
        }
    }

    public static void schedule(Context context, String str, String str2, long j) {
        AlarmManager alarmManager = (AlarmManager) context.getSystemService("alarm");
        if (alarmManager == null) {
            return;
        }
        PendingIntent pending = pending(context, str, str2);
        try {
            if (Build.VERSION.SDK_INT >= 31 && !alarmManager.canScheduleExactAlarms()) {
                alarmManager.setAndAllowWhileIdle(0, j, pending);
            } else {
                alarmManager.setExactAndAllowWhileIdle(0, j, pending);
            }
        } catch (SecurityException e) {
            alarmManager.set(0, j, pending);
        }
    }

    public static void cancel(Context context, String str) {
        AlarmManager alarmManager = (AlarmManager) context.getSystemService("alarm");
        if (alarmManager == null) {
            return;
        }
        alarmManager.cancel(pending(context, str, ""));
    }

    private static PendingIntent pending(Context context, String str, String str2) {
        Intent intent = new Intent(context, (Class<?>) ReminderReceiver.class);
        intent.putExtra(EXTRA_ID, str);
        intent.putExtra(EXTRA_TEXT, str2);
        return PendingIntent.getBroadcast(context, str == null ? 0 : str.hashCode(), intent, 201326592);
    }

    public static void rescheduleAll(Context context, NotesStore notesStore) {
        JSONArray reminders = notesStore.reminders();
        long currentTimeMillis = System.currentTimeMillis();
        for (int i = 0; i < reminders.length(); i++) {
            JSONObject optJSONObject = reminders.optJSONObject(i);
            if (optJSONObject != null) {
                long optLong = optJSONObject.optLong("at");
                if (optLong > currentTimeMillis) {
                    schedule(context, optJSONObject.optString(EXTRA_ID), optJSONObject.optString(EXTRA_TEXT), optLong);
                }
            }
        }
    }
}
