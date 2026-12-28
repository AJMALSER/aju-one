.class Lcom/ajmal/ajuone/ApiService$1;
.super Ljava/lang/Object;
.source "ApiService.java"

# interfaces
.implements Lcom/ajmal/ajuone/ApiClient$ChatListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ajmal/ajuone/ApiService;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/ajmal/ajuone/ApiService$Cb;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lcom/ajmal/ajuone/ApiService$Cb;


# direct methods
.method constructor <init>(Lcom/ajmal/ajuone/ApiService$Cb;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 40
    iput-object p1, p0, Lcom/ajmal/ajuone/ApiService$1;->val$cb:Lcom/ajmal/ajuone/ApiService$Cb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onDone$0(Ljava/lang/String;Lcom/ajmal/ajuone/ApiService$Cb;)V
    .locals 1

    .line 49
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "The API answered with an empty message."

    invoke-interface {p1, p0}, Lcom/ajmal/ajuone/ApiService$Cb;->onError(Ljava/lang/String;)V

    goto :goto_0

    .line 50
    :cond_0
    invoke-interface {p1, p0}, Lcom/ajmal/ajuone/ApiService$Cb;->onText(Ljava/lang/String;)V

    .line 51
    :goto_0
    return-void
.end method

.method static synthetic lambda$onError$1(Lcom/ajmal/ajuone/ApiService$Cb;Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-interface {p0, p1}, Lcom/ajmal/ajuone/ApiService$Cb;->onError(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onDelta(Ljava/lang/String;)V
    .locals 0

    .line 43
    return-void
.end method

.method public onDone(Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 2

    .line 47
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 48
    :goto_0
    invoke-static {}, Lcom/ajmal/ajuone/ApiService;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object p2

    iget-object v0, p0, Lcom/ajmal/ajuone/ApiService$1;->val$cb:Lcom/ajmal/ajuone/ApiService$Cb;

    new-instance v1, Lcom/ajmal/ajuone/ApiService$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, v0}, Lcom/ajmal/ajuone/ApiService$1$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Lcom/ajmal/ajuone/ApiService$Cb;)V

    invoke-virtual {p2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 52
    return-void
.end method

.method public onError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 56
    invoke-static {}, Lcom/ajmal/ajuone/ApiService;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/ajmal/ajuone/ApiService$1;->val$cb:Lcom/ajmal/ajuone/ApiService$Cb;

    new-instance v1, Lcom/ajmal/ajuone/ApiService$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0, p2}, Lcom/ajmal/ajuone/ApiService$1$$ExternalSyntheticLambda1;-><init>(Lcom/ajmal/ajuone/ApiService$Cb;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 57
    return-void
.end method
