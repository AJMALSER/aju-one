.class public Lcom/ajmal/ajuone/UpdateManager;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ajmal/ajuone/UpdateManager$CheckCb;,
        Lcom/ajmal/ajuone/UpdateManager$Info;,
        Lcom/ajmal/ajuone/UpdateManager$DoneCb;,
        Lcom/ajmal/ajuone/UpdateManager$ProgressCb;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static canInstall(Landroid/content/Context;)Z
    .locals 2

    .line 168
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 169
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p0

    return p0

    .line 171
    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static check(Landroid/content/Context;Lcom/ajmal/ajuone/UpdateManager$CheckCb;)V
    .locals 2

    .line 47
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p0}, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda1;-><init>(Lcom/ajmal/ajuone/UpdateManager$CheckCb;Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 48
    return-void
.end method

.method public static checkBlocking(Landroid/content/Context;)Lcom/ajmal/ajuone/UpdateManager$Info;
    .locals 9

    .line 51
    const-string p0, ""

    new-instance v0, Lcom/ajmal/ajuone/UpdateManager$Info;

    invoke-direct {v0}, Lcom/ajmal/ajuone/UpdateManager$Info;-><init>()V

    .line 52
    nop

    .line 54
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "https://github.com/AJMALSER/aju-one/releases/latest/download/update.json?t="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 55
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 56
    const/16 v1, 0x2ee0

    :try_start_1
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 57
    const/16 v1, 0x3a98

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 58
    const-string v1, "User-Agent"

    const-string v3, "AjuOne/1.0.0 (Android)"

    invoke-virtual {v2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    const-string v1, "Cache-Control"

    const-string v3, "no-cache"

    invoke-virtual {v2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 61
    const/16 v3, 0xc8

    if-eq v1, v3, :cond_1

    .line 62
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Update server returned HTTP "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->error:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 63
    nop

    .line 81
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 63
    :cond_0
    return-object v0

    .line 65
    :cond_1
    :try_start_2
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 66
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 67
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 69
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, 0x0

    if-lez v5, :cond_2

    new-instance v7, Ljava/lang/String;

    const-string v8, "UTF-8"

    invoke-direct {v7, v3, v6, v5, v8}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 70
    :cond_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 71
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 72
    const-string v3, "versionCode"

    invoke-virtual {v1, v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->versionCode:I

    .line 73
    const-string v3, "versionName"

    invoke-virtual {v1, v3, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->versionName:Ljava/lang/String;

    .line 74
    const-string v3, "url"

    invoke-virtual {v1, v3, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->url:Ljava/lang/String;

    .line 75
    const-string v3, "notes"

    invoke-virtual {v1, v3, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->notes:Ljava/lang/String;

    .line 76
    const-string v3, "sha256"

    invoke-virtual {v1, v3, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->sha256:Ljava/lang/String;

    .line 77
    iget p0, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->versionCode:I

    const/4 v1, 0x3

    if-le p0, v1, :cond_3

    iget-object p0, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->url:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    const/4 v6, 0x1

    :cond_3
    iput-boolean v6, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->available:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 81
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_2

    :catchall_0
    move-exception p0

    move-object v1, v2

    goto :goto_3

    .line 78
    :catch_0
    move-exception p0

    move-object v1, v2

    goto :goto_1

    .line 81
    :catchall_1
    move-exception p0

    goto :goto_3

    .line 78
    :catch_1
    move-exception p0

    .line 79
    :goto_1
    :try_start_3
    const-string p0, "Could not reach the update server."

    iput-object p0, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->error:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 81
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 83
    :cond_4
    :goto_2
    return-object v0

    .line 81
    :goto_3
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 82
    :cond_5
    throw p0
.end method

.method public static download(Landroid/content/Context;Lcom/ajmal/ajuone/UpdateManager$Info;Lcom/ajmal/ajuone/UpdateManager$ProgressCb;Lcom/ajmal/ajuone/UpdateManager$DoneCb;)V
    .locals 2

    .line 87
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p3, p2}, Lcom/ajmal/ajuone/UpdateManager$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lcom/ajmal/ajuone/UpdateManager$Info;Lcom/ajmal/ajuone/UpdateManager$DoneCb;Lcom/ajmal/ajuone/UpdateManager$ProgressCb;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 141
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 142
    return-void
.end method

.method static hex([B)Ljava/lang/String;
    .locals 5

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 196
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 197
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static install(Landroid/content/Context;Ljava/io/File;)V
    .locals 2

    .line 187
    invoke-static {p1}, Lcom/ajmal/ajuone/InstallProvider;->uriFor(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 188
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 189
    const-string v1, "application/vnd.android.package-archive"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 190
    const p1, 0x10000001

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 191
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 192
    return-void
.end method

.method public static isGenuine(Landroid/content/Context;Ljava/io/File;)Z
    .locals 5

    .line 147
    const-string v0, "81840e5b1351e05f3f85f822736e7ac06f05cf30d51d8bb398893222c44cf653"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 148
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    if-lt v3, v4, :cond_0

    .line 149
    const/high16 v3, 0x8000000

    goto :goto_0

    .line 150
    :cond_0
    const/16 v3, 0x40

    .line 151
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1, v3}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 152
    if-eqz p1, :cond_5

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    iget-object v2, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_2

    .line 153
    :cond_1
    const-string p0, ""

    .line 154
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "SHA-256"

    if-lt v2, v4, :cond_3

    :try_start_1
    iget-object v2, p1, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz v2, :cond_3

    .line 155
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p1}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p1

    .line 156
    if-eqz p1, :cond_2

    array-length v2, p1

    if-lez v2, :cond_2

    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p0

    aget-object p1, p1, v1

    invoke-virtual {p1}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/ajmal/ajuone/UpdateManager;->hex([B)Ljava/lang/String;

    move-result-object p0

    .line 157
    :cond_2
    goto :goto_1

    :cond_3
    iget-object v2, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz v2, :cond_2

    iget-object v2, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v2, v2

    if-lez v2, :cond_2

    .line 158
    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p0

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    aget-object p1, p1, v1

    invoke-virtual {p1}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/ajmal/ajuone/UpdateManager;->hex([B)Ljava/lang/String;

    move-result-object p0

    .line 160
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 161
    :cond_4
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return p0

    .line 152
    :cond_5
    :goto_2
    return v1

    .line 162
    :catch_0
    move-exception p0

    .line 163
    return v1
.end method

.method static synthetic lambda$check$0(Lcom/ajmal/ajuone/UpdateManager$CheckCb;Landroid/content/Context;)V
    .locals 0

    .line 47
    invoke-static {p1}, Lcom/ajmal/ajuone/UpdateManager;->checkBlocking(Landroid/content/Context;)Lcom/ajmal/ajuone/UpdateManager$Info;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/ajmal/ajuone/UpdateManager$CheckCb;->onResult(Lcom/ajmal/ajuone/UpdateManager$Info;)V

    return-void
.end method

.method static synthetic lambda$download$1(Landroid/content/Context;Lcom/ajmal/ajuone/UpdateManager$Info;Lcom/ajmal/ajuone/UpdateManager$DoneCb;Lcom/ajmal/ajuone/UpdateManager$ProgressCb;)V
    .locals 21

    .line 88
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 89
    nop

    .line 91
    const/4 v2, 0x0

    move-object/from16 v3, p0

    :try_start_0
    invoke-virtual {v3, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 92
    if-nez v4, :cond_0

    :try_start_1
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 139
    :catchall_0
    move-exception v0

    goto/16 :goto_8

    .line 136
    :catch_0
    move-exception v0

    move-object v3, v2

    goto/16 :goto_6

    .line 93
    :cond_0
    :goto_0
    :try_start_2
    new-instance v3, Ljava/io/File;

    const-string v5, "updates"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 94
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-nez v4, :cond_1

    :try_start_3
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 95
    :cond_1
    :try_start_4
    new-instance v4, Ljava/io/File;

    iget-object v5, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v5, :cond_2

    :try_start_5
    const-string v5, "update"
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    :cond_2
    :try_start_6
    iget-object v5, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->versionName:Ljava/lang/String;

    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "AjuOne-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".apk"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 96
    new-instance v3, Ljava/net/URL;

    iget-object v5, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->url:Ljava/lang/String;

    invoke-direct {v3, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 97
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 98
    const/16 v5, 0x3a98

    :try_start_7
    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 99
    const v5, 0xea60

    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 100
    const-string v5, "User-Agent"

    const-string v6, "AjuOne/1.0.0 (Android)"

    invoke-virtual {v3, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 102
    const/16 v6, 0xc8

    if-eq v5, v6, :cond_4

    .line 103
    :try_start_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Download failed (HTTP "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ")."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Lcom/ajmal/ajuone/UpdateManager$DoneCb;->onDone(Ljava/io/File;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 139
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 104
    :cond_3
    return-void

    .line 136
    :catch_1
    move-exception v0

    goto/16 :goto_6

    .line 106
    :cond_4
    :try_start_9
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v5

    int-to-long v12, v5

    .line 107
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    .line 108
    new-instance v14, Ljava/io/FileOutputStream;

    invoke-direct {v14, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 109
    const-string v6, "SHA-256"

    invoke-static {v6}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v15

    .line 110
    const/16 v6, 0x4000

    new-array v10, v6, [B

    .line 111
    nop

    .line 113
    const/16 v16, -0x1

    const-wide/16 v17, 0x0

    move/from16 v8, v16

    move-wide/from16 v6, v17

    .line 114
    :goto_2
    invoke-virtual {v5, v10}, Ljava/io/InputStream;->read([B)I

    move-result v9

    if-lez v9, :cond_7

    .line 115
    const/4 v11, 0x0

    invoke-virtual {v14, v10, v11, v9}, Ljava/io/FileOutputStream;->write([BII)V

    .line 116
    invoke-virtual {v15, v10, v11, v9}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 117
    move-object/from16 p0, v3

    int-to-long v2, v9

    add-long/2addr v2, v6

    .line 118
    cmp-long v6, v12, v17

    if-lez v6, :cond_5

    const-wide/16 v6, 0x64

    mul-long/2addr v6, v2

    :try_start_a
    div-long/2addr v6, v12

    long-to-int v6, v6

    move v11, v6

    goto :goto_3

    :cond_5
    move/from16 v11, v16

    .line 119
    :goto_3
    if-eq v11, v8, :cond_6

    .line 120
    nop

    .line 121
    move-object/from16 v6, p3

    move v7, v11

    move-wide v8, v2

    move-object/from16 v19, v10

    move/from16 v20, v11

    move-wide v10, v12

    invoke-interface/range {v6 .. v11}, Lcom/ajmal/ajuone/UpdateManager$ProgressCb;->onProgress(IJJ)V

    move/from16 v8, v20

    goto :goto_4

    .line 119
    :cond_6
    move-object/from16 v19, v10

    .line 123
    :goto_4
    move-wide v6, v2

    move-object/from16 v10, v19

    const/4 v2, 0x0

    move-object/from16 v3, p0

    goto :goto_2

    .line 124
    :cond_7
    move-object/from16 p0, v3

    invoke-virtual {v14}, Ljava/io/FileOutputStream;->flush()V

    .line 125
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V

    .line 126
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 127
    iget-object v2, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->sha256:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    .line 128
    invoke-virtual {v15}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v2

    invoke-static {v2}, Lcom/ajmal/ajuone/UpdateManager;->hex([B)Ljava/lang/String;

    move-result-object v2

    .line 129
    iget-object v0, v0, Lcom/ajmal/ajuone/UpdateManager$Info;->sha256:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 130
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 131
    const-string v0, "The downloaded file did not match its checksum. Nothing was installed."

    const/4 v2, 0x0

    invoke-interface {v1, v2, v0}, Lcom/ajmal/ajuone/UpdateManager$DoneCb;->onDone(Ljava/io/File;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 139
    if-eqz p0, :cond_8

    invoke-virtual/range {p0 .. p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 132
    :cond_8
    return-void

    .line 135
    :cond_9
    const/4 v2, 0x0

    :try_start_b
    invoke-interface {v1, v4, v2}, Lcom/ajmal/ajuone/UpdateManager$DoneCb;->onDone(Ljava/io/File;Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 139
    if-eqz p0, :cond_a

    invoke-virtual/range {p0 .. p0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_7

    :catchall_1
    move-exception v0

    goto :goto_5

    .line 136
    :catch_2
    move-exception v0

    move-object/from16 v3, p0

    goto :goto_6

    .line 139
    :catchall_2
    move-exception v0

    move-object/from16 p0, v3

    :goto_5
    move-object/from16 v2, p0

    goto :goto_8

    .line 136
    :catch_3
    move-exception v0

    move-object/from16 p0, v3

    goto :goto_6

    .line 139
    :catchall_3
    move-exception v0

    const/4 v2, 0x0

    goto :goto_8

    .line 136
    :catch_4
    move-exception v0

    const/4 v3, 0x0

    .line 137
    :goto_6
    :try_start_c
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Download failed: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-interface {v1, v2, v0}, Lcom/ajmal/ajuone/UpdateManager$DoneCb;->onDone(Ljava/io/File;Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 139
    if-eqz v3, :cond_a

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 141
    :cond_a
    :goto_7
    return-void

    .line 139
    :catchall_4
    move-exception v0

    move-object v2, v3

    :goto_8
    if-eqz v2, :cond_b

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 140
    :cond_b
    throw v0
.end method

.method public static openInstallPermission(Landroid/content/Context;)V
    .locals 5

    .line 175
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 177
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    .line 178
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 179
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 180
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 182
    goto :goto_0

    .line 181
    :catch_0
    move-exception p0

    .line 184
    :cond_0
    :goto_0
    return-void
.end method
