.class Lcom/ajmal/ajuone/BriefScreen$1;
.super Ljava/lang/Object;
.source "BriefScreen.java"

# interfaces
.implements Lcom/ajmal/ajuone/Weather$Cb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ajmal/ajuone/BriefScreen;->loadWeather(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ajmal/ajuone/BriefScreen;


# direct methods
.method constructor <init>(Lcom/ajmal/ajuone/BriefScreen;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/ajmal/ajuone/BriefScreen$1;->this$0:Lcom/ajmal/ajuone/BriefScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 198
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen$1;->this$0:Lcom/ajmal/ajuone/BriefScreen;

    invoke-static {v0}, Lcom/ajmal/ajuone/BriefScreen;->-$$Nest$fgetweatherText(Lcom/ajmal/ajuone/BriefScreen;)Landroid/widget/TextView;

    move-result-object v0

    const v1, -0x9495

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 199
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen$1;->this$0:Lcom/ajmal/ajuone/BriefScreen;

    invoke-static {v0}, Lcom/ajmal/ajuone/BriefScreen;->-$$Nest$fgetweatherText(Lcom/ajmal/ajuone/BriefScreen;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    iget-object p1, p0, Lcom/ajmal/ajuone/BriefScreen$1;->this$0:Lcom/ajmal/ajuone/BriefScreen;

    invoke-static {p1}, Lcom/ajmal/ajuone/BriefScreen;->-$$Nest$fgetweatherMeta(Lcom/ajmal/ajuone/BriefScreen;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 201
    return-void
.end method

.method public onText(Ljava/lang/String;)V
    .locals 3

    .line 192
    iget-object v0, p0, Lcom/ajmal/ajuone/BriefScreen$1;->this$0:Lcom/ajmal/ajuone/BriefScreen;

    invoke-static {v0}, Lcom/ajmal/ajuone/BriefScreen;->-$$Nest$fgetprefs(Lcom/ajmal/ajuone/BriefScreen;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "weather"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "weather_ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 193
    iget-object p1, p0, Lcom/ajmal/ajuone/BriefScreen$1;->this$0:Lcom/ajmal/ajuone/BriefScreen;

    invoke-static {p1}, Lcom/ajmal/ajuone/BriefScreen;->-$$Nest$mrenderWeather(Lcom/ajmal/ajuone/BriefScreen;)V

    .line 194
    return-void
.end method
