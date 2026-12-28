package com.ajmal.ajuone;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.net.Uri;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
public final class DeviceActions {
    public static final int ALARM = 2;
    public static final int CALL = 4;
    public static final int OPEN = 5;
    public static final int TIMER = 3;
    public static final int TORCH = 1;
    private static final Pattern TIME_PAT = Pattern.compile("(\\d{1,2})[:.](\\d{2})\\s*(am|pm|എഎം|പിഎം)?");
    private static final Pattern HOUR_PAT = Pattern.compile("(\\d{1,2})\\s*(am|pm|എഎം|പിഎം)");
    private static final Pattern MIN_PAT = Pattern.compile("(\\d{1,3})\\s*(min|mins|minute|minutes|മിനിറ്റ്|മിനിട്ട്)");
    private static final Pattern HOUR_DUR = Pattern.compile("(\\d{1,2})\\s*(hour|hours|മണിക്കൂർ)");
    private static final Pattern SEC_PAT = Pattern.compile("(\\d{1,4})\\s*(sec|secs|second|seconds|സെക്കൻഡ്)");

    /* loaded from: classes.dex */
    public static class Command {
        public boolean on;
        public int seconds;
        public int type;
        public int hour = -1;
        public int minute = 0;
        public String target = "";
        public String spoken = "";
    }

    private DeviceActions() {
    }

