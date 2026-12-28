package com.ajmal.ajuone;

import android.os.Handler;
import android.os.Looper;
import com.ajmal.ajuone.Weather;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class Weather {
    private static Handler mainHandler;

    /* loaded from: classes.dex */
    public interface Cb {
        void onError(String str);

        void onText(String str);
    }

    private static Handler main() {
        if (mainHandler == null) {
            mainHandler = new Handler(Looper.getMainLooper());
        }
        return mainHandler;
    }

    private Weather() {
    }

    public static void fetch(final String str, final Cb cb) {
        new Thread(new Runnable() { // from class: com.ajmal.ajuone.Weather$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                Weather.lambda$fetch$2(str, cb);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$fetch$2(final String str, final Cb cb) {
        try {
            final String fetchBlocking = fetchBlocking(str);
            main().post(new Runnable() { // from class: com.ajmal.ajuone.Weather$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    Weather.Cb.this.onText(fetchBlocking);
                }
            });
        } catch (Exception e) {
            main().post(new Runnable() { // from class: com.ajmal.ajuone.Weather$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    Weather.Cb.this.onError(Weather.describe(e, str));
                }
            });
        }
    }

    private static String describe(Exception exc, String str) {
        String message = exc.getMessage() == null ? "" : exc.getMessage();
        if (message.startsWith("place:")) {
            return "\"" + str + "\" എന്ന സ്ഥലം കണ്ടെത്തിയില്ല. അടുത്തുള്ള പട്ടണത്തിന്റെ പേര് പറയാമോ?";
        }
        if (message.startsWith("net:")) {
            return "കാലാവസ്ഥ എടുക്കാൻ ഇന്റർനെറ്റ് കിട്ടുന്നില്ല. കണക്ഷൻ നോക്കി വീണ്ടും പറയാമോ?";
        }
        return "കാലാവസ്ഥ ഇപ്പോൾ എടുക്കാൻ പറ്റിയില്ല. അൽപ്പസമയം കഴിഞ്ഞ് വീണ്ടും ചോദിക്കാമോ?";
    }

    public static String fetchBlocking(String str) throws Exception {
        JSONObject jSONObject;
        String trim = (str == null || str.trim().isEmpty()) ? "Alamcode" : str.trim();
        JSONArray optJSONArray = getJson("https://geocoding-api.open-meteo.com/v1/search?name=" + URLEncoder.encode(trim, "UTF-8") + "&count=10&language=en&format=json").optJSONArray("results");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            throw new Exception("place:" + trim);
        }
        int i = 0;
        while (true) {
            if (i >= optJSONArray.length()) {
                jSONObject = null;
                break;
            }
            jSONObject = optJSONArray.optJSONObject(i);
            if (jSONObject != null && "IN".equalsIgnoreCase(jSONObject.optString("country_code", ""))) {
                break;
            }
            i++;
        }
        if (jSONObject == null) {
            jSONObject = optJSONArray.optJSONObject(0);
        }
        if (jSONObject == null) {
            throw new Exception("place:" + trim);
        }
        double optDouble = jSONObject.optDouble("latitude", 0.0d);
        double optDouble2 = jSONObject.optDouble("longitude", 0.0d);
        jSONObject.optString("name", trim);
        String optString = jSONObject.optString("admin1", "");
        String optString2 = jSONObject.optString("country", "");
        JSONObject json = getJson("https://api.open-meteo.com/v1/forecast?latitude=" + optDouble + "&longitude=" + optDouble2 + "&current=temperature_2m,relative_humidity_2m,apparent_temperature,precipitation,weather_code,wind_speed_10m&daily=weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max&timezone=auto&forecast_days=2");
        JSONObject optJSONObject = json.optJSONObject("current");
        JSONObject optJSONObject2 = json.optJSONObject("daily");
        if (optJSONObject == null) {
            throw new Exception("net:no current block");
        }
        double optDouble3 = optJSONObject.optDouble("temperature_2m", Double.NaN);
        double optDouble4 = optJSONObject.optDouble("apparent_temperature", Double.NaN);
        int round = (int) Math.round(optJSONObject.optDouble("relative_humidity_2m", 0.0d));
        double optDouble5 = optJSONObject.optDouble("wind_speed_10m", 0.0d);
        int optInt = optJSONObject.optInt("weather_code", 0);
        StringBuilder sb = new StringBuilder();
        sb.append(placeTitle(trim, optString, optString2)).append("\n\n");
        sb.append("ഇപ്പോൾ ").append(round(optDouble3)).append("°C, ").append(condition(optInt)).append(".");
        if (!Double.isNaN(optDouble4) && Math.abs(optDouble4 - optDouble3) >= 1.0d) {
            sb.append(" അനുഭവപ്പെടുന്നത് ").append(round(optDouble4)).append("°C.");
        }
        sb.append("\nഈർപ്പം ").append(round).append("%, കാറ്റ് ").append(round(optDouble5)).append(" km/h.");
        if (optJSONObject2 != null) {
            JSONArray optJSONArray2 = optJSONObject2.optJSONArray("temperature_2m_max");
            JSONArray optJSONArray3 = optJSONObject2.optJSONArray("temperature_2m_min");
            JSONArray optJSONArray4 = optJSONObject2.optJSONArray("precipitation_probability_max");
            JSONArray optJSONArray5 = optJSONObject2.optJSONArray("weather_code");
            if (optJSONArray2 != null && optJSONArray2.length() > 0) {
                sb.append("\n\nഇന്ന്: ").append(condition(optJSONArray5 == null ? optInt : optJSONArray5.optInt(0, optInt))).append(", പരമാവധി ").append(round(optJSONArray2.optDouble(0, 0.0d))).append("°C").append(", കുറഞ്ഞത് ").append(round(optJSONArray3 != null ? optJSONArray3.optDouble(0, 0.0d) : 0.0d)).append("°C");
                if (optJSONArray4 != null) {
                    sb.append(", മഴ സാധ്യത ").append(optJSONArray4.optInt(0, 0)).append("%");
                }
                sb.append(".");
            }
            if (optJSONArray2 != null && optJSONArray2.length() > 1) {
                StringBuilder append = sb.append("\nനാളെ: ");
                if (optJSONArray5 != null) {
                    optInt = optJSONArray5.optInt(1, optInt);
                }
                append.append(condition(optInt)).append(", പരമാവധി ").append(round(optJSONArray2.optDouble(1, 0.0d))).append("°C").append(", കുറഞ്ഞത് ").append(round(optJSONArray3 == null ? 0.0d : optJSONArray3.optDouble(1, 0.0d))).append("°C");
                if (optJSONArray4 != null) {
                    sb.append(", മഴ സാധ്യത ").append(optJSONArray4.optInt(1, 0)).append("%");
                }
                sb.append(".");
            }
        }
        return sb.toString();
    }

    private static String placeTitle(String str, String str2, String str3) {
        StringBuilder sb = new StringBuilder(titleCase(str));
        if (!str2.isEmpty() && !str2.equalsIgnoreCase(str)) {
            sb.append(", ").append(str2);
        } else if (!str3.isEmpty()) {
            sb.append(", ").append(str3);
        }
        return sb.toString();
    }

    static String titleCase(String str) {
        if (str == null || str.isEmpty()) {
            return "";
        }
        if (!(str.equals(str.toUpperCase(Locale.ROOT)) && str.length() > 3)) {
            return str;
        }
        String[] split = str.toLowerCase(Locale.ROOT).split(" ");
        StringBuilder sb = new StringBuilder();
        for (String str2 : split) {
            if (!str2.isEmpty()) {
                if (sb.length() > 0) {
                    sb.append(' ');
                }
                sb.append(Character.toUpperCase(str2.charAt(0))).append(str2.substring(1));
            }
        }
        return sb.toString();
    }

    private static String round(double d) {
        return Double.isNaN(d) ? "-" : String.valueOf(Math.round(d));
    }

    private static JSONObject getJson(String str) throws Exception {
        Throwable th;
        HttpURLConnection httpURLConnection;
        try {
            httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            try {
                httpURLConnection.setConnectTimeout(12000);
                httpURLConnection.setReadTimeout(15000);
                httpURLConnection.setRequestProperty("User-Agent", ApiClient.USER_AGENT);
                httpURLConnection.setRequestProperty("Accept", "application/json");
                int responseCode = httpURLConnection.getResponseCode();
                if (responseCode != 200) {
                    throw new Exception("net:http " + responseCode);
                }
                InputStream inputStream = httpURLConnection.getInputStream();
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[8192];
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read <= 0) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                }
                inputStream.close();
                JSONObject jSONObject = new JSONObject(new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8));
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return jSONObject;
            } catch (Throwable th2) {
                th = th2;
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            httpURLConnection = null;
        }
    }

    static String condition(int i) {
        switch (i) {
            case 0:
                return "തെളിഞ്ഞ ആകാശം";
            case 1:
                return "മിക്കവാറും തെളിഞ്ഞത്";
            case 2:
                return "ഭാഗികമായി മേഘാവൃതം";
            case 3:
                return "മേഘാവൃതം";
            case 45:
            case 48:
                return "മൂടൽമഞ്ഞ്";
            case 51:
            case 53:
            case 55:
                return "നേരിയ ചാറ്റൽമഴ";
            case 56:
            case 57:
                return "തണുത്ത ചാറ്റൽമഴ";
            case 61:
                return "നേരിയ മഴ";
            case 63:
                return "മഴ";
            case 65:
                return "ശക്തമായ മഴ";
            case 66:
            case 67:
                return "തണുത്ത മഴ";
            case 71:
            case 73:
            case 75:
            case 77:
                return "മഞ്ഞുവീഴ്ച";
            case 80:
            case 81:
            case 82:
                return "ഇടവിട്ടുള്ള മഴ";
            case 85:
            case 86:
                return "മഞ്ഞുമഴ";
            case 95:
                return "ഇടിമിന്നലോടുകൂടിയ മഴ";
            case 96:
            case 99:
                return "ഇടിമിന്നലും ആലിപ്പഴവും";
            default:
                return "മേഘാവൃതം";
        }
    }

    public static String placeFrom(String str) {
        if (str == null) {
            return "Alamcode";
        }
        String trim = str.trim();
        String lowerCase = trim.toLowerCase(Locale.ROOT);
        String[] strArr = {"weather in ", "weather for ", "weather at ", "forecast for ", "forecast in ", "temperature in ", "temperature at ", "climate in "};
        for (int i = 0; i < 8; i++) {
            String str2 = strArr[i];
            int indexOf = lowerCase.indexOf(str2);
            if (indexOf >= 0) {
                return cleanPlace(trim.substring(indexOf + str2.length()).trim());
            }
        }
        int indexOf2 = lowerCase.indexOf(" in ");
        if (indexOf2 >= 0) {
            String trim2 = trim.substring(indexOf2 + 4).trim();
            if (!trim2.isEmpty()) {
                return cleanPlace(trim2);
            }
        }
        String[] strArr2 = {"കാലാവസ്ഥ", "മഴ", "താപനില"};
        for (int i2 = 0; i2 < 3; i2++) {
            String str3 = strArr2[i2];
            int indexOf3 = trim.indexOf(str3);
            if (indexOf3 >= 0) {
                String trim3 = trim.substring(indexOf3 + str3.length()).replace("ഇന്ന്", "").replace("എങ്ങനെ", "").replace("ഉണ്ടോ", "").replace("?", "").trim();
                if (!trim3.isEmpty()) {
                    return cleanPlace(trim3);
                }
            }
        }
        int indexOf4 = lowerCase.indexOf("weather");
        if (indexOf4 <= 0) {
            return "Alamcode";
        }
        return cleanPlace(trim.substring(0, indexOf4));
    }

    private static String cleanPlace(String str) {
        String trim = str.replaceAll("[?.!,]+$", "").trim().replaceAll("(?i)\\b(today|tonight|now|tomorrow|please|right now)\\b", "").trim().replaceAll("ഇന്ന്|ഇപ്പോൾ|നാളെ", "").trim().replaceAll("\\s+", " ").trim();
        return trim.isEmpty() ? "Alamcode" : trim;
    }
}
