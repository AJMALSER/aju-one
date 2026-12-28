.class public final Lcom/ajmal/ajuone/ApiService;
.super Ljava/lang/Object;
.source "ApiService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ajmal/ajuone/ApiService$Cb;
    }
.end annotation


# static fields
.field private static final MAIN:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/ajmal/ajuone/ApiService;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/ajmal/ajuone/ApiService;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    return-void
.end method

.method public static ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/ajmal/ajuone/ApiService$Cb;)V
    .locals 4

    .line 28
    new-instance v0, Lcom/ajmal/ajuone/ApiClient;

    invoke-direct {v0, p0, p1}, Lcom/ajmal/ajuone/ApiClient;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 31
    const-string p1, "content"

    const-string v1, "role"

    if-eqz p2, :cond_0

    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 32
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "system"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 34
    :cond_0
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "user"

    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p2, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    nop

    .line 39
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda1;

    invoke-direct {p2, p5, p4, v0, p0}, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda1;-><init>(Lcom/ajmal/ajuone/ApiService$Cb;ZLcom/ajmal/ajuone/ApiClient;Ljava/util/List;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 61
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 62
    return-void

    .line 35
    :catch_0
    move-exception p0

    .line 36
    sget-object p0, Lcom/ajmal/ajuone/ApiService;->MAIN:Landroid/os/Handler;

    new-instance p1, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda0;

    invoke-direct {p1, p5}, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda0;-><init>(Lcom/ajmal/ajuone/ApiService$Cb;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 37
    return-void
.end method

.method static synthetic lambda$ask$0(Lcom/ajmal/ajuone/ApiService$Cb;)V
    .locals 1

    .line 36
    const-string v0, "Could not prepare the request."

    invoke-interface {p0, v0}, Lcom/ajmal/ajuone/ApiService$Cb;->onError(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$ask$1(Lcom/ajmal/ajuone/ApiService$Cb;ZLcom/ajmal/ajuone/ApiClient;Ljava/util/List;)V
    .locals 1

    .line 40
    new-instance v0, Lcom/ajmal/ajuone/ApiService$1;

    invoke-direct {v0, p0}, Lcom/ajmal/ajuone/ApiService$1;-><init>(Lcom/ajmal/ajuone/ApiService$Cb;)V

    .line 59
    if-eqz p1, :cond_0

    invoke-virtual {p2, p3, v0}, Lcom/ajmal/ajuone/ApiClient;->agent(Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {p2, p3, v0}, Lcom/ajmal/ajuone/ApiClient;->chat(Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V

    .line 61
    :goto_0
    return-void
.end method