    public static Command parse(String str) {
        int i;
        int i2;
        String str2;
        if (str == null) {
            return null;
        }
        String trim = str.toLowerCase(Locale.ROOT).trim();
        if (trim.isEmpty()) {
            return null;
        }
        boolean z = false;
        z = false;
        z = false;
        z = false;
        z = false;
        z = false;
        boolean z2 = true;
        if (trim.contains("torch") || trim.contains("flashlight") || trim.contains("ടോർച്ച്") || trim.contains("ടോർച്") || trim.contains("torchlight")) {
            Command command = new Command();
            command.type = 1;
            if (!trim.contains("off") && !trim.contains("ഓഫ്") && !trim.contains("nirth") && !trim.contains("നിർത്ത") && !trim.contains("ഓഫാക്ക") && !trim.contains("off ak")) {
                z = true;
            }
            command.on = z;
            command.spoken = command.on ? "ടോർച്ച് ഓൺ ആക്കി." : "ടോർച്ച് ഓഫ് ആക്കി.";
            return command;
        }
        if (trim.contains("timer") || trim.contains("ടൈമർ")) {
            Command command2 = new Command();
            command2.type = 3;
            Matcher matcher = MIN_PAT.matcher(trim);
            int parseInt = matcher.find() ? 0 + (Integer.parseInt(matcher.group(1)) * 60) : 0;
            Matcher matcher2 = HOUR_DUR.matcher(trim);
            if (matcher2.find()) {
                parseInt += Integer.parseInt(matcher2.group(1)) * 3600;
            }
            Matcher matcher3 = SEC_PAT.matcher(trim);
            if (matcher3.find()) {
                parseInt += Integer.parseInt(matcher3.group(1));
            }
            if (parseInt <= 0) {
                Matcher matcher4 = Pattern.compile("(\\d{1,3})").matcher(trim);
                if (matcher4.find()) {
                    parseInt = Integer.parseInt(matcher4.group(1)) * 60;
                }
            }
            if (parseInt <= 0) {
                return null;
            }
            command2.seconds = parseInt;
            command2.spoken = describeDurationMl(parseInt) + " ടൈമർ സെറ്റ് ചെയ്തു.";
            return command2;
        }
        if (trim.contains("alarm") || trim.contains("അലാറം") || trim.contains("അലാരം")) {
            Command command3 = new Command();
            command3.type = 2;
            Matcher matcher5 = TIME_PAT.matcher(trim);
            if (matcher5.find()) {
                i = Integer.parseInt(matcher5.group(1));
                i2 = Integer.parseInt(matcher5.group(2));
                String group = matcher5.group(3);
                if (group != null) {
                    if (!group.startsWith("p") && !group.startsWith("പി")) {
                        z2 = false;
                    }
                    if (z2 && i < 12) {
                        i += 12;
                    }
                    if (!z2 && i == 12) {
                        i = 0;
                    }
                }
            } else {
                Matcher matcher6 = HOUR_PAT.matcher(trim);
                if (!matcher6.find()) {
                    i = -1;
                    i2 = 0;
                } else {
                    int parseInt2 = Integer.parseInt(matcher6.group(1));
                    String group2 = matcher6.group(2);
                    if (!group2.startsWith("p") && !group2.startsWith("പി")) {
                        z2 = false;
                    }
                    i = (!z2 || parseInt2 >= 12) ? parseInt2 : parseInt2 + 12;
                    if (z2 || i != 12) {
                        i2 = 0;
                    } else {
                        i = 0;
                        i2 = 0;
                    }
                }
            }
            if (i < 0 || i > 23) {
                return null;
            }
            command3.hour = i;
            command3.minute = Math.max(0, Math.min(59, i2));
            command3.spoken = formatTimeMl(command3.hour, command3.minute) + " അലാറം സെറ്റ് ചെയ്തു.";
            return command3;
        }
        String[] strArr = {"call ", "phone ", "dial ", "വിളിക്ക് ", "വിളിക്ക ", "vilikku ", "vilikk "};
        int i3 = 0;
        while (true) {
            if (i3 >= 7) {
                str2 = null;
                break;
            }
            str2 = strArr[i3];
            if (trim.startsWith(str2)) {
                break;
            }
            i3++;
        }
        if (str2 != null) {
            String trim2 = str.trim().substring(str2.length()).trim().replaceAll("(?i)\\s+(cheyy|chey|aku|akk|ചെയ്യ്|ചെയ്യ)$", "").trim();
            if (trim2.isEmpty()) {
                return null;
            }
            Command command4 = new Command();
            command4.type = 4;
            command4.target = trim2;
            command4.spoken = trim2 + "-നെ വിളിക്കുന്നു.";
            return command4;
        }
        String[] strArr2 = {"open ", "launch ", "തുറക്ക് ", "തുറക്ക ", "open cheyy ", "open chey "};
        for (int i4 = 0; i4 < 6; i4++) {
            String str3 = strArr2[i4];
            if (trim.startsWith(str3)) {
                String trim3 = str.trim().substring(str3.length()).trim().replaceAll("(?i)\\s+(app|application)$", "").trim();
                if (trim3.isEmpty()) {
                    return null;
                }
                Command command5 = new Command();
                command5.type = 5;
                command5.target = trim3;
                command5.spoken = trim3 + " തുറക്കുന്നു.";
                return command5;
            }
        }
        return null;
    }

    public static String requiredPermission(Command command) {
        if (command == null) {
            return null;
        }
        if (command.type == 1) {
            return "android.permission.CAMERA";
        }
        if (command.type == 4) {
            return "android.permission.CALL_PHONE";
        }
        return null;
    }

    public static String execute(Activity activity, Command command) {
        if (command == null) {
            return null;
        }
        switch (command.type) {
            case 1:
                return torch(activity, command.on);
            case 2:
                return alarm(activity, command.hour, command.minute);
            case 3:
                return timer(activity, command.seconds);
            case 4:
                return "Call needs a confirmation first.";
            case 5:
                return openApp(activity, command.target);
            default:
                return null;
        }
    }

