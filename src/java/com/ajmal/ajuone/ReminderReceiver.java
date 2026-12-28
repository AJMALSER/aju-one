package com.ajmal.ajuone;

import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Build;

/* loaded from: classes.dex */
public class ReminderReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        Notification.Builder builder;
        int abs;
        if (intent == null) {
            return;
        }
        if ("android.intent.action.BOOT_COMPLETED".equals(intent.getAction())) {
            try {
                NotesStore notesStore = new NotesStore(context);
                ReminderScheduler.ensureChannel(context);
                ReminderScheduler.rescheduleAll(context, notesStore);
                return;
            } catch (Exception e) {
                return;
            }
        }
        String stringExtra = intent.getStringExtra(ReminderScheduler.EXTRA_TEXT);
        String stringExtra2 = intent.getStringExtra(ReminderScheduler.EXTRA_ID);
        if (stringExtra == null || stringExtra.trim().isEmpty()) {
            return;
        }
        ReminderScheduler.ensureChannel(context);
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager == null) {
            return;
        }
        Intent intent2 = new Intent(context, (Class<?>) MainActivity.class);
        intent2.setFlags(335544320);
        PendingIntent activity = PendingIntent.getActivity(context, 11, intent2, 201326592);
        if (Build.VERSION.SDK_INT >= 26) {
            builder = new Notification.Builder(context, ReminderScheduler.CHANNEL);
        } else {
            builder = new Notification.Builder(context);
        }
        builder.setSmallIcon(R.drawable.ic_notification).setContentTitle("Reminder").setContentText(stringExtra).setStyle(new Notification.BigTextStyle().bigText(stringExtra)).setAutoCancel(true).setContentIntent(activity).setWhen(System.currentTimeMillis());
        if (stringExtra2 == null) {
            abs = 1001;
        } else {
            try {
                abs = Math.abs(stringExtra2.hashCode() % 100000);
            } catch (Exception e2) {
                return;
            }
        }
        notificationManager.notify(abs, builder.build());
    }
}
