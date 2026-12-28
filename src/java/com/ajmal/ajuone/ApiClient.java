package com.ajmal.ajuone;

import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Collection;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class ApiClient {
    public static final String DEFAULT_BASE = "https://aju-api.wddgrt.workers.dev/v1";
    public static final String ERR_AUTH = "auth";
    public static final String ERR_CANCELLED = "cancelled";
    public static final String ERR_CONFIG = "config";
    public static final String ERR_GATEWAY = "gateway";
    public static final String ERR_LIMIT = "limit";
    public static final String ERR_NETWORK = "network";
    public static final String ERR_NOTFOUND = "notfound";
    public static final String ERR_PARSE = "parse";
    public static final String ERR_SERVER = "server";
    public static final String ERR_TIMEOUT = "timeout";
    public static final String USER_AGENT = "AjuOne/1.0.0 (Android)";
    private volatile HttpURLConnection active;
    private volatile boolean cancelled;
    private final String key;
    private final String root;

    /* loaded from: classes.dex */
    public interface ChatListener {
        void onDelta(String str);

        void onDone(String str, JSONArray jSONArray);

        void onError(String str, String str2);
    }

    /* loaded from: classes.dex */
    public static class Health {
        public int httpCode;
        public boolean ok;
        public String model = "";
        public String service = "";
        public String error = "";
    }

    public ApiClient(String str, String str2) {
        this.root = normalizeRoot(str);
        this.key = str2 == null ? "" : str2.trim();
    }

    public String root() {
        return this.root;
    }

    public void cancel() {
        this.cancelled = true;
        HttpURLConnection httpURLConnection = this.active;
        if (httpURLConnection != null) {
            try {
                httpURLConnection.disconnect();
            } catch (Exception e) {
            }
        }
        this.active = null;
    }

    public boolean hasKey() {
        return !this.key.isEmpty();
    }

    public static String normalizeRoot(String str) {
        String trim = str == null ? "" : str.trim();
        if (trim.isEmpty()) {
            return DEFAULT_BASE;
        }
        if (!trim.contains("://")) {
            trim = "https://" + trim;
        }
        while (trim.endsWith("/")) {
            trim = trim.substring(0, trim.length() - 1);
        }
        if (trim.toLowerCase().endsWith("/v1")) {
            trim = trim.substring(0, trim.length() - 3);
        }
        while (trim.endsWith("/")) {
            trim = trim.substring(0, trim.length() - 1);
        }
        return trim;
    }

    private HttpURLConnection open(String str, String str2) throws IOException {
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(this.root + str).openConnection();
        httpURLConnection.setRequestMethod(str2);
        httpURLConnection.setConnectTimeout(15000);
        httpURLConnection.setReadTimeout(120000);
        httpURLConnection.setRequestProperty("User-Agent", USER_AGENT);
        httpURLConnection.setRequestProperty("Accept", "application/json, text/event-stream");
        if (!this.key.isEmpty()) {
            httpURLConnection.setRequestProperty("Authorization", "Bearer " + this.key);
        }
        httpURLConnection.setInstanceFollowRedirects(true);
        return httpURLConnection;
    }

    private static String readAll(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[8192];
        while (true) {
            int read = inputStream.read(bArr);
            if (read <= 0) {
                return new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8);
            }
            byteArrayOutputStream.write(bArr, 0, read);
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x006a, code lost:
    
        if (r2 != null) goto L37;
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x00ae, code lost:
    
        return r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00a9, code lost:
    
        if (0 == 0) goto L38;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x0076, code lost:
    
        if (0 == 0) goto L38;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public com.ajmal.ajuone.ApiClient.Health health() {
        /*
            r8 = this;
            com.ajmal.ajuone.ApiClient$Health r0 = new com.ajmal.ajuone.ApiClient$Health
            r0.<init>()
            r1 = 0
            r2 = 0
            java.lang.String r3 = "/health"
            java.lang.String r4 = "GET"
            java.net.HttpURLConnection r2 = r8.open(r3, r4)     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            int r3 = r2.getResponseCode()     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            r0.httpCode = r3     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            int r3 = r0.httpCode     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            r4 = 400(0x190, float:5.6E-43)
            if (r3 < r4) goto L21
            java.io.InputStream r3 = r2.getErrorStream()     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            goto L25
        L21:
            java.io.InputStream r3 = r2.getInputStream()     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
        L25:
            java.lang.String r4 = ""
            if (r3 != 0) goto L2b
            r3 = r4
            goto L2f
        L2b:
            java.lang.String r3 = readAll(r3)     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
        L2f:
            int r5 = r0.httpCode     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            r6 = 200(0xc8, float:2.8E-43)
            if (r5 != r6) goto L60
            org.json.JSONObject r5 = new org.json.JSONObject     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            r5.<init>(r3)     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            java.lang.String r6 = "ok"
            r7 = 1
            boolean r6 = r5.optBoolean(r6, r7)     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            r0.ok = r6     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            java.lang.String r6 = "model"
            java.lang.String r6 = r5.optString(r6, r4)     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            r0.model = r6     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            java.lang.String r6 = "service"
            java.lang.String r4 = r5.optString(r6, r4)     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            r0.service = r4     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            boolean r4 = r0.ok     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            if (r4 != 0) goto L5f
            int r4 = r0.httpCode     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            java.lang.String r3 = describe(r4, r3)     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            r0.error = r3     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
        L5f:
            goto L6a
        L60:
            r0.ok = r1     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            int r4 = r0.httpCode     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            java.lang.String r3 = describe(r4, r3)     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
            r0.error = r3     // Catch: java.lang.Throwable -> L6d org.json.JSONException -> L6f java.io.IOException -> L79 java.net.UnknownHostException -> L98 java.net.SocketTimeoutException -> La2
        L6a:
            if (r2 == 0) goto Lae
            goto Lab
        L6d:
            r0 = move-exception
            goto Laf
        L6f:
            r3 = move-exception
            r0.ok = r1     // Catch: java.lang.Throwable -> L6d
            java.lang.String r1 = "The API answered in an unexpected format."
            r0.error = r1     // Catch: java.lang.Throwable -> L6d
            if (r2 == 0) goto Lae
        L78:
            goto Lab
        L79:
            r3 = move-exception
            r0.ok = r1     // Catch: java.lang.Throwable -> L6d
            java.lang.String r1 = shortMessage(r3)     // Catch: java.lang.Throwable -> L6d
            java.lang.StringBuilder r3 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L6d
            r3.<init>()     // Catch: java.lang.Throwable -> L6d
            java.lang.String r4 = "Cannot reach the API: "
            java.lang.StringBuilder r3 = r3.append(r4)     // Catch: java.lang.Throwable -> L6d
            java.lang.StringBuilder r1 = r3.append(r1)     // Catch: java.lang.Throwable -> L6d
            java.lang.String r1 = r1.toString()     // Catch: java.lang.Throwable -> L6d
            r0.error = r1     // Catch: java.lang.Throwable -> L6d
            if (r2 == 0) goto Lae
            goto L78
        L98:
            r3 = move-exception
            r0.ok = r1     // Catch: java.lang.Throwable -> L6d
            java.lang.String r1 = "Cannot reach the API. Check the phone's internet connection."
            r0.error = r1     // Catch: java.lang.Throwable -> L6d
            if (r2 == 0) goto Lae
            goto Lab
        La2:
            r3 = move-exception
            r0.ok = r1     // Catch: java.lang.Throwable -> L6d
            java.lang.String r1 = "The API did not answer in time."
            r0.error = r1     // Catch: java.lang.Throwable -> L6d
            if (r2 == 0) goto Lae
        Lab:
            r2.disconnect()
        Lae:
            return r0
        Laf:
            if (r2 == 0) goto Lb4
            r2.disconnect()
        Lb4:
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ajmal.ajuone.ApiClient.health():com.ajmal.ajuone.ApiClient$Health");
    }

    /* JADX WARN: Code restructure failed: missing block: B:43:0x007b, code lost:
    
        r1.disconnect();
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.String models() {
        /*
            r9 = this;
            r0 = 0
            java.lang.String r1 = "/v1/models"
            java.lang.String r2 = "GET"
            java.net.HttpURLConnection r1 = r9.open(r1, r2)     // Catch: java.lang.Throwable -> L83 java.lang.Exception -> L8d
            int r2 = r1.getResponseCode()     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            r3 = 400(0x190, float:5.6E-43)
            if (r2 < r3) goto L17
            java.io.InputStream r3 = r1.getErrorStream()     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            goto L1b
        L17:
            java.io.InputStream r3 = r1.getInputStream()     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
        L1b:
            java.lang.String r4 = ""
            if (r3 != 0) goto L21
            r3 = r4
            goto L25
        L21:
            java.lang.String r3 = readAll(r3)     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
        L25:
            r5 = 200(0xc8, float:2.8E-43)
            if (r2 == r5) goto L2f
            if (r1 == 0) goto L2e
            r1.disconnect()
        L2e:
            return r0
        L2f:
            org.json.JSONObject r2 = new org.json.JSONObject     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            r2.<init>(r3)     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            java.lang.String r3 = "data"
            org.json.JSONArray r2 = r2.optJSONArray(r3)     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            if (r2 == 0) goto L79
            int r3 = r2.length()     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            if (r3 != 0) goto L43
            goto L79
        L43:
            java.lang.StringBuilder r3 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            r3.<init>()     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            r4 = 0
        L49:
            int r5 = r2.length()     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            if (r4 >= r5) goto L6f
            org.json.JSONObject r5 = r2.optJSONObject(r4)     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            if (r5 != 0) goto L56
            goto L6c
        L56:
            int r6 = r3.length()     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            if (r6 <= 0) goto L61
            java.lang.String r6 = ", "
            r3.append(r6)     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
        L61:
            java.lang.String r6 = "id"
            java.lang.String r7 = "?"
            java.lang.String r5 = r5.optString(r6, r7)     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            r3.append(r5)     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
        L6c:
            int r4 = r4 + 1
            goto L49
        L6f:
            java.lang.String r0 = r3.toString()     // Catch: java.lang.Throwable -> L7f java.lang.Exception -> L81
            if (r1 == 0) goto L78
            r1.disconnect()
        L78:
            return r0
        L79:
            if (r1 == 0) goto L7e
            r1.disconnect()
        L7e:
            return r4
        L7f:
            r0 = move-exception
            goto L87
        L81:
            r2 = move-exception
            goto L8f
        L83:
            r1 = move-exception
            r8 = r1
            r1 = r0
            r0 = r8
        L87:
            if (r1 == 0) goto L8c
            r1.disconnect()
        L8c:
            throw r0
        L8d:
            r1 = move-exception
            r1 = r0
        L8f:
            if (r1 == 0) goto L95
            r1.disconnect()
        L95:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ajmal.ajuone.ApiClient.models():java.lang.String");
    }

    public void chat(List<JSONObject> list, ChatListener chatListener) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("model", "aju-one");
            jSONObject.put("stream", true);
            jSONObject.put("messages", new JSONArray((Collection) list));
            postChat("/v1/chat/completions", jSONObject, chatListener);
        } catch (JSONException e) {
            chatListener.onError(ERR_CONFIG, "Could not prepare the request.");
        }
    }

    public void agent(List<JSONObject> list, ChatListener chatListener) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("model", "aju-one");
            jSONObject.put("messages", new JSONArray((Collection) list));
            postChat("/v1/agent", jSONObject, chatListener);
        } catch (JSONException e) {
            chatListener.onError(ERR_CONFIG, "Could not prepare the request.");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:58:0x00f0  */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v1 */
    /* JADX WARN: Type inference failed for: r5v7, types: [java.net.HttpURLConnection] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void postChat(java.lang.String r5, org.json.JSONObject r6, com.ajmal.ajuone.ApiClient.ChatListener r7) {
        /*
            Method dump skipped, instructions count: 244
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ajmal.ajuone.ApiClient.postChat(java.lang.String, org.json.JSONObject, com.ajmal.ajuone.ApiClient$ChatListener):void");
    }

    private void readStream(InputStream inputStream, ChatListener chatListener) throws IOException {
        JSONObject optJSONObject;
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream, StandardCharsets.UTF_8));
        StringBuilder sb = new StringBuilder();
        while (true) {
            String readLine = bufferedReader.readLine();
            if (readLine == null) {
                break;
            }
            if (readLine.startsWith("data:")) {
                String trim = readLine.substring(5).trim();
                if (trim.isEmpty()) {
                    continue;
                } else {
                    if ("[DONE]".equals(trim)) {
                        break;
                    }
                    try {
                        JSONArray optJSONArray = new JSONObject(trim).optJSONArray("choices");
                        if (optJSONArray != null && optJSONArray.length() != 0 && (optJSONObject = optJSONArray.optJSONObject(0)) != null) {
                            JSONObject optJSONObject2 = optJSONObject.optJSONObject("delta");
                            String optString = optJSONObject2 != null ? optJSONObject2.optString("content", "") : "";
                            if (optString != null && !optString.isEmpty()) {
                                sb.append(optString);
                                chatListener.onDelta(optString);
                            }
                        }
                    } catch (JSONException e) {
                    }
                }
            }
        }
        chatListener.onDone(sb.toString(), null);
    }

    private void parseWhole(String str, ChatListener chatListener) {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.has("answer")) {
                chatListener.onDone(jSONObject.optString("answer", ""), jSONObject.optJSONArray("steps"));
                return;
            }
            JSONArray optJSONArray = jSONObject.optJSONArray("choices");
            if (optJSONArray != null && optJSONArray.length() > 0) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(0);
                JSONObject optJSONObject2 = optJSONObject == null ? null : optJSONObject.optJSONObject("message");
                chatListener.onDone(optJSONObject2 != null ? optJSONObject2.optString("content", "") : "", null);
                return;
            }
            chatListener.onError(ERR_PARSE, "The API answered without any text.");
        } catch (JSONException e) {
            chatListener.onError(ERR_PARSE, "The API answered in an unexpected format.");
        }
    }

    private static String codeFor(int i, String str) {
        if (i == 401) {
            return ERR_AUTH;
        }
        if (i != 403) {
            return i == 404 ? ERR_NOTFOUND : i == 429 ? ERR_LIMIT : ERR_SERVER;
        }
        String lowerCase = str == null ? "" : str.toLowerCase();
        return (lowerCase.contains("1010") || lowerCase.contains("browser_signature") || lowerCase.contains("just a moment")) ? ERR_GATEWAY : ERR_AUTH;
    }

    public static String describe(int i, String str) {
        String extractMessage = extractMessage(str);
        switch (i) {
            case 401:
                if (extractMessage.isEmpty()) {
                    return "The API key was rejected. Paste the current device key in Settings.";
                }
                return extractMessage + " (check the device key in Settings)";
            case 403:
                if (codeFor(403, str).equals(ERR_GATEWAY)) {
                    return "The API gateway blocked this request (Cloudflare 1010). Try again on mobile data or another network.";
                }
                return extractMessage.isEmpty() ? "The API refused the key. Paste the current device key in Settings." : extractMessage;
            case 404:
                return "The API address was not found. Check the Base URL in Settings.";
            case 429:
                return extractMessage.isEmpty() ? "Daily limit reached on this API key. Try again later." : extractMessage;
            default:
                return i >= 500 ? extractMessage.isEmpty() ? "The API had a problem on its side. Try again in a moment." : extractMessage : extractMessage.isEmpty() ? "The API returned HTTP " + i + "." : extractMessage;
        }
    }

    private static String extractMessage(String str) {
        JSONObject jSONObject;
        String optString;
        if (str == null || str.trim().isEmpty()) {
            return "";
        }
        try {
            jSONObject = new JSONObject(str);
            JSONObject optJSONObject = jSONObject.optJSONObject("error");
            if (optJSONObject != null) {
                String optString2 = optJSONObject.optString("message", "");
                if (!optString2.isEmpty()) {
                    return clean(optString2);
                }
            }
            optString = jSONObject.optString("error", "");
        } catch (JSONException e) {
        }
        if (!optString.isEmpty()) {
            return clean(optString);
        }
        String optString3 = jSONObject.optString("message", "");
        if (!optString3.isEmpty()) {
            return clean(optString3);
        }
        String optString4 = jSONObject.optString("detail", "");
        if (!optString4.isEmpty()) {
            return clean(optString4);
        }
        if (str.contains("<html") || str.contains("<!doctype")) {
            return "";
        }
        if (str.length() > 160) {
            str = str.substring(0, 160);
        }
        return clean(str);
    }

    private static String clean(String str) {
        String trim = str.replaceAll("\\s+", " ").trim();
        return trim.length() > 200 ? trim.substring(0, 200) : trim;
    }

    private static String shortMessage(Exception exc) {
        String message = exc.getMessage();
        if (message == null || message.isEmpty()) {
            return exc.getClass().getSimpleName();
        }
        return message.length() > 120 ? message.substring(0, 120) : message;
    }
}
