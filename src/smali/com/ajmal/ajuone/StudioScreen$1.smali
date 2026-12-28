.class Lcom/ajmal/ajuone/StudioScreen$1;
.super Ljava/lang/Object;
.source "StudioScreen.java"

# interfaces
.implements Lcom/ajmal/ajuone/ApiService$Cb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ajmal/ajuone/StudioScreen;->generate(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ajmal/ajuone/StudioScreen;


# direct methods
.method constructor <init>(Lcom/ajmal/ajuone/StudioScreen;)V
    .locals 0

    .line 242
    iput-object p1, p0, Lcom/ajmal/ajuone/StudioScreen$1;->this$0:Lcom/ajmal/ajuone/StudioScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 252
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen$1;->this$0:Lcom/ajmal/ajuone/StudioScreen;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/StudioScreen;->-$$Nest$fputlastText(Lcom/ajmal/ajuone/StudioScreen;Ljava/lang/String;)V

    .line 253
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen$1;->this$0:Lcom/ajmal/ajuone/StudioScreen;

    invoke-static {v0}, Lcom/ajmal/ajuone/StudioScreen;->-$$Nest$fgetresultMeta(Lcom/ajmal/ajuone/StudioScreen;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 254
    iget-object p1, p0, Lcom/ajmal/ajuone/StudioScreen$1;->this$0:Lcom/ajmal/ajuone/StudioScreen;

    invoke-static {p1}, Lcom/ajmal/ajuone/StudioScreen;->-$$Nest$fgetresultText(Lcom/ajmal/ajuone/StudioScreen;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 255
    return-void
.end method

.method public onText(Ljava/lang/String;)V
    .locals 4

    .line 245
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen$1;->this$0:Lcom/ajmal/ajuone/StudioScreen;

    invoke-static {v0, p1}, Lcom/ajmal/ajuone/StudioScreen;->-$$Nest$fputlastText(Lcom/ajmal/ajuone/StudioScreen;Ljava/lang/String;)V

    .line 246
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen$1;->this$0:Lcom/ajmal/ajuone/StudioScreen;

    invoke-static {v0}, Lcom/ajmal/ajuone/StudioScreen;->-$$Nest$fgetresultMeta(Lcom/ajmal/ajuone/StudioScreen;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "d MMM, h:mm a"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    iget-object v0, p0, Lcom/ajmal/ajuone/StudioScreen$1;->this$0:Lcom/ajmal/ajuone/StudioScreen;

    invoke-static {v0}, Lcom/ajmal/ajuone/StudioScreen;->-$$Nest$fgetresultText(Lcom/ajmal/ajuone/StudioScreen;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 248
    return-void
.end method
