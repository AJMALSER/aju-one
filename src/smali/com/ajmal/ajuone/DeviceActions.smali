.class public final Lcom/ajmal/ajuone/DeviceActions;
.super Ljava/lang/Object;
.source "DeviceActions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ajmal/ajuone/DeviceActions$Command;
    }
.end annotation


# static fields
.field public static final ALARM:I = 0x2

.field public static final CALL:I = 0x4

.field private static final HOUR_DUR:Ljava/util/regex/Pattern;

.field private static final HOUR_PAT:Ljava/util/regex/Pattern;

.field private static final MIN_PAT:Ljava/util/regex/Pattern;

.field public static final OPEN:I = 0x5

.field private static final SEC_PAT:Ljava/util/regex/Pattern;

.field public static final TIMER:I = 0x3

.field private static final TIME_PAT:Ljava/util/regex/Pattern;

.field public static final TORCH:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    const-string v0, "(\\d{1,2})[:.](\\d{2})\\s*(am|pm|\u0d0e\u0d0e\u0d02|\u0d2a\u0d3f\u0d0e\u0d02)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/ajmal/ajuone/DeviceActions;->TIME_PAT:Ljava/util/regex/Pattern;

    .line 46
    const-string v0, "(\\d{1,2})\\s*(am|pm|\u0d0e\u0d0e\u0d02|\u0d2a\u0d3f\u0d0e\u0d02)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/ajmal/ajuone/DeviceActions;->HOUR_PAT:Ljava/util/regex/Pattern;

    .line 47
    const-string v0, "(\\d{1,3})\\s*(min|mins|minute|minutes|\u0d2e\u0d3f\u0d28\u0d3f\u0d31\u0d4d\u0d31\u0d4d|\u0d2e\u0d3f\u0d28\u0d3f\u0d1f\u0d4d\u0d1f\u0d4d)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/ajmal/ajuone/DeviceActions;->MIN_PAT:Ljava/util/regex/Pattern;

    .line 48
    const-string v0, "(\\d{1,2})\\s*(hour|hours|\u0d2e\u0d23\u0d3f\u0d15\u0d4d\u0d15\u0d42\u0d7c)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/ajmal/ajuone/DeviceActions;->HOUR_DUR:Ljava/util/regex/Pattern;

    .line 49
    const-string v0, "(\\d{1,4})\\s*(sec|secs|second|seconds|\u0d38\u0d46\u0d15\u0d4d\u0d15\u0d7b\u0d21\u0d4d)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/ajmal/ajuone/DeviceActions;->SEC_PAT:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    return-void
.end method

