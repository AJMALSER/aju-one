.class public Lcom/ajmal/ajuone/ApiClient;
.super Ljava/lang/Object;
.source "ApiClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ajmal/ajuone/ApiClient$Health;,
        Lcom/ajmal/ajuone/ApiClient$ChatListener;
    }
.end annotation


# static fields
.field public static final DEFAULT_BASE:Ljava/lang/String; = "https://aju-api.wddgrt.workers.dev/v1"

.field public static final ERR_AUTH:Ljava/lang/String; = "auth"

.field public static final ERR_CANCELLED:Ljava/lang/String; = "cancelled"

.field public static final ERR_CONFIG:Ljava/lang/String; = "config"

.field public static final ERR_GATEWAY:Ljava/lang/String; = "gateway"

.field public static final ERR_LIMIT:Ljava/lang/String; = "limit"

.field public static final ERR_NETWORK:Ljava/lang/String; = "network"

.field public static final ERR_NOTFOUND:Ljava/lang/String; = "notfound"

.field public static final ERR_PARSE:Ljava/lang/String; = "parse"

.field public static final ERR_SERVER:Ljava/lang/String; = "server"

.field public static final ERR_TIMEOUT:Ljava/lang/String; = "timeout"

.field public static final USER_AGENT:Ljava/lang/String; = "AjuOne/1.0.0 (Android)"


# instance fields
.field private volatile active:Ljava/net/HttpURLConnection;

.field private volatile cancelled:Z

.field private final key:Ljava/lang/String;