    private static String torch(Activity activity, boolean z) {
        String str;
        try {
            CameraManager cameraManager = (CameraManager) activity.getSystemService("camera");
            if (cameraManager == null) {
                return "This phone did not give access to the torch.";
            }
            String[] cameraIdList = cameraManager.getCameraIdList();
            int length = cameraIdList.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    str = null;
                    break;
                }
                str = cameraIdList[i];
                Boolean bool = (Boolean) cameraManager.getCameraCharacteristics(str).get(CameraCharacteristics.FLASH_INFO_AVAILABLE);
                Integer num = (Integer) cameraManager.getCameraCharacteristics(str).get(CameraCharacteristics.LENS_FACING);
                if (bool != null && bool.booleanValue() && num != null && num.intValue() == 1) {
                    break;
                }
                i++;
            }
            if (str == null) {
                return "No back camera with a flash was found.";
            }
            cameraManager.setTorchMode(str, z);
            return z ? "ടോർച്ച് ഓൺ ആക്കി." : "ടോർച്ച് ഓഫ് ആക്കി.";
        } catch (SecurityException e) {
            return "ടോർച്ചിന് ക്യാമറ അനുമതി വേണം. അനുവദിച്ച ശേഷം വീണ്ടും പറയാമോ?";
        } catch (Exception e2) {
            return "ടോർച്ച് ഓൺ ആക്കാൻ പറ്റിയില്ല (" + e2.getClass().getSimpleName() + ").";
        }
    }

    private static String alarm(Activity activity, int i, int i2) {
        Intent intent = new Intent("android.intent.action.SET_ALARM");
        intent.putExtra("android.intent.extra.alarm.HOUR", i);
        intent.putExtra("android.intent.extra.alarm.MINUTES", i2);
        intent.putExtra("android.intent.extra.alarm.SKIP_UI", true);
        intent.putExtra("android.intent.extra.alarm.MESSAGE", "Aju One");
        if (intent.resolveActivity(activity.getPackageManager()) == null) {
            return "ഈ ഫോണിൽ അലാറം സ്വീകരിക്കുന്ന ക്ലോക്ക് ആപ്പ് ഇല്ല.";
        }
        intent.addFlags(268435456);
        activity.startActivity(intent);
        return formatTimeMl(i, i2) + " അലാറം സെറ്റ് ചെയ്തു.";
    }

    private static String timer(Activity activity, int i) {
        Intent intent = new Intent("android.intent.action.SET_TIMER");
        intent.putExtra("android.intent.extra.alarm.LENGTH", i);
        intent.putExtra("android.intent.extra.alarm.SKIP_UI", true);
        intent.putExtra("android.intent.extra.alarm.MESSAGE", "Aju One");
        if (intent.resolveActivity(activity.getPackageManager()) == null) {
            return "ഈ ഫോണിൽ ടൈമർ സ്വീകരിക്കുന്ന ക്ലോക്ക് ആപ്പ് ഇല്ല.";
        }
        intent.addFlags(268435456);
        activity.startActivity(intent);
        return describeDurationMl(i) + " ടൈമർ സെറ്റ് ചെയ്തു.";
    }

    public static String placeCall(Activity activity, String str, String str2) {
        Intent intent;
        boolean z = activity.checkSelfPermission("android.permission.CALL_PHONE") == 0;
        if (z) {
            intent = new Intent("android.intent.action.CALL", Uri.parse("tel:" + Uri.encode(str2)));
        } else {
            intent = new Intent("android.intent.action.DIAL", Uri.parse("tel:" + Uri.encode(str2)));
        }
        intent.addFlags(268435456);
        try {
            activity.startActivity(intent);
            if (z) {
                return str + "-നെ വിളിക്കുന്നു (" + str2 + ").";
            }
            return str + "-ന്റെ നമ്പർ ഡയലറിൽ തുറന്നു (" + str2 + "). കോൾ ബട്ടൺ അമർത്തുക.";
        } catch (Exception e) {
            return str + "-നെ വിളിക്കാൻ പറ്റിയില്ല.";
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:10:0x007e, code lost:
    
        return null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:11:0x007b, code lost:
    
        r9.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0079, code lost:
    
        if (r9 == null) goto L33;
     */
    /* JADX WARN: Code restructure failed: missing block: B:9:0x006d, code lost:
    
        if (r9 != null) goto L32;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String[] findContact(android.app.Activity r9, java.lang.String r10) {
        /*
            java.lang.String r0 = "android.permission.READ_CONTACTS"
            int r0 = r9.checkSelfPermission(r0)
            r1 = 0
            if (r0 == 0) goto Lb
            return r1
        Lb:
            java.lang.String r0 = "display_name"
            java.lang.String r2 = "data1"
            java.lang.String[] r5 = new java.lang.String[]{r0, r2}
            java.lang.String r6 = "display_name LIKE ?"
            java.lang.StringBuilder r0 = new java.lang.StringBuilder
            r0.<init>()
            java.lang.String r2 = "%"
            java.lang.StringBuilder r0 = r0.append(r2)
            java.lang.StringBuilder r10 = r0.append(r10)
            java.lang.StringBuilder r10 = r10.append(r2)
            java.lang.String r10 = r10.toString()
            java.lang.String[] r7 = new java.lang.String[]{r10}
            android.content.ContentResolver r3 = r9.getContentResolver()     // Catch: java.lang.Throwable -> L70 java.lang.Exception -> L77
            android.net.Uri r4 = android.provider.ContactsContract.CommonDataKinds.Phone.CONTENT_URI     // Catch: java.lang.Throwable -> L70 java.lang.Exception -> L77
            java.lang.String r8 = "display_name ASC"
            android.database.Cursor r9 = r3.query(r4, r5, r6, r7, r8)     // Catch: java.lang.Throwable -> L70 java.lang.Exception -> L77
            if (r9 == 0) goto L6d
            boolean r10 = r9.moveToFirst()     // Catch: java.lang.Throwable -> L68 java.lang.Exception -> L6b
            if (r10 == 0) goto L6d
            r10 = 0
            java.lang.String r0 = r9.getString(r10)     // Catch: java.lang.Throwable -> L68 java.lang.Exception -> L6b
            r2 = 1
            java.lang.String r3 = r9.getString(r2)     // Catch: java.lang.Throwable -> L68 java.lang.Exception -> L6b
            r4 = 2
            java.lang.String[] r4 = new java.lang.String[r4]     // Catch: java.lang.Throwable -> L68 java.lang.Exception -> L6b
            r4[r10] = r0     // Catch: java.lang.Throwable -> L68 java.lang.Exception -> L6b
            java.lang.String r10 = ""
            if (r3 != 0) goto L59
        L58:
            goto L60
        L59:
            java.lang.String r0 = " "
            java.lang.String r10 = r3.replace(r0, r10)     // Catch: java.lang.Throwable -> L68 java.lang.Exception -> L6b
            goto L58
        L60:
            r4[r2] = r10     // Catch: java.lang.Throwable -> L68 java.lang.Exception -> L6b
            if (r9 == 0) goto L67
            r9.close()
        L67:
            return r4
        L68:
            r10 = move-exception
            r1 = r9
            goto L71
        L6b:
            r10 = move-exception
            goto L79
        L6d:
            if (r9 == 0) goto L7e
            goto L7b
        L70:
            r10 = move-exception
        L71:
            if (r1 == 0) goto L76
            r1.close()
        L76:
            throw r10
        L77:
            r9 = move-exception
            r9 = r1
        L79:
            if (r9 == 0) goto L7e
        L7b:
            r9.close()
        L7e:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ajmal.ajuone.DeviceActions.findContact(android.app.Activity, java.lang.String):java.lang.String[]");
    }

    private static String openApp(Activity activity, String str) {
        PackageManager packageManager = activity.getPackageManager();
        ResolveInfo resolveInfo = null;
        Intent intent = new Intent("android.intent.action.MAIN", (Uri) null);
        intent.addCategory("android.intent.category.LAUNCHER");
        try {
            List<ResolveInfo> queryIntentActivities = packageManager.queryIntentActivities(intent, 0);
            String replace = str.toLowerCase(Locale.ROOT).replace(" ", "");
            Iterator<ResolveInfo> it = queryIntentActivities.iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                ResolveInfo next = it.next();
                if (next.loadLabel(packageManager).toString().toLowerCase(Locale.ROOT).replace(" ", "").equals(replace)) {
                    resolveInfo = next;
                    break;
                }
            }
            if (resolveInfo == null) {
                for (ResolveInfo resolveInfo2 : queryIntentActivities) {
                    String replace2 = resolveInfo2.loadLabel(packageManager).toString().toLowerCase(Locale.ROOT).replace(" ", "");
                    if (replace2.contains(replace) || replace.contains(replace2)) {
                        resolveInfo = resolveInfo2;
                        break;
                    }
                }
            }
            if (resolveInfo == null) {
                return "\"" + str + "\" എന്ന ആപ്പ് ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല.";
            }
            Intent launchIntentForPackage = packageManager.getLaunchIntentForPackage(resolveInfo.activityInfo.packageName);
            if (launchIntentForPackage == null) {
                return String.valueOf(resolveInfo.loadLabel(packageManager)) + " തുറക്കാൻ സ്ക്രീൻ ഇല്ല.";
            }
            launchIntentForPackage.addFlags(268435456);
            try {
                activity.startActivity(launchIntentForPackage);
                return String.valueOf(resolveInfo.loadLabel(packageManager)) + " തുറന്നു.";
            } catch (Exception e) {
                return String.valueOf(resolveInfo.loadLabel(packageManager)) + " തുറക്കാൻ പറ്റിയില്ല.";
            }
        } catch (Exception e2) {
            return "ഈ ഫോണിലെ ആപ്പ് ലിസ്റ്റ് വായിക്കാൻ പറ്റിയില്ല.";
        }
    }

    public static String describeDuration(int i) {
        int i2 = i / 3600;
        int i3 = (i % 3600) / 60;
        int i4 = i % 60;
        StringBuilder sb = new StringBuilder();
        if (i2 > 0) {
            sb.append(i2).append(i2 == 1 ? " hour " : " hours ");
        }
        if (i3 > 0) {
            sb.append(i3).append(i3 == 1 ? " minute " : " minutes ");
        }
        if (i4 > 0 && i2 == 0) {
            sb.append(i4).append(i4 == 1 ? " second" : " seconds");
        }
        return sb.toString().trim();
    }

    public static String describeDurationMl(int i) {
        int i2 = i / 3600;
        int i3 = (i % 3600) / 60;
        int i4 = i % 60;
        StringBuilder sb = new StringBuilder();
        if (i2 > 0) {
            sb.append(i2).append(" മണിക്കൂർ ");
        }
        if (i3 > 0) {
            sb.append(i3).append(" മിനിറ്റ് ");
        }
        if (i4 > 0 && i2 == 0) {
            sb.append(i4).append(" സെക്കൻഡ്");
        }
        return sb.toString().trim();
    }

    public static String formatTimeMl(int i, int i2) {
        String str;
        if (i >= 4 && i < 12) {
            str = "രാവിലെ";
        } else if (i < 12 || i >= 16) {
            str = (i < 16 || i >= 19) ? "രാത്രി" : "വൈകുന്നേരം";
        } else {
            str = "ഉച്ചയ്ക്ക്";
        }
        int i3 = i % 12;
        return String.format(Locale.US, "%s %d:%02d", str, Integer.valueOf(i3 != 0 ? i3 : 12), Integer.valueOf(i2));
    }

    public static String formatTime(int i, int i2) {
        int i3 = i % 12;
        if (i3 == 0) {
            i3 = 12;
        }
        return String.format(Locale.US, "%d:%02d %s", Integer.valueOf(i3), Integer.valueOf(i2), i < 12 ? "AM" : "PM");
    }
}