.method private static alarm(Landroid/app/Activity;II)Ljava/lang/String;
    .locals 3

    .line 207
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SET_ALARM"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 208
    const-string v1, "android.intent.extra.alarm.HOUR"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 209
    const-string v1, "android.intent.extra.alarm.MINUTES"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 210
    const-string v1, "android.intent.extra.alarm.SKIP_UI"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 211
    const-string v1, "android.intent.extra.alarm.MESSAGE"

    const-string v2, "Aju One"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 212
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_0

    .line 213
    const-string p0, "\u0d08 \u0d2b\u0d4b\u0d23\u0d3f\u0d7d \u0d05\u0d32\u0d3e\u0d31\u0d02 \u0d38\u0d4d\u0d35\u0d40\u0d15\u0d30\u0d3f\u0d15\u0d4d\u0d15\u0d41\u0d28\u0d4d\u0d28 \u0d15\u0d4d\u0d32\u0d4b\u0d15\u0d4d\u0d15\u0d4d \u0d06\u0d2a\u0d4d\u0d2a\u0d4d \u0d07\u0d32\u0d4d\u0d32."

    return-object p0

    .line 215
    :cond_0
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 216
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 217
    invoke-static {p1, p2}, Lcom/ajmal/ajuone/DeviceActions;->formatTimeMl(II)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0d05\u0d32\u0d3e\u0d31\u0d02 \u0d38\u0d46\u0d31\u0d4d\u0d31\u0d4d \u0d1a\u0d46\u0d2f\u0d4d\u0d24\u0d41."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static describeDuration(I)Ljava/lang/String;
    .locals 6

    .line 328
    div-int/lit16 v0, p0, 0xe10

    .line 329
    rem-int/lit16 v1, p0, 0xe10

    div-int/lit8 v1, v1, 0x3c

    .line 330
    rem-int/lit8 p0, p0, 0x3c

    .line 331
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 332
    const/4 v3, 0x1

    if-lez v0, :cond_1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    if-ne v0, v3, :cond_0

    const-string v5, " hour "

    goto :goto_0

    :cond_0
    const-string v5, " hours "

    :goto_0
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 333
    :cond_1
    if-lez v1, :cond_3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    if-ne v1, v3, :cond_2

    const-string v1, " minute "

    goto :goto_1

    :cond_2
    const-string v1, " minutes "

    :goto_1
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    :cond_3
    if-lez p0, :cond_5

    if-nez v0, :cond_5

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    if-ne p0, v3, :cond_4

    const-string p0, " second"

    goto :goto_2

    :cond_4
    const-string p0, " seconds"

    :goto_2
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 335
    :cond_5
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static describeDurationMl(I)Ljava/lang/String;
    .locals 5

    .line 339
    div-int/lit16 v0, p0, 0xe10

    .line 340
    rem-int/lit16 v1, p0, 0xe10

    div-int/lit8 v1, v1, 0x3c

    .line 341
    rem-int/lit8 p0, p0, 0x3c

    .line 342
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 343
    if-lez v0, :cond_0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0d2e\u0d23\u0d3f\u0d15\u0d4d\u0d15\u0d42\u0d7c "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 344
    :cond_0
    if-lez v1, :cond_1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u0d2e\u0d3f\u0d28\u0d3f\u0d31\u0d4d\u0d31\u0d4d "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 345
    :cond_1
    if-lez p0, :cond_2

    if-nez v0, :cond_2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u0d38\u0d46\u0d15\u0d4d\u0d15\u0d7b\u0d21\u0d4d"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 346
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static execute(Landroid/app/Activity;Lcom/ajmal/ajuone/DeviceActions$Command;)Ljava/lang/String;
    .locals 2

    .line 166
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 167
    :cond_0
    iget v1, p1, Lcom/ajmal/ajuone/DeviceActions$Command;->type:I

    packed-switch v1, :pswitch_data_0

    .line 179
    return-object v0

    .line 177
    :pswitch_0
    iget-object p1, p1, Lcom/ajmal/ajuone/DeviceActions$Command;->target:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/ajmal/ajuone/DeviceActions;->openApp(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 175
    :pswitch_1
    const-string p0, "Call needs a confirmation first."

    return-object p0

    .line 173
    :pswitch_2
    iget p1, p1, Lcom/ajmal/ajuone/DeviceActions$Command;->seconds:I

    invoke-static {p0, p1}, Lcom/ajmal/ajuone/DeviceActions;->timer(Landroid/app/Activity;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 171
    :pswitch_3
    iget v0, p1, Lcom/ajmal/ajuone/DeviceActions$Command;->hour:I

    iget p1, p1, Lcom/ajmal/ajuone/DeviceActions$Command;->minute:I

    invoke-static {p0, v0, p1}, Lcom/ajmal/ajuone/DeviceActions;->alarm(Landroid/app/Activity;II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 169
    :pswitch_4
    iget-boolean p1, p1, Lcom/ajmal/ajuone/DeviceActions$Command;->on:Z

    invoke-static {p0, p1}, Lcom/ajmal/ajuone/DeviceActions;->torch(Landroid/app/Activity;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static findContact(Landroid/app/Activity;Ljava/lang/String;)[Ljava/lang/String;
    .locals 9

    .line 261
    nop

    .line 262
    const-string v0, "android.permission.READ_CONTACTS"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 263
    return-object v1

    .line 265
    :cond_0
    const-string v0, "display_name"

    const-string v2, "data1"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v5

    .line 267
    const-string v6, "display_name LIKE ?"

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "%"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v7

    .line 269
    nop

    .line 271
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->CONTENT_URI:Landroid/net/Uri;

    const-string v8, "display_name ASC"

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 273
    if-eqz p0, :cond_3

    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 274
    const/4 p1, 0x0

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 275
    const/4 v2, 0x1

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 276
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    aput-object v0, v4, p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string p1, ""

    if-nez v3, :cond_1

    :goto_0
    goto :goto_1

    :cond_1
    :try_start_2
    const-string v0, " "

    invoke-virtual {v3, v0, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :goto_1
    aput-object p1, v4, v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 280
    if-eqz p0, :cond_2

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 276
    :cond_2
    return-object v4

    .line 280
    :catchall_0
    move-exception p1

    move-object v1, p0

    goto :goto_2

    .line 278
    :catch_0
    move-exception p1

    goto :goto_3

    .line 280
    :cond_3
    if-eqz p0, :cond_5

    goto :goto_4

    :catchall_1
    move-exception p1

    :goto_2
    if-eqz v1, :cond_4

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 281
    :cond_4
    throw p1

    .line 278
    :catch_1
    move-exception p0

    move-object p0, v1

    .line 280
    :goto_3
    if-eqz p0, :cond_5

    :goto_4
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 282
    :cond_5
    return-object v1
.end method

.method public static formatTime(II)Ljava/lang/String;
    .locals 2

    .line 361
    rem-int/lit8 v0, p0, 0xc

    .line 362
    const/16 v1, 0xc

    if-nez v0, :cond_0

    move v0, v1

    .line 363
    :cond_0
    if-ge p0, v1, :cond_1

    const-string p0, "AM"

    goto :goto_0

    :cond_1
    const-string p0, "PM"

    .line 364
    :goto_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v0, p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d %s"

    invoke-static {v1, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static formatTimeMl(II)Ljava/lang/String;
    .locals 2

    .line 351
    const/4 v0, 0x4

    const/16 v1, 0xc

    if-lt p0, v0, :cond_0

    if-ge p0, v1, :cond_0

    const-string v0, "\u0d30\u0d3e\u0d35\u0d3f\u0d32\u0d46"

    goto :goto_0

    .line 352
    :cond_0
    const/16 v0, 0x10

    if-lt p0, v1, :cond_1

    if-ge p0, v0, :cond_1

    const-string v0, "\u0d09\u0d1a\u0d4d\u0d1a\u0d2f\u0d4d\u0d15\u0d4d\u0d15\u0d4d"

    goto :goto_0

    .line 353
    :cond_1
    if-lt p0, v0, :cond_2

    const/16 v0, 0x13

    if-ge p0, v0, :cond_2

    const-string v0, "\u0d35\u0d48\u0d15\u0d41\u0d28\u0d4d\u0d28\u0d47\u0d30\u0d02"

    goto :goto_0

    .line 354
    :cond_2
    const-string v0, "\u0d30\u0d3e\u0d24\u0d4d\u0d30\u0d3f"

    .line 355
    :goto_0
    rem-int/2addr p0, v1

    .line 356
    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    move v1, p0

    .line 357
    :goto_1
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v0, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%s %d:%02d"

    invoke-static {p0, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static openApp(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 286
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 287
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 288
    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 291
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 294
    nop

    .line 295
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v4, " "

    const-string v5, ""

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 296
    nop

    .line 297
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/ResolveInfo;

    .line 298
    invoke-virtual {v7, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    .line 299
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    .line 300
    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 301
    nop

    .line 302
    move-object v3, v7

    goto :goto_1

    .line 304
    :cond_0
    goto :goto_0

    .line 305
    :cond_1
    :goto_1
    if-nez v3, :cond_4

    .line 306
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/ResolveInfo;

    .line 307
    invoke-virtual {v6, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    .line 308
    invoke-virtual {v7, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_3

    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_3

    .line 312
    :cond_2
    goto :goto_2

    .line 309
    :cond_3
    :goto_3
    nop

    .line 310
    move-object v3, v6

    .line 314
    :cond_4
    if-nez v3, :cond_5

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\" \u0d0e\u0d28\u0d4d\u0d28 \u0d06\u0d2a\u0d4d\u0d2a\u0d4d \u0d07\u0d7b\u0d38\u0d4d\u0d31\u0d4d\u0d31\u0d3e\u0d7e \u0d1a\u0d46\u0d2f\u0d4d\u0d24\u0d3f\u0d1f\u0d4d\u0d1f\u0d3f\u0d32\u0d4d\u0d32."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 315
    :cond_5
    iget-object p1, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 316
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 317
    if-nez p1, :cond_6

    invoke-virtual {v3, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0d24\u0d41\u0d31\u0d15\u0d4d\u0d15\u0d3e\u0d7b \u0d38\u0d4d\u0d15\u0d4d\u0d30\u0d40\u0d7b \u0d07\u0d32\u0d4d\u0d32."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 318
    :cond_6
    const/high16 v1, 0x10000000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 320
    :try_start_1
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 321
    invoke-virtual {v3, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0d24\u0d41\u0d31\u0d28\u0d4d\u0d28\u0d41."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p0

    .line 322
    :catch_0
    move-exception p0

    .line 323
    invoke-virtual {v3, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0d24\u0d41\u0d31\u0d15\u0d4d\u0d15\u0d3e\u0d7b \u0d2a\u0d31\u0d4d\u0d31\u0d3f\u0d2f\u0d3f\u0d32\u0d4d\u0d32."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 292
    :catch_1
    move-exception p0

    .line 293
    const-string p0, "\u0d08 \u0d2b\u0d4b\u0d23\u0d3f\u0d32\u0d46 \u0d06\u0d2a\u0d4d\u0d2a\u0d4d \u0d32\u0d3f\u0d38\u0d4d\u0d31\u0d4d\u0d31\u0d4d \u0d35\u0d3e\u0d2f\u0d3f\u0d15\u0d4d\u0d15\u0d3e\u0d7b \u0d2a\u0d31\u0d4d\u0d31\u0d3f\u0d2f\u0d3f\u0d32\u0d4d\u0d32."

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/ajmal/ajuone/DeviceActions$Command;
    .locals 13

    .line 52
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 53
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 54
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v0

    .line 57
    :cond_1
    const-string v2, "torch"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_1f

    const-string v2, "flashlight"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1f

    const-string v2, "\u0d1f\u0d4b\u0d7c\u0d1a\u0d4d\u0d1a\u0d4d"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1f

    const-string v2, "\u0d1f\u0d4b\u0d7c\u0d1a\u0d4d"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1f

    .line 58
    const-string v2, "torchlight"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_a

    .line 68
    :cond_2
    const-string v2, "timer"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v5, 0x3

    if-nez v2, :cond_19

    const-string v2, "\u0d1f\u0d48\u0d2e\u0d7c"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto/16 :goto_9

    .line 89
    :cond_3
    const-string v2, "alarm"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "\u0d05\u0d32\u0d3e\u0d31\u0d02"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "\u0d05\u0d32\u0d3e\u0d30\u0d02"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_3

    .line 121
    :cond_4
    nop

    .line 122
    const-string v6, "call "

    const-string v7, "phone "

    const-string v8, "dial "

    const-string v9, "\u0d35\u0d3f\u0d33\u0d3f\u0d15\u0d4d\u0d15\u0d4d "

    const-string v10, "\u0d35\u0d3f\u0d33\u0d3f\u0d15\u0d4d\u0d15 "

    const-string v11, "vilikku "

    const-string v12, "vilikk "

    filled-new-array/range {v6 .. v12}, [Ljava/lang/String;

    move-result-object v2

    .line 123
    move v4, v3

    :goto_0
    const/4 v5, 0x7

    if-ge v4, v5, :cond_6

    aget-object v5, v2, v4

    .line 124
    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 125
    nop

    .line 126
    goto :goto_1

    .line 123
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_6
    move-object v5, v0

    .line 129
    :goto_1
    const-string v2, ""

    if-eqz v5, :cond_8

    .line 130
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 131
    const-string v1, "(?i)\\s+(cheyy|chey|aku|akk|\u0d1a\u0d46\u0d2f\u0d4d\u0d2f\u0d4d|\u0d1a\u0d46\u0d2f\u0d4d\u0d2f)$"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 132
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    return-object v0

    .line 133
    :cond_7
    new-instance v0, Lcom/ajmal/ajuone/DeviceActions$Command;

    invoke-direct {v0}, Lcom/ajmal/ajuone/DeviceActions$Command;-><init>()V

    .line 134
    const/4 v1, 0x4

    iput v1, v0, Lcom/ajmal/ajuone/DeviceActions$Command;->type:I

    .line 135
    iput-object p0, v0, Lcom/ajmal/ajuone/DeviceActions$Command;->target:Ljava/lang/String;

    .line 136
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "-\u0d28\u0d46 \u0d35\u0d3f\u0d33\u0d3f\u0d15\u0d4d\u0d15\u0d41\u0d28\u0d4d\u0d28\u0d41."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/ajmal/ajuone/DeviceActions$Command;->spoken:Ljava/lang/String;

    .line 137
    return-object v0

    .line 141
    :cond_8
    const-string v4, "open "

    const-string v5, "launch "

    const-string v6, "\u0d24\u0d41\u0d31\u0d15\u0d4d\u0d15\u0d4d "

    const-string v7, "\u0d24\u0d41\u0d31\u0d15\u0d4d\u0d15 "

    const-string v8, "open cheyy "

    const-string v9, "open chey "

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v4

    .line 142
    nop

    :goto_2
    const/4 v5, 0x6

    if-ge v3, v5, :cond_b

    aget-object v5, v4, v3

    .line 143
    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 144
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 145
    const-string v1, "(?i)\\s+(app|application)$"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 146
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    return-object v0

    .line 147
    :cond_9
    new-instance v0, Lcom/ajmal/ajuone/DeviceActions$Command;

    invoke-direct {v0}, Lcom/ajmal/ajuone/DeviceActions$Command;-><init>()V

    .line 148
    const/4 v1, 0x5

    iput v1, v0, Lcom/ajmal/ajuone/DeviceActions$Command;->type:I

    .line 149
    iput-object p0, v0, Lcom/ajmal/ajuone/DeviceActions$Command;->target:Ljava/lang/String;

    .line 150
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " \u0d24\u0d41\u0d31\u0d15\u0d4d\u0d15\u0d41\u0d28\u0d4d\u0d28\u0d41."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/ajmal/ajuone/DeviceActions$Command;->spoken:Ljava/lang/String;

    .line 151
    return-object v0

    .line 142
    :cond_a
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 154
    :cond_b
    return-object v0

    .line 90
    :cond_c
    :goto_3
    new-instance p0, Lcom/ajmal/ajuone/DeviceActions$Command;

    invoke-direct {p0}, Lcom/ajmal/ajuone/DeviceActions$Command;-><init>()V

    .line 91
    const/4 v2, 0x2

    iput v2, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->type:I

    .line 92
    nop

    .line 93
    sget-object v6, Lcom/ajmal/ajuone/DeviceActions;->TIME_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 94
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    const-string v8, "\u0d2a\u0d3f"

    const-string v9, "p"

    const/16 v10, 0xc

    if-eqz v7, :cond_11

    .line 95
    invoke-virtual {v6, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 96
    invoke-virtual {v6, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 97
    invoke-virtual {v6, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    .line 98
    if-eqz v5, :cond_10

    .line 99
    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_e

    invoke-virtual {v5, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_d

    goto :goto_4

    :cond_d
    move v4, v3

    .line 100
    :cond_e
    :goto_4
    if-eqz v4, :cond_f

    if-ge v1, v10, :cond_f

    add-int/lit8 v1, v1, 0xc

    .line 101
    :cond_f
    if-nez v4, :cond_10

    if-ne v1, v10, :cond_10

    move v1, v3

    .line 103
    :cond_10
    goto :goto_7

    .line 104
    :cond_11
    sget-object v5, Lcom/ajmal/ajuone/DeviceActions;->HOUR_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 105
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_16

    .line 106
    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 107
    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    .line 108
    invoke-virtual {v1, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_13

    invoke-virtual {v1, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_5

    :cond_12
    move v4, v3

    .line 109
    :cond_13
    :goto_5
    if-eqz v4, :cond_14

    if-ge v5, v10, :cond_14

    add-int/lit8 v5, v5, 0xc

    move v1, v5

    goto :goto_6

    .line 110
    :cond_14
    move v1, v5

    :goto_6
    if-nez v4, :cond_15

    if-ne v1, v10, :cond_15

    move v1, v3

    move v2, v1

    goto :goto_7

    .line 113
    :cond_15
    move v2, v3

    goto :goto_7

    .line 105
    :cond_16
    const/4 v1, -0x1

    move v2, v3

    .line 113
    :goto_7
    if-ltz v1, :cond_18

    const/16 v4, 0x17

    if-le v1, v4, :cond_17

    goto :goto_8

    .line 114
    :cond_17
    iput v1, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->hour:I

    .line 115
    const/16 v0, 0x3b

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->minute:I

    .line 116
    iget v0, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->hour:I

    iget v1, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->minute:I

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/DeviceActions;->formatTimeMl(II)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0d05\u0d32\u0d3e\u0d31\u0d02 \u0d38\u0d46\u0d31\u0d4d\u0d31\u0d4d \u0d1a\u0d46\u0d2f\u0d4d\u0d24\u0d41."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->spoken:Ljava/lang/String;

    .line 117
    return-object p0

    .line 113
    :cond_18
    :goto_8
    return-object v0

    .line 69
    :cond_19
    :goto_9
    new-instance p0, Lcom/ajmal/ajuone/DeviceActions$Command;

    invoke-direct {p0}, Lcom/ajmal/ajuone/DeviceActions$Command;-><init>()V

    .line 70
    iput v5, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->type:I

    .line 71
    nop

    .line 72
    sget-object v2, Lcom/ajmal/ajuone/DeviceActions;->MIN_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 73
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_1a

    invoke-virtual {v2, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    mul-int/lit8 v2, v2, 0x3c

    add-int/2addr v3, v2

    .line 74
    :cond_1a
    sget-object v2, Lcom/ajmal/ajuone/DeviceActions;->HOUR_DUR:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 75
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_1b

    invoke-virtual {v2, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    mul-int/lit16 v2, v2, 0xe10

    add-int/2addr v3, v2

    .line 76
    :cond_1b
    sget-object v2, Lcom/ajmal/ajuone/DeviceActions;->SEC_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 77
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_1c

    invoke-virtual {v2, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v3, v2

    .line 78
    :cond_1c
    if-gtz v3, :cond_1d

    .line 79
    const-string v2, "(\\d{1,3})"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 80
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    mul-int/lit8 v3, v1, 0x3c

    .line 82
    :cond_1d
    if-gtz v3, :cond_1e

    return-object v0

    .line 83
    :cond_1e
    iput v3, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->seconds:I

    .line 84
    invoke-static {v3}, Lcom/ajmal/ajuone/DeviceActions;->describeDurationMl(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0d1f\u0d48\u0d2e\u0d7c \u0d38\u0d46\u0d31\u0d4d\u0d31\u0d4d \u0d1a\u0d46\u0d2f\u0d4d\u0d24\u0d41."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->spoken:Ljava/lang/String;

    .line 85
    return-object p0

    .line 59
    :cond_1f
    :goto_a
    new-instance p0, Lcom/ajmal/ajuone/DeviceActions$Command;

    invoke-direct {p0}, Lcom/ajmal/ajuone/DeviceActions$Command;-><init>()V

    .line 60
    iput v4, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->type:I

    .line 61
    const-string v0, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "\u0d13\u0d2b\u0d4d"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "nirth"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "\u0d28\u0d3f\u0d7c\u0d24\u0d4d\u0d24"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 62
    const-string v0, "\u0d13\u0d2b\u0d3e\u0d15\u0d4d\u0d15"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "off ak"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_20

    move v3, v4

    goto :goto_b

    :cond_20
    nop

    :goto_b
    iput-boolean v3, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->on:Z

    .line 63
    iget-boolean v0, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->on:Z

    if-eqz v0, :cond_21

    const-string v0, "\u0d1f\u0d4b\u0d7c\u0d1a\u0d4d\u0d1a\u0d4d \u0d13\u0d7a \u0d06\u0d15\u0d4d\u0d15\u0d3f."

    goto :goto_c

    :cond_21
    const-string v0, "\u0d1f\u0d4b\u0d7c\u0d1a\u0d4d\u0d1a\u0d4d \u0d13\u0d2b\u0d4d \u0d06\u0d15\u0d4d\u0d15\u0d3f."

    :goto_c
    iput-object v0, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->spoken:Ljava/lang/String;

    .line 64
    return-object p0
.end method

.method public static placeCall(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 239
    nop

    .line 240
    const-string v0, "android.permission.CALL_PHONE"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 242
    :goto_0
    const-string v1, "tel:"

    if-eqz v0, :cond_1

    .line 243
    new-instance v2, Landroid/content/Intent;

    invoke-static {p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v3, "android.intent.action.CALL"

    invoke-direct {v2, v3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    goto :goto_1

    .line 245
    :cond_1
    new-instance v2, Landroid/content/Intent;

    invoke-static {p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v3, "android.intent.action.DIAL"

    invoke-direct {v2, v3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 247
    :goto_1
    const/high16 v1, 0x10000000

    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 249
    :try_start_0
    invoke-virtual {p0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 252
    nop

    .line 253
    if-eqz v0, :cond_2

    .line 254
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "-\u0d28\u0d46 \u0d35\u0d3f\u0d33\u0d3f\u0d15\u0d4d\u0d15\u0d41\u0d28\u0d4d\u0d28\u0d41 ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 256
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "-\u0d28\u0d4d\u0d31\u0d46 \u0d28\u0d2e\u0d4d\u0d2a\u0d7c \u0d21\u0d2f\u0d32\u0d31\u0d3f\u0d7d \u0d24\u0d41\u0d31\u0d28\u0d4d\u0d28\u0d41 ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "). \u0d15\u0d4b\u0d7e \u0d2c\u0d1f\u0d4d\u0d1f\u0d7a \u0d05\u0d2e\u0d7c\u0d24\u0d4d\u0d24\u0d41\u0d15."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 250
    :catch_0
    move-exception p0

    .line 251
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "-\u0d28\u0d46 \u0d35\u0d3f\u0d33\u0d3f\u0d15\u0d4d\u0d15\u0d3e\u0d7b \u0d2a\u0d31\u0d4d\u0d31\u0d3f\u0d2f\u0d3f\u0d32\u0d4d\u0d32."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static requiredPermission(Lcom/ajmal/ajuone/DeviceActions$Command;)Ljava/lang/String;
    .locals 3

    .line 158
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 159
    :cond_0
    iget v1, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->type:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const-string p0, "android.permission.CAMERA"

    return-object p0

    .line 160
    :cond_1
    iget p0, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->type:I

    const/4 v1, 0x4

    if-ne p0, v1, :cond_2

    const-string p0, "android.permission.CALL_PHONE"

    return-object p0

    .line 161
    :cond_2
    return-object v0
.end method

.method private static timer(Landroid/app/Activity;I)Ljava/lang/String;
    .locals 3

    .line 221
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SET_TIMER"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 222
    const-string v1, "android.intent.extra.alarm.LENGTH"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 223
    const-string v1, "android.intent.extra.alarm.SKIP_UI"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 224
    const-string v1, "android.intent.extra.alarm.MESSAGE"

    const-string v2, "Aju One"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 225
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_0

    .line 226
    const-string p0, "\u0d08 \u0d2b\u0d4b\u0d23\u0d3f\u0d7d \u0d1f\u0d48\u0d2e\u0d7c \u0d38\u0d4d\u0d35\u0d40\u0d15\u0d30\u0d3f\u0d15\u0d4d\u0d15\u0d41\u0d28\u0d4d\u0d28 \u0d15\u0d4d\u0d32\u0d4b\u0d15\u0d4d\u0d15\u0d4d \u0d06\u0d2a\u0d4d\u0d2a\u0d4d \u0d07\u0d32\u0d4d\u0d32."

    return-object p0

    .line 228
    :cond_0
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 229
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 230
    invoke-static {p1}, Lcom/ajmal/ajuone/DeviceActions;->describeDurationMl(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0d1f\u0d48\u0d2e\u0d7c \u0d38\u0d46\u0d31\u0d4d\u0d31\u0d4d \u0d1a\u0d46\u0d2f\u0d4d\u0d24\u0d41."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static torch(Landroid/app/Activity;Z)Ljava/lang/String;
    .locals 7

    .line 185
    :try_start_0
    const-string v0, "camera"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraManager;

    .line 186
    if-nez p0, :cond_0

    const-string p0, "This phone did not give access to the torch."

    return-object p0

    .line 187
    :cond_0
    nop

    .line 188
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 189
    invoke-virtual {p0, v3}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v4

    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v4, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    .line 190
    invoke-virtual {p0, v3}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 191
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_1

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    .line 192
    nop

    .line 193
    goto :goto_1

    .line 188
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    .line 196
    :goto_1
    if-nez v3, :cond_3

    const-string p0, "No back camera with a flash was found."

    return-object p0

    .line 197
    :cond_3
    invoke-virtual {p0, v3, p1}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V

    .line 198
    if-eqz p1, :cond_4

    const-string p0, "\u0d1f\u0d4b\u0d7c\u0d1a\u0d4d\u0d1a\u0d4d \u0d13\u0d7a \u0d06\u0d15\u0d4d\u0d15\u0d3f."

    goto :goto_2

    :cond_4
    const-string p0, "\u0d1f\u0d4b\u0d7c\u0d1a\u0d4d\u0d1a\u0d4d \u0d13\u0d2b\u0d4d \u0d06\u0d15\u0d4d\u0d15\u0d3f."
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    return-object p0

    .line 201
    :catch_0
    move-exception p0

    .line 202
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0d1f\u0d4b\u0d7c\u0d1a\u0d4d\u0d1a\u0d4d \u0d13\u0d7a \u0d06\u0d15\u0d4d\u0d15\u0d3e\u0d7b \u0d2a\u0d31\u0d4d\u0d31\u0d3f\u0d2f\u0d3f\u0d32\u0d4d\u0d32 ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 199
    :catch_1
    move-exception p0

    .line 200
    const-string p0, "\u0d1f\u0d4b\u0d7c\u0d1a\u0d4d\u0d1a\u0d3f\u0d28\u0d4d \u0d15\u0d4d\u0d2f\u0d3e\u0d2e\u0d31 \u0d05\u0d28\u0d41\u0d2e\u0d24\u0d3f \u0d35\u0d47\u0d23\u0d02. \u0d05\u0d28\u0d41\u0d35\u0d26\u0d3f\u0d1a\u0d4d\u0d1a \u0d36\u0d47\u0d37\u0d02 \u0d35\u0d40\u0d23\u0d4d\u0d1f\u0d41\u0d02 \u0d2a\u0d31\u0d2f\u0d3e\u0d2e\u0d4b?"

    return-object p0
.end method
