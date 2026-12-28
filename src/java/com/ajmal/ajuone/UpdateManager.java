package com.ajmal.ajuone;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import com.ajmal.ajuone.UpdateManager;
import java.io.File;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class UpdateManager {

    /* loaded from: classes.dex */
    public interface CheckCb {
        void onResult(Info info);
    }

    /* loaded from: classes.dex */
    public interface DoneCb {
        void onDone(File file, String str);
    }

    /* loaded from: classes.dex */
    public static class Info {
        public boolean available;
        public int versionCode;
        public String versionName = "";
        public String url = "";
        public String notes = "";
        public String sha256 = "";
        public String error = "";
    }

    /* loaded from: classes.dex */
    public interface ProgressCb {
        void onProgress(int i, long j, long j2);
    }

    public static void check(final Context context, final CheckCb checkCb) {
        new Thread(new Runnable() { // from class: com.ajmal.ajuone.UpdateManager$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                UpdateManager.CheckCb.this.onResult(UpdateManager.checkBlocking(context));
            }
        }).start();
    }

    public static Info checkBlocking(Context context) {
        HttpURLConnection httpURLConnection;
        int responseCode;
        boolean z;
        Info info = new Info();
        HttpURLConnection httpURLConnection2 = null;
        try {
            try {
                httpURLConnection = (HttpURLConnection) new URL("https://github.com/AJMALSER/aju-one/releases/latest/download/update.json?t=" + System.currentTimeMillis()).openConnection();
            } catch (Exception e) {
            }
        } catch (Throwable th) {
            th = th;
        }
        try {
            httpURLConnection.setConnectTimeout(12000);
            httpURLConnection.setReadTimeout(15000);
            httpURLConnection.setRequestProperty("User-Agent", ApiClient.USER_AGENT);
            httpURLConnection.setRequestProperty("Cache-Control", "no-cache");
            responseCode = httpURLConnection.getResponseCode();
        } catch (Exception e2) {
            httpURLConnection2 = httpURLConnection;
            info.error = "Could not reach the update server.";
            if (httpURLConnection2 != null) {
                httpURLConnection2.disconnect();
            }
            return info;
        } catch (Throwable th2) {
            th = th2;
            httpURLConnection2 = httpURLConnection;
            if (httpURLConnection2 != null) {
                httpURLConnection2.disconnect();
            }
            throw th;
        }
        if (responseCode != 200) {
            info.error = "Update server returned HTTP " + responseCode + ".";
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
            return info;
        }
        InputStream inputStream = httpURLConnection.getInputStream();
        byte[] bArr = new byte[8192];
        StringBuilder sb = new StringBuilder();
        while (true) {
            int read = inputStream.read(bArr);
            z = false;
            if (read <= 0) {
                break;
            }
            sb.append(new String(bArr, 0, read, "UTF-8"));
        }
        inputStream.close();
        JSONObject jSONObject = new JSONObject(sb.toString());
        info.versionCode = jSONObject.optInt("versionCode", 0);
        info.versionName = jSONObject.optString("versionName", "");
        info.url = jSONObject.optString("url", "");
        info.notes = jSONObject.optString("notes", "");
        info.sha256 = jSONObject.optString("sha256", "");
        if (info.versionCode > 3 && !info.url.isEmpty()) {
            z = true;
        }
        info.available = z;
        if (httpURLConnection != null) {
            httpURLConnection.disconnect();
        }
        return info;
    }

    public static void download(final Context context, final Info info, final ProgressCb progressCb, final DoneCb doneCb) {
        new Thread(new Runnable() { // from class: com.ajmal.ajuone.UpdateManager$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                UpdateManager.lambda$download$1(context, info, doneCb, progressCb);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Removed duplicated region for block: B:21:0x0179  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static /* synthetic */ void lambda$download$1(android.content.Context r21, com.ajmal.ajuone.UpdateManager.Info r22, com.ajmal.ajuone.UpdateManager.DoneCb r23, com.ajmal.ajuone.UpdateManager.ProgressCb r24) {
        /*
            Method dump skipped, instructions count: 381
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ajmal.ajuone.UpdateManager.lambda$download$1(android.content.Context, com.ajmal.ajuone.UpdateManager$Info, com.ajmal.ajuone.UpdateManager$DoneCb, com.ajmal.ajuone.UpdateManager$ProgressCb):void");
    }

    /* JADX WARN: Removed duplicated region for block: B:24:0x0076 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0078 A[Catch: Exception -> 0x007e, TRY_LEAVE, TryCatch #0 {Exception -> 0x007e, blocks: (B:3:0x0003, B:6:0x0012, B:8:0x001c, B:11:0x0029, B:14:0x0031, B:16:0x0035, B:18:0x003d, B:20:0x0040, B:22:0x0070, B:26:0x0078, B:29:0x0053, B:31:0x0057, B:33:0x005c), top: B:2:0x0003 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean isGenuine(android.content.Context r5, java.io.File r6) {
        /*
            java.lang.String r0 = "81840e5b1351e05f3f85f822736e7ac06f05cf30d51d8bb398893222c44cf653"
            r1 = 0
            android.content.pm.PackageManager r2 = r5.getPackageManager()     // Catch: java.lang.Exception -> L7e
            int r3 = android.os.Build.VERSION.SDK_INT     // Catch: java.lang.Exception -> L7e
            r4 = 28
            if (r3 < r4) goto L10
            r3 = 134217728(0x8000000, float:3.85186E-34)
            goto L12
        L10:
            r3 = 64
        L12:
            java.lang.String r6 = r6.getAbsolutePath()     // Catch: java.lang.Exception -> L7e
            android.content.pm.PackageInfo r6 = r2.getPackageArchiveInfo(r6, r3)     // Catch: java.lang.Exception -> L7e
            if (r6 == 0) goto L7d
            java.lang.String r5 = r5.getPackageName()     // Catch: java.lang.Exception -> L7e
            java.lang.String r2 = r6.packageName     // Catch: java.lang.Exception -> L7e
            boolean r5 = r5.equals(r2)     // Catch: java.lang.Exception -> L7e
            if (r5 != 0) goto L29
            goto L7d
        L29:
            java.lang.String r5 = ""
            int r2 = android.os.Build.VERSION.SDK_INT     // Catch: java.lang.Exception -> L7e
            java.lang.String r3 = "SHA-256"
            if (r2 < r4) goto L53
            android.content.pm.SigningInfo r2 = r6.signingInfo     // Catch: java.lang.Exception -> L7e
            if (r2 == 0) goto L53
            android.content.pm.SigningInfo r6 = r6.signingInfo     // Catch: java.lang.Exception -> L7e
            android.content.pm.Signature[] r6 = r6.getApkContentsSigners()     // Catch: java.lang.Exception -> L7e
            if (r6 == 0) goto L52
            int r2 = r6.length     // Catch: java.lang.Exception -> L7e
            if (r2 <= 0) goto L52
            java.security.MessageDigest r5 = java.security.MessageDigest.getInstance(r3)     // Catch: java.lang.Exception -> L7e
            r6 = r6[r1]     // Catch: java.lang.Exception -> L7e
            byte[] r6 = r6.toByteArray()     // Catch: java.lang.Exception -> L7e
            byte[] r5 = r5.digest(r6)     // Catch: java.lang.Exception -> L7e
            java.lang.String r5 = hex(r5)     // Catch: java.lang.Exception -> L7e
        L52:
            goto L70
        L53:
            android.content.pm.Signature[] r2 = r6.signatures     // Catch: java.lang.Exception -> L7e
            if (r2 == 0) goto L52
            android.content.pm.Signature[] r2 = r6.signatures     // Catch: java.lang.Exception -> L7e
            int r2 = r2.length     // Catch: java.lang.Exception -> L7e
            if (r2 <= 0) goto L52
            java.security.MessageDigest r5 = java.security.MessageDigest.getInstance(r3)     // Catch: java.lang.Exception -> L7e
            android.content.pm.Signature[] r6 = r6.signatures     // Catch: java.lang.Exception -> L7e
            r6 = r6[r1]     // Catch: java.lang.Exception -> L7e
            byte[] r6 = r6.toByteArray()     // Catch: java.lang.Exception -> L7e
            byte[] r5 = r5.digest(r6)     // Catch: java.lang.Exception -> L7e
            java.lang.String r5 = hex(r5)     // Catch: java.lang.Exception -> L7e
        L70:
            boolean r6 = r0.isEmpty()     // Catch: java.lang.Exception -> L7e
            if (r6 == 0) goto L78
            r5 = 1
            return r5
        L78:
            boolean r5 = r0.equalsIgnoreCase(r5)     // Catch: java.lang.Exception -> L7e
            return r5
        L7d:
            return r1
        L7e:
            r5 = move-exception
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ajmal.ajuone.UpdateManager.isGenuine(android.content.Context, java.io.File):boolean");
    }

    public static boolean canInstall(Context context) {
        if (Build.VERSION.SDK_INT >= 26) {
            return context.getPackageManager().canRequestPackageInstalls();
        }
        return true;
    }

    public static void openInstallPermission(Context context) {
        if (Build.VERSION.SDK_INT >= 26) {
            try {
                Intent intent = new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES", Uri.parse("package:" + context.getPackageName()));
                intent.addFlags(268435456);
                context.startActivity(intent);
            } catch (Exception e) {
            }
        }
    }

    public static void install(Context context, File file) {
        Uri uriFor = InstallProvider.uriFor(file);
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setDataAndType(uriFor, "application/vnd.android.package-archive");
        intent.addFlags(268435457);
        context.startActivity(intent);
    }

    static String hex(byte[] bArr) {
        StringBuilder sb = new StringBuilder();
        for (byte b : bArr) {
            sb.append(String.format("%02x", Byte.valueOf(b)));
        }
        return sb.toString();
    }
}