.field private final root:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    invoke-static {p1}, Lcom/ajmal/ajuone/ApiClient;->normalizeRoot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ajmal/ajuone/ApiClient;->root:Ljava/lang/String;

    .line 61
    if-nez p2, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/ajmal/ajuone/ApiClient;->key:Ljava/lang/String;

    .line 62
    return-void
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 371
    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 372
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xc8

    if-le v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static codeFor(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 312
    const/16 v0, 0x191

    const-string v1, "auth"

    if-ne p0, v0, :cond_0

    return-object v1

    .line 313
    :cond_0
    const/16 v0, 0x193

    if-ne p0, v0, :cond_4

    .line 314
    if-nez p1, :cond_1

    const-string p0, ""

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 315
    :goto_0
    const-string p1, "1010"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "browser_signature"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "just a moment"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    .line 316
    :cond_2
    return-object v1

    .line 315
    :cond_3
    :goto_1
    const-string p0, "gateway"

    return-object p0

    .line 318
    :cond_4
    const/16 p1, 0x194

    if-ne p0, p1, :cond_5

    const-string p0, "notfound"

    return-object p0

    .line 319
    :cond_5
    const/16 p1, 0x1ad

    if-ne p0, p1, :cond_6

    const-string p0, "limit"

    return-object p0

    .line 320
    :cond_6
    const-string p0, "server"

    return-object p0
.end method

.method public static describe(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 326
    invoke-static {p1}, Lcom/ajmal/ajuone/ApiClient;->extractMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 327
    sparse-switch p0, :sswitch_data_0

    .line 342
    const/16 p1, 0x1f4

    if-lt p0, p1, :cond_5

    .line 343
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    const-string v0, "The API had a problem on its side. Try again in a moment."

    goto :goto_1

    .line 340
    :sswitch_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string v0, "Daily limit reached on this API key. Try again later."

    :cond_0
    return-object v0

    .line 338
    :sswitch_1
    const-string p0, "The API address was not found. Check the Base URL in Settings."

    return-object p0

    .line 333
    :sswitch_2
    const/16 p0, 0x193

    invoke-static {p0, p1}, Lcom/ajmal/ajuone/ApiClient;->codeFor(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "gateway"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 334
    const-string p0, "The API gateway blocked this request (Cloudflare 1010). Try again on mobile data or another network."

    return-object p0

    .line 336
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string v0, "The API refused the key. Paste the current device key in Settings."

    :cond_2
    return-object v0

    .line 329
    :sswitch_3
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 330
    const-string p0, "The API key was rejected. Paste the current device key in Settings."

    goto :goto_0

    .line 331
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " (check the device key in Settings)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 329
    :goto_0
    return-object p0

    .line 343
    :cond_4
    :goto_1
    return-object v0

    .line 345
    :cond_5
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "The API returned HTTP "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_6
    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x191 -> :sswitch_3
        0x193 -> :sswitch_2
        0x194 -> :sswitch_1
        0x1ad -> :sswitch_0
    .end sparse-switch
.end method

.method private static extractMessage(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 350
    const-string v0, "error"

    const-string v1, ""

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_2

    .line 352
    :cond_0
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 353
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 354
    const-string v4, "message"

    if-eqz v3, :cond_1

    .line 355
    :try_start_1
    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 356
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-static {v3}, Lcom/ajmal/ajuone/ApiClient;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 358
    :cond_1
    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 359
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {v0}, Lcom/ajmal/ajuone/ApiClient;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 360
    :cond_2
    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 361
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {v0}, Lcom/ajmal/ajuone/ApiClient;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 362
    :cond_3
    const-string v0, "detail"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 363
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-static {v0}, Lcom/ajmal/ajuone/ApiClient;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object p0

    .line 365
    :cond_4
    goto :goto_0

    .line 364
    :catch_0
    move-exception v0

    .line 366
    :goto_0
    const-string v0, "<html"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "<!doctype"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_1

    .line 367
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xa0

    if-le v0, v1, :cond_6

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_6
    invoke-static {p0}, Lcom/ajmal/ajuone/ApiClient;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 366
    :cond_7
    :goto_1
    return-object v1

    .line 350
    :cond_8
    :goto_2
    return-object v1
.end method

.method public static normalizeRoot(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 86
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 87
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "https://aju-api.wddgrt.workers.dev/v1"

    return-object p0

    .line 88
    :cond_1
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 89
    :cond_2
    :goto_1
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 90
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 91
    const-string v3, "/v1"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 92
    :cond_4
    :goto_2
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 93
    :cond_5
    return-object p0
.end method

.method private open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lcom/ajmal/ajuone/ApiClient;->root:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 98
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    .line 99
    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 100
    const/16 p2, 0x3a98

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 101
    const p2, 0x1d4c0

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 102
    const-string p2, "User-Agent"

    const-string v0, "AjuOne/1.0.0 (Android)"

    invoke-virtual {p1, p2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    const-string p2, "Accept"

    const-string v0, "application/json, text/event-stream"

    invoke-virtual {p1, p2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    iget-object p2, p0, Lcom/ajmal/ajuone/ApiClient;->key:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/ajmal/ajuone/ApiClient;->key:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bearer "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "Authorization"

    invoke-virtual {p1, v0, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    :cond_0
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 106
    return-object p1
.end method

.method private parseWhole(Ljava/lang/String;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V
    .locals 4

    .line 289
    const-string v0, "answer"

    const-string v1, "parse"

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 291
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, ""

    if-eqz p1, :cond_0

    .line 292
    :try_start_1
    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "steps"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onDone(Ljava/lang/String;Lorg/json/JSONArray;)V

    .line 293
    return-void

    .line 295
    :cond_0
    const-string p1, "choices"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 296
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 297
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    .line 298
    const/4 v0, 0x0

    if-nez p1, :cond_1

    move-object p1, v0

    goto :goto_0

    :cond_1
    const-string v2, "message"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 299
    :goto_0
    if-nez p1, :cond_2

    :goto_1
    goto :goto_2

    :cond_2
    const-string v2, "content"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 300
    :goto_2
    invoke-interface {p2, v3, v0}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onDone(Ljava/lang/String;Lorg/json/JSONArray;)V

    .line 301
    return-void

    .line 303
    :cond_3
    const-string p1, "The API answered without any text."

    invoke-interface {p2, v1, p1}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 306
    goto :goto_3

    .line 304
    :catch_0
    move-exception p1

    .line 305
    const-string p1, "The API answered in an unexpected format."

    invoke-interface {p2, v1, p1}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onError(Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    :goto_3
    return-void
.end method

.method private postChat(Ljava/lang/String;Lorg/json/JSONObject;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V
    .locals 4

    .line 210
    const-string v0, "network"

    iget-object v1, p0, Lcom/ajmal/ajuone/ApiClient;->key:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 211
    const-string p1, "auth"

    const-string p2, "No API key saved yet. Open Settings and paste your device key."

    invoke-interface {p3, p1, p2}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onError(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    return-void

    .line 214
    :cond_0
    nop

    .line 215
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ajmal/ajuone/ApiClient;->cancelled:Z

    .line 217
    const/4 v1, 0x0

    :try_start_0
    const-string v2, "POST"

    invoke-direct {p0, p1, v2}, Lcom/ajmal/ajuone/ApiClient;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p1
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 218
    :try_start_1
    iput-object p1, p0, Lcom/ajmal/ajuone/ApiClient;->active:Ljava/net/HttpURLConnection;

    .line 219
    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 220
    const-string v2, "Content-Type"

    const-string v3, "application/json; charset=utf-8"

    invoke-virtual {p1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 222
    array-length v2, p2

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 223
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    .line 224
    invoke-virtual {v2, p2}, Ljava/io/OutputStream;->write([B)V

    .line 225
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 226
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 228
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 229
    const/16 v2, 0xc8

    const-string v3, ""

    if-eq p2, v2, :cond_3

    .line 230
    :try_start_2
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v2

    .line 231
    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lcom/ajmal/ajuone/ApiClient;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    .line 232
    :goto_0
    invoke-static {p2, v3}, Lcom/ajmal/ajuone/ApiClient;->codeFor(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v3}, Lcom/ajmal/ajuone/ApiClient;->describe(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, v2, p2}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/net/UnknownHostException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 254
    iput-object v1, p0, Lcom/ajmal/ajuone/ApiClient;->active:Ljava/net/HttpURLConnection;

    .line 255
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 233
    :cond_2
    return-void

    .line 235
    :cond_3
    :try_start_3
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 236
    :goto_1
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 237
    const-string v2, "event-stream"

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 238
    invoke-direct {p0, p2, p3}, Lcom/ajmal/ajuone/ApiClient;->readStream(Ljava/io/InputStream;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V

    goto :goto_2

    .line 240
    :cond_5
    invoke-static {p2}, Lcom/ajmal/ajuone/ApiClient;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p2

    .line 241
    invoke-direct {p0, p2, p3}, Lcom/ajmal/ajuone/ApiClient;->parseWhole(Ljava/lang/String;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V
    :try_end_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/net/UnknownHostException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 254
    :goto_2
    iput-object v1, p0, Lcom/ajmal/ajuone/ApiClient;->active:Ljava/net/HttpURLConnection;

    .line 255
    if-eqz p1, :cond_7

    goto :goto_7

    .line 247
    :catch_0
    move-exception p2

    goto :goto_3

    .line 245
    :catch_1
    move-exception p2

    goto :goto_5

    .line 243
    :catch_2
    move-exception p2

    goto :goto_6

    .line 254
    :catchall_0
    move-exception p2

    move-object p1, v1

    goto :goto_8

    .line 247
    :catch_3
    move-exception p2

    move-object p1, v1

    .line 248
    :goto_3
    :try_start_4
    iget-boolean v2, p0, Lcom/ajmal/ajuone/ApiClient;->cancelled:Z

    if-eqz v2, :cond_6

    .line 249
    const-string p2, "cancelled"

    const-string v0, "Stopped."

    invoke-interface {p3, p2, v0}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onError(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 251
    :cond_6
    invoke-static {p2}, Lcom/ajmal/ajuone/ApiClient;->shortMessage(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, v0, p2}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 254
    :goto_4
    iput-object v1, p0, Lcom/ajmal/ajuone/ApiClient;->active:Ljava/net/HttpURLConnection;

    .line 255
    if-eqz p1, :cond_7

    goto :goto_7

    .line 245
    :catch_4
    move-exception p1

    move-object p1, v1

    .line 246
    :goto_5
    :try_start_5
    const-string p2, "No internet connection. Check the phone\'s network and try again."

    invoke-interface {p3, v0, p2}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 254
    iput-object v1, p0, Lcom/ajmal/ajuone/ApiClient;->active:Ljava/net/HttpURLConnection;

    .line 255
    if-eqz p1, :cond_7

    goto :goto_7

    .line 243
    :catch_5
    move-exception p1

    move-object p1, v1

    .line 244
    :goto_6
    :try_start_6
    const-string p2, "timeout"

    const-string v0, "The API did not answer in time. Try again."

    invoke-interface {p3, p2, v0}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 254
    iput-object v1, p0, Lcom/ajmal/ajuone/ApiClient;->active:Ljava/net/HttpURLConnection;

    .line 255
    if-eqz p1, :cond_7

    :goto_7
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 257
    :cond_7
    return-void

    .line 254
    :catchall_1
    move-exception p2

    :goto_8
    iput-object v1, p0, Lcom/ajmal/ajuone/ApiClient;->active:Ljava/net/HttpURLConnection;

    .line 255
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 256
    :cond_8
    throw p2
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 111
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 113
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 114
    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0
.end method

.method private readStream(Ljava/io/InputStream;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 260
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 261
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 263
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 264
    const-string v2, "data:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 265
    :cond_1
    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 266
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 267
    :cond_2
    const-string v2, "[DONE]"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    .line 270
    :cond_3
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 273
    nop

    .line 274
    const-string v1, "choices"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 275
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_4

    goto :goto_0

    .line 276
    :cond_4
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 277
    if-nez v1, :cond_5

    goto :goto_0

    .line 278
    :cond_5
    const-string v2, "delta"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 279
    const-string v2, ""

    if-nez v1, :cond_6

    goto :goto_1

    :cond_6
    const-string v3, "content"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 280
    :goto_1
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_0

    .line 281
    :cond_7
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    invoke-interface {p2, v2}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onDelta(Ljava/lang/String;)V

    .line 283
    goto :goto_0

    .line 271
    :catch_0
    move-exception v1

    .line 272
    goto :goto_0

    .line 284
    :cond_8
    :goto_2
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p2, p1, v0}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onDone(Ljava/lang/String;Lorg/json/JSONArray;)V

    .line 285
    return-void
.end method

.method private static shortMessage(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 2

    .line 376
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 377
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 378
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0x78

    if-le p0, v1, :cond_1

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0

    .line 377
    :cond_2
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public agent(Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;",
            "Lcom/ajmal/ajuone/ApiClient$ChatListener;",
            ")V"
        }
    .end annotation

    .line 198
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 200
    :try_start_0
    const-string v1, "model"

    const-string v2, "aju-one"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 201
    const-string v1, "messages"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 205
    nop

    .line 206
    const-string p1, "/v1/agent"

    invoke-direct {p0, p1, v0, p2}, Lcom/ajmal/ajuone/ApiClient;->postChat(Ljava/lang/String;Lorg/json/JSONObject;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V

    .line 207
    return-void

    .line 202
    :catch_0
    move-exception p1

    .line 203
    const-string p1, "config"

    const-string v0, "Could not prepare the request."

    invoke-interface {p2, p1, v0}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onError(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    return-void
.end method

.method public cancel()V
    .locals 1

    .line 70
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ajmal/ajuone/ApiClient;->cancelled:Z

    .line 71
    iget-object v0, p0, Lcom/ajmal/ajuone/ApiClient;->active:Ljava/net/HttpURLConnection;

    .line 72
    if-eqz v0, :cond_0

    .line 74
    :try_start_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    goto :goto_0

    .line 75
    :catch_0
    move-exception v0

    .line 78
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ajmal/ajuone/ApiClient;->active:Ljava/net/HttpURLConnection;

    .line 79
    return-void
.end method

.method public chat(Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;",
            "Lcom/ajmal/ajuone/ApiClient$ChatListener;",
            ")V"
        }
    .end annotation

    .line 185
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 187
    :try_start_0
    const-string v1, "model"

    const-string v2, "aju-one"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 188
    const-string v1, "stream"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 189
    const-string v1, "messages"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 193
    nop

    .line 194
    const-string p1, "/v1/chat/completions"

    invoke-direct {p0, p1, v0, p2}, Lcom/ajmal/ajuone/ApiClient;->postChat(Ljava/lang/String;Lorg/json/JSONObject;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V

    .line 195
    return-void

    .line 190
    :catch_0
    move-exception p1

    .line 191
    const-string p1, "config"

    const-string v0, "Could not prepare the request."

    invoke-interface {p2, p1, v0}, Lcom/ajmal/ajuone/ApiClient$ChatListener;->onError(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    return-void
.end method

.method public hasKey()Z
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/ajmal/ajuone/ApiClient;->key:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public health()Lcom/ajmal/ajuone/ApiClient$Health;
    .locals 8

    .line 120
    new-instance v0, Lcom/ajmal/ajuone/ApiClient$Health;

    invoke-direct {v0}, Lcom/ajmal/ajuone/ApiClient$Health;-><init>()V

    .line 121
    nop

    .line 123
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "/health"

    const-string v4, "GET"

    invoke-direct {p0, v3, v4}, Lcom/ajmal/ajuone/ApiClient;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v2

    .line 124
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    iput v3, v0, Lcom/ajmal/ajuone/ApiClient$Health;->httpCode:I

    .line 125
    iget v3, v0, Lcom/ajmal/ajuone/ApiClient$Health;->httpCode:I

    const/16 v4, 0x190

    if-lt v3, v4, :cond_0

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    :goto_0
    const-string v4, ""

    if-nez v3, :cond_1

    move-object v3, v4

    goto :goto_1

    :cond_1
    :try_start_1
    invoke-static {v3}, Lcom/ajmal/ajuone/ApiClient;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    .line 127
    :goto_1
    iget v5, v0, Lcom/ajmal/ajuone/ApiClient$Health;->httpCode:I

    const/16 v6, 0xc8

    if-ne v5, v6, :cond_3

    .line 128
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 129
    const-string v6, "ok"

    const/4 v7, 0x1

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, v0, Lcom/ajmal/ajuone/ApiClient$Health;->ok:Z

    .line 130
    const-string v6, "model"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Lcom/ajmal/ajuone/ApiClient$Health;->model:Ljava/lang/String;

    .line 131
    const-string v6, "service"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/ajmal/ajuone/ApiClient$Health;->service:Ljava/lang/String;

    .line 132
    iget-boolean v4, v0, Lcom/ajmal/ajuone/ApiClient$Health;->ok:Z

    if-nez v4, :cond_2

    iget v4, v0, Lcom/ajmal/ajuone/ApiClient$Health;->httpCode:I

    invoke-static {v4, v3}, Lcom/ajmal/ajuone/ApiClient;->describe(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/ajmal/ajuone/ApiClient$Health;->error:Ljava/lang/String;

    .line 133
    :cond_2
    goto :goto_2

    .line 134
    :cond_3
    iput-boolean v1, v0, Lcom/ajmal/ajuone/ApiClient$Health;->ok:Z

    .line 135
    iget v4, v0, Lcom/ajmal/ajuone/ApiClient$Health;->httpCode:I

    invoke-static {v4, v3}, Lcom/ajmal/ajuone/ApiClient;->describe(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/ajmal/ajuone/ApiClient$Health;->error:Ljava/lang/String;
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 150
    :goto_2
    if-eqz v2, :cond_4

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_5

    .line 146
    :catch_0
    move-exception v3

    .line 147
    :try_start_2
    iput-boolean v1, v0, Lcom/ajmal/ajuone/ApiClient$Health;->ok:Z

    .line 148
    const-string v1, "The API answered in an unexpected format."

    iput-object v1, v0, Lcom/ajmal/ajuone/ApiClient$Health;->error:Ljava/lang/String;

    .line 150
    if-eqz v2, :cond_4

    :goto_3
    goto :goto_4

    .line 143
    :catch_1
    move-exception v3

    .line 144
    iput-boolean v1, v0, Lcom/ajmal/ajuone/ApiClient$Health;->ok:Z

    .line 145
    invoke-static {v3}, Lcom/ajmal/ajuone/ApiClient;->shortMessage(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot reach the API: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ajmal/ajuone/ApiClient$Health;->error:Ljava/lang/String;

    .line 150
    if-eqz v2, :cond_4

    goto :goto_3

    .line 140
    :catch_2
    move-exception v3

    .line 141
    iput-boolean v1, v0, Lcom/ajmal/ajuone/ApiClient$Health;->ok:Z

    .line 142
    const-string v1, "Cannot reach the API. Check the phone\'s internet connection."

    iput-object v1, v0, Lcom/ajmal/ajuone/ApiClient$Health;->error:Ljava/lang/String;

    .line 150
    if-eqz v2, :cond_4

    goto :goto_4

    .line 137
    :catch_3
    move-exception v3

    .line 138
    iput-boolean v1, v0, Lcom/ajmal/ajuone/ApiClient$Health;->ok:Z

    .line 139
    const-string v1, "The API did not answer in time."

    iput-object v1, v0, Lcom/ajmal/ajuone/ApiClient$Health;->error:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 150
    if-eqz v2, :cond_4

    :goto_4
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 152
    :cond_4
    return-object v0

    .line 150
    :goto_5
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 151
    :cond_5
    throw v0
.end method

.method public models()Ljava/lang/String;
    .locals 9

    .line 157
    nop

    .line 159
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "/v1/models"

    const-string v2, "GET"

    invoke-direct {p0, v1, v2}, Lcom/ajmal/ajuone/ApiClient;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 160
    :try_start_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 161
    const/16 v3, 0x190

    if-lt v2, v3, :cond_0

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 162
    :goto_0
    const-string v4, ""

    if-nez v3, :cond_1

    move-object v3, v4

    goto :goto_1

    :cond_1
    :try_start_2
    invoke-static {v3}, Lcom/ajmal/ajuone/ApiClient;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 163
    :goto_1
    const/16 v5, 0xc8

    if-eq v2, v5, :cond_3

    .line 178
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 163
    :cond_2
    return-object v0

    .line 164
    :cond_3
    :try_start_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 165
    const-string v3, "data"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 166
    if-eqz v2, :cond_9

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_4

    goto :goto_4

    .line 167
    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 168
    const/4 v4, 0x0

    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_7

    .line 169
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 170
    if-nez v5, :cond_5

    goto :goto_3

    .line 171
    :cond_5
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_6

    const-string v6, ", "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    :cond_6
    const-string v6, "id"

    const-string v7, "?"

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 174
    :cond_7
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 178
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 174
    :cond_8
    return-object v0

    .line 178
    :cond_9
    :goto_4
    if-eqz v1, :cond_a

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 166
    :cond_a
    return-object v4

    .line 178
    :catchall_0
    move-exception v0

    goto :goto_5

    .line 175
    :catch_0
    move-exception v2

    goto :goto_6

    .line 178
    :catchall_1
    move-exception v1

    move-object v8, v1

    move-object v1, v0

    move-object v0, v8

    :goto_5
    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 179
    :cond_b
    throw v0

    .line 175
    :catch_1
    move-exception v1

    move-object v1, v0

    .line 176
    :goto_6
    nop

    .line 178
    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 176
    :cond_c
    return-object v0
.end method

.method public root()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/ajmal/ajuone/ApiClient;->root:Ljava/lang/String;

    return-object v0
.end method
