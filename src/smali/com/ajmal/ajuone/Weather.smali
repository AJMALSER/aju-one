.class public final Lcom/ajmal/ajuone/Weather;
.super Ljava/lang/Object;
.source "Weather.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ajmal/ajuone/Weather$Cb;
    }
.end annotation


# static fields
.field private static mainHandler:Landroid/os/Handler;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    return-void
.end method

.method private static cleanPlace(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 266
    const-string v0, "[?.!,]+$"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 267
    const-string v0, "(?i)\\b(today|tonight|now|tomorrow|please|right now)\\b"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 268
    const-string v0, "\u0d07\u0d28\u0d4d\u0d28\u0d4d|\u0d07\u0d2a\u0d4d\u0d2a\u0d4b\u0d7e|\u0d28\u0d3e\u0d33\u0d46"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 269
    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 270
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Alamcode"

    :cond_0
    return-object p0
.end method

.method static condition(I)Ljava/lang/String;
    .locals 1

    .line 181
    const-string v0, "\u0d2e\u0d47\u0d18\u0d3e\u0d35\u0d43\u0d24\u0d02"

    sparse-switch p0, :sswitch_data_0

    .line 227
    return-object v0

    .line 225
    :sswitch_0
    const-string p0, "\u0d07\u0d1f\u0d3f\u0d2e\u0d3f\u0d28\u0d4d\u0d28\u0d32\u0d41\u0d02 \u0d06\u0d32\u0d3f\u0d2a\u0d4d\u0d2a\u0d34\u0d35\u0d41\u0d02"

    return-object p0

    .line 222
    :sswitch_1
    const-string p0, "\u0d07\u0d1f\u0d3f\u0d2e\u0d3f\u0d28\u0d4d\u0d28\u0d32\u0d4b\u0d1f\u0d41\u0d15\u0d42\u0d1f\u0d3f\u0d2f \u0d2e\u0d34"

    return-object p0

    .line 220
    :sswitch_2
    const-string p0, "\u0d2e\u0d1e\u0d4d\u0d1e\u0d41\u0d2e\u0d34"

    return-object p0

    .line 217
    :sswitch_3
    const-string p0, "\u0d07\u0d1f\u0d35\u0d3f\u0d1f\u0d4d\u0d1f\u0d41\u0d33\u0d4d\u0d33 \u0d2e\u0d34"

    return-object p0

    .line 213
    :sswitch_4
    const-string p0, "\u0d2e\u0d1e\u0d4d\u0d1e\u0d41\u0d35\u0d40\u0d34\u0d4d\u0d1a"

    return-object p0

    .line 208
    :sswitch_5
    const-string p0, "\u0d24\u0d23\u0d41\u0d24\u0d4d\u0d24 \u0d2e\u0d34"

    return-object p0

    .line 205
    :sswitch_6
    const-string p0, "\u0d36\u0d15\u0d4d\u0d24\u0d2e\u0d3e\u0d2f \u0d2e\u0d34"

    return-object p0

    .line 203
    :sswitch_7
    const-string p0, "\u0d2e\u0d34"

    return-object p0

    .line 201
    :sswitch_8
    const-string p0, "\u0d28\u0d47\u0d30\u0d3f\u0d2f \u0d2e\u0d34"

    return-object p0

    .line 199
    :sswitch_9
    const-string p0, "\u0d24\u0d23\u0d41\u0d24\u0d4d\u0d24 \u0d1a\u0d3e\u0d31\u0d4d\u0d31\u0d7d\u0d2e\u0d34"

    return-object p0

    .line 196
    :sswitch_a
    const-string p0, "\u0d28\u0d47\u0d30\u0d3f\u0d2f \u0d1a\u0d3e\u0d31\u0d4d\u0d31\u0d7d\u0d2e\u0d34"

    return-object p0

    .line 192
    :sswitch_b
    const-string p0, "\u0d2e\u0d42\u0d1f\u0d7d\u0d2e\u0d1e\u0d4d\u0d1e\u0d4d"

    return-object p0

    .line 189
    :sswitch_c
    return-object v0

    .line 187
    :sswitch_d
    const-string p0, "\u0d2d\u0d3e\u0d17\u0d3f\u0d15\u0d2e\u0d3e\u0d2f\u0d3f \u0d2e\u0d47\u0d18\u0d3e\u0d35\u0d43\u0d24\u0d02"

    return-object p0

    .line 185
    :sswitch_e
    const-string p0, "\u0d2e\u0d3f\u0d15\u0d4d\u0d15\u0d35\u0d3e\u0d31\u0d41\u0d02 \u0d24\u0d46\u0d33\u0d3f\u0d1e\u0d4d\u0d1e\u0d24\u0d4d"

    return-object p0

    .line 183
    :sswitch_f
    const-string p0, "\u0d24\u0d46\u0d33\u0d3f\u0d1e\u0d4d\u0d1e \u0d06\u0d15\u0d3e\u0d36\u0d02"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_f
        0x1 -> :sswitch_e
        0x2 -> :sswitch_d
        0x3 -> :sswitch_c
        0x2d -> :sswitch_b
        0x30 -> :sswitch_b
        0x33 -> :sswitch_a
        0x35 -> :sswitch_a
        0x37 -> :sswitch_a
        0x38 -> :sswitch_9
        0x39 -> :sswitch_9
        0x3d -> :sswitch_8
        0x3f -> :sswitch_7
        0x41 -> :sswitch_6
        0x42 -> :sswitch_5
        0x43 -> :sswitch_5
        0x47 -> :sswitch_4
        0x49 -> :sswitch_4
        0x4b -> :sswitch_4
        0x4d -> :sswitch_4
        0x50 -> :sswitch_3
        0x51 -> :sswitch_3
        0x52 -> :sswitch_3
        0x55 -> :sswitch_2
        0x56 -> :sswitch_2
        0x5f -> :sswitch_1
        0x60 -> :sswitch_0
        0x63 -> :sswitch_0
    .end sparse-switch
.end method

.method private static describe(Ljava/lang/Exception;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 51
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 52
    :goto_0
    const-string v0, "place:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 53
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\" \u0d0e\u0d28\u0d4d\u0d28 \u0d38\u0d4d\u0d25\u0d32\u0d02 \u0d15\u0d23\u0d4d\u0d1f\u0d46\u0d24\u0d4d\u0d24\u0d3f\u0d2f\u0d3f\u0d32\u0d4d\u0d32. \u0d05\u0d1f\u0d41\u0d24\u0d4d\u0d24\u0d41\u0d33\u0d4d\u0d33 \u0d2a\u0d1f\u0d4d\u0d1f\u0d23\u0d24\u0d4d\u0d24\u0d3f\u0d28\u0d4d\u0d31\u0d46 \u0d2a\u0d47\u0d30\u0d4d \u0d2a\u0d31\u0d2f\u0d3e\u0d2e\u0d4b?"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 55
    :cond_1
    const-string p1, "net:"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 56
    const-string p0, "\u0d15\u0d3e\u0d32\u0d3e\u0d35\u0d38\u0d4d\u0d25 \u0d0e\u0d1f\u0d41\u0d15\u0d4d\u0d15\u0d3e\u0d7b \u0d07\u0d28\u0d4d\u0d31\u0d7c\u0d28\u0d46\u0d31\u0d4d\u0d31\u0d4d \u0d15\u0d3f\u0d1f\u0d4d\u0d1f\u0d41\u0d28\u0d4d\u0d28\u0d3f\u0d32\u0d4d\u0d32. \u0d15\u0d23\u0d15\u0d4d\u0d37\u0d7b \u0d28\u0d4b\u0d15\u0d4d\u0d15\u0d3f \u0d35\u0d40\u0d23\u0d4d\u0d1f\u0d41\u0d02 \u0d2a\u0d31\u0d2f\u0d3e\u0d2e\u0d4b?"

    return-object p0

    .line 58
    :cond_2
    const-string p0, "\u0d15\u0d3e\u0d32\u0d3e\u0d35\u0d38\u0d4d\u0d25 \u0d07\u0d2a\u0d4d\u0d2a\u0d4b\u0d7e \u0d0e\u0d1f\u0d41\u0d15\u0d4d\u0d15\u0d3e\u0d7b \u0d2a\u0d31\u0d4d\u0d31\u0d3f\u0d2f\u0d3f\u0d32\u0d4d\u0d32. \u0d05\u0d7d\u0d2a\u0d4d\u0d2a\u0d38\u0d2e\u0d2f\u0d02 \u0d15\u0d34\u0d3f\u0d1e\u0d4d\u0d1e\u0d4d \u0d35\u0d40\u0d23\u0d4d\u0d1f\u0d41\u0d02 \u0d1a\u0d4b\u0d26\u0d3f\u0d15\u0d4d\u0d15\u0d3e\u0d2e\u0d4b?"

    return-object p0
.end method

.method public static fetch(Ljava/lang/String;Lcom/ajmal/ajuone/Weather$Cb;)V
    .locals 2

    .line 40
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Lcom/ajmal/ajuone/Weather$Cb;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 47
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 48
    return-void
.end method

.method public static fetchBlocking(Ljava/lang/String;)Ljava/lang/String;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 62
    if-eqz p0, :cond_1

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, "Alamcode"

    .line 63
    :goto_1
    nop

    .line 64
    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://geocoding-api.open-meteo.com/v1/search?name="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&count=10&language=en&format=json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 63
    invoke-static {v1}, Lcom/ajmal/ajuone/Weather;->getJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 65
    const-string v2, "results"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 66
    const-string v2, "place:"

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-eqz v3, :cond_10

    .line 69
    nop

    .line 70
    const/4 v3, 0x0

    move v4, v3

    :goto_2
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    const-string v6, ""

    if-ge v4, v5, :cond_3

    .line 71
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 72
    if-eqz v5, :cond_2

    const-string v7, "country_code"

    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "IN"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 73
    nop

    .line 74
    goto :goto_3

    .line 70
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    const/4 v5, 0x0

    .line 77
    :goto_3
    if-nez v5, :cond_4

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 78
    :cond_4
    if-eqz v5, :cond_f

    .line 79
    const-string v1, "latitude"

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v1, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    .line 80
    const-string v4, "longitude"

    invoke-virtual {v5, v4, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    .line 81
    const-string v4, "name"

    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 82
    const-string v4, "admin1"

    invoke-virtual {v5, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 83
    const-string v11, "country"

    invoke-virtual {v5, v11, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 85
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "https://api.open-meteo.com/v1/forecast?latitude="

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&longitude="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&current=temperature_2m,relative_humidity_2m,apparent_temperature,precipitation,weather_code,wind_speed_10m&daily=weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max&timezone=auto&forecast_days=2"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ajmal/ajuone/Weather;->getJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 90
    const-string v2, "current"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 91
    const-string v6, "daily"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 92
    if-eqz v2, :cond_e

    .line 94
    const-string v6, "temperature_2m"

    const-wide/high16 v9, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v2, v6, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    .line 95
    const-string v6, "apparent_temperature"

    invoke-virtual {v2, v6, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    .line 96
    const-string v6, "relative_humidity_2m"

    invoke-virtual {v2, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Math;->round(D)J

    move-result-wide v13

    long-to-int v6, v13

    .line 97
    const-string v13, "wind_speed_10m"

    invoke-virtual {v2, v13, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    .line 98
    const-string v15, "weather_code"

    invoke-virtual {v2, v15, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 100
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 101
    invoke-static {v0, v4, v5}, Lcom/ajmal/ajuone/Weather;->placeTitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\n\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    const-string v0, "\u0d07\u0d2a\u0d4d\u0d2a\u0d4b\u0d7e "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v11, v12}, Lcom/ajmal/ajuone/Weather;->round(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\u00b0C, "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2}, Lcom/ajmal/ajuone/Weather;->condition(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_5

    sub-double v11, v9, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    const-wide/high16 v18, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v11, v18

    if-ltz v0, :cond_5

    .line 104
    const-string v0, " \u0d05\u0d28\u0d41\u0d2d\u0d35\u0d2a\u0d4d\u0d2a\u0d46\u0d1f\u0d41\u0d28\u0d4d\u0d28\u0d24\u0d4d "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v9, v10}, Lcom/ajmal/ajuone/Weather;->round(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\u00b0C."

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    :cond_5
    const-string v0, "\n\u0d08\u0d7c\u0d2a\u0d4d\u0d2a\u0d02 "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "%, \u0d15\u0d3e\u0d31\u0d4d\u0d31\u0d4d "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v13, v14}, Lcom/ajmal/ajuone/Weather;->round(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " km/h."

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    if-eqz v1, :cond_d

    .line 109
    const-string v0, "temperature_2m_max"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 110
    const-string v5, "temperature_2m_min"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 111
    const-string v6, "precipitation_probability_max"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 112
    invoke-virtual {v1, v15}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 113
    const-string v8, "%"

    const-string v9, ", \u0d2e\u0d34 \u0d38\u0d3e\u0d27\u0d4d\u0d2f\u0d24 "

    const-string v10, ", \u0d15\u0d41\u0d31\u0d1e\u0d4d\u0d1e\u0d24\u0d4d "

    const-string v11, ", \u0d2a\u0d30\u0d2e\u0d3e\u0d35\u0d27\u0d3f "

    const-string v12, "\u00b0C"

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-lez v13, :cond_9

    .line 114
    const-string v13, "\n\n\u0d07\u0d28\u0d4d\u0d28\u0d4d: "

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    if-nez v1, :cond_6

    move v14, v2

    goto :goto_4

    :cond_6
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONArray;->optInt(II)I

    move-result v14

    :goto_4
    invoke-static {v14}, Lcom/ajmal/ajuone/Weather;->condition(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 115
    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-wide/16 v14, 0x0

    invoke-virtual {v0, v3, v14, v15}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Lcom/ajmal/ajuone/Weather;->round(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 116
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v13, 0x0

    if-nez v5, :cond_7

    goto :goto_5

    :cond_7
    invoke-virtual {v5, v13, v14, v15}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v18

    move-wide/from16 v14, v18

    :goto_5
    invoke-static {v14, v15}, Lcom/ajmal/ajuone/Weather;->round(D)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    if-eqz v6, :cond_8

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v6, v13, v13}, Lorg/json/JSONArray;->optInt(II)I

    move-result v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    :cond_8
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    :cond_9
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v13, 0x1

    if-le v3, v13, :cond_d

    .line 121
    const-string v3, "\n\u0d28\u0d3e\u0d33\u0d46: "

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v1, :cond_a

    goto :goto_6

    :cond_a
    invoke-virtual {v1, v13, v2}, Lorg/json/JSONArray;->optInt(II)I

    move-result v2

    :goto_6
    invoke-static {v2}, Lcom/ajmal/ajuone/Weather;->condition(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 122
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v13, v2, v3}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v14

    invoke-static {v14, v15}, Lcom/ajmal/ajuone/Weather;->round(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 123
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v5, :cond_b

    move-wide v1, v2

    goto :goto_7

    :cond_b
    invoke-virtual {v5, v13, v2, v3}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v1

    :goto_7
    invoke-static {v1, v2}, Lcom/ajmal/ajuone/Weather;->round(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    if-eqz v6, :cond_c

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v6, v13, v1}, Lorg/json/JSONArray;->optInt(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    :cond_c
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    :cond_d
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 92
    :cond_e
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "net:no current block"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 78
    :cond_f
    new-instance v1, Ljava/lang/Exception;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 67
    :cond_10
    new-instance v1, Ljava/lang/Exception;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static getJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 159
    nop

    .line 161
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 162
    const/16 v0, 0x2ee0

    :try_start_1
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 163
    const/16 v0, 0x3a98

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 164
    const-string v0, "User-Agent"

    const-string v1, "AjuOne/1.0.0 (Android)"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    const-string v0, "Accept"

    const-string v1, "application/json"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 167
    const/16 v1, 0xc8

    if-ne v0, v1, :cond_2

    .line 168
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 169
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 170
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 172
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 173
    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 174
    new-instance v0, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 176
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 174
    :cond_1
    return-object v0

    .line 167
    :cond_2
    :try_start_2
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "net:http "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 176
    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception p0

    move-object v5, v0

    move-object v0, p0

    move-object p0, v5

    :goto_1
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 177
    :cond_3
    throw v0
.end method

.method static synthetic lambda$fetch$0(Lcom/ajmal/ajuone/Weather$Cb;Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-interface {p0, p1}, Lcom/ajmal/ajuone/Weather$Cb;->onText(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$fetch$1(Lcom/ajmal/ajuone/Weather$Cb;Ljava/lang/Exception;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-static {p1, p2}, Lcom/ajmal/ajuone/Weather;->describe(Ljava/lang/Exception;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/ajmal/ajuone/Weather$Cb;->onError(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$fetch$2(Ljava/lang/String;Lcom/ajmal/ajuone/Weather$Cb;)V
    .locals 3

    .line 42
    :try_start_0
    invoke-static {p0}, Lcom/ajmal/ajuone/Weather;->fetchBlocking(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 43
    invoke-static {}, Lcom/ajmal/ajuone/Weather;->main()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1, v0}, Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda1;-><init>(Lcom/ajmal/ajuone/Weather$Cb;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    goto :goto_0

    .line 44
    :catch_0
    move-exception v0

    .line 45
    invoke-static {}, Lcom/ajmal/ajuone/Weather;->main()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1, v0, p0}, Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda2;-><init>(Lcom/ajmal/ajuone/Weather$Cb;Ljava/lang/Exception;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 47
    :goto_0
    return-void
.end method

.method private static main()Landroid/os/Handler;
    .locals 2

    .line 32
    sget-object v0, Lcom/ajmal/ajuone/Weather;->mainHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/ajmal/ajuone/Weather;->mainHandler:Landroid/os/Handler;

    .line 33
    :cond_0
    sget-object v0, Lcom/ajmal/ajuone/Weather;->mainHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public static placeFrom(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 233
    const-string v0, "Alamcode"

    if-nez p0, :cond_0

    return-object v0

    .line 234
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 235
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 236
    const-string v2, "weather in "

    const-string v3, "weather for "

    const-string v4, "weather at "

    const-string v5, "forecast for "

    const-string v6, "forecast in "

    const-string v7, "temperature in "

    const-string v8, "temperature at "

    const-string v9, "climate in "

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v2

    .line 238
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/16 v5, 0x8

    if-ge v4, v5, :cond_2

    aget-object v5, v2, v4

    .line 239
    invoke-virtual {v1, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    .line 240
    if-ltz v6, :cond_1

    .line 241
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v6, v0

    invoke-virtual {p0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 242
    invoke-static {p0}, Lcom/ajmal/ajuone/Weather;->cleanPlace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 238
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 245
    :cond_2
    const-string v2, " in "

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 246
    if-ltz v2, :cond_3

    .line 247
    add-int/lit8 v2, v2, 0x4

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 248
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {v2}, Lcom/ajmal/ajuone/Weather;->cleanPlace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 250
    :cond_3
    const-string v2, "\u0d2e\u0d34"

    const-string v4, "\u0d24\u0d3e\u0d2a\u0d28\u0d3f\u0d32"

    const-string v5, "\u0d15\u0d3e\u0d32\u0d3e\u0d35\u0d38\u0d4d\u0d25"

    filled-new-array {v5, v2, v4}, [Ljava/lang/String;

    move-result-object v2

    .line 251
    move v4, v3

    :goto_1
    const/4 v5, 0x3

    if-ge v4, v5, :cond_5

    aget-object v5, v2, v4

    .line 252
    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    .line 253
    if-ltz v6, :cond_4

    .line 254
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v6, v5

    invoke-virtual {p0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u0d07\u0d28\u0d4d\u0d28\u0d4d"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u0d0e\u0d19\u0d4d\u0d19\u0d28\u0d46"

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 255
    const-string v6, "\u0d09\u0d23\u0d4d\u0d1f\u0d4b"

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "?"

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 256
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4

    invoke-static {v5}, Lcom/ajmal/ajuone/Weather;->cleanPlace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 251
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 260
    :cond_5
    const-string v2, "weather"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 261
    if-lez v1, :cond_6

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ajmal/ajuone/Weather;->cleanPlace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 262
    :cond_6
    return-object v0
.end method

.method private static placeTitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/ajmal/ajuone/Weather;->titleCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 133
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, ", "

    if-nez v1, :cond_0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 134
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    :cond_1
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static round(D)Ljava/lang/String;
    .locals 1

    .line 154
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "-"

    return-object p0

    .line 155
    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static titleCase(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 140
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 141
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v3, 0x3

    if-le v0, v3, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 142
    :goto_0
    if-nez v0, :cond_2

    return-object p0

    .line 143
    :cond_2
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 145
    array-length v3, p0

    move v4, v2

    :goto_1
    if-ge v4, v3, :cond_5

    aget-object v5, p0, v4

    .line 146
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_2

    .line 147
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_4

    const/16 v6, 0x20

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 148
    :cond_4
    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 150
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 140
    :cond_6
    :goto_3
    const-string p0, ""

    return-object p0
.end method
