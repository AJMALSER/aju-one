.class public Lcom/ajmal/ajuone/ApiClient$Health;
.super Ljava/lang/Object;
.source "ApiClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ajmal/ajuone/ApiClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Health"
.end annotation


# instance fields
.field public error:Ljava/lang/String;

.field public httpCode:I

.field public model:Ljava/lang/String;

.field public ok:Z

.field public service:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    const-string v0, ""

    iput-object v0, p0, Lcom/ajmal/ajuone/ApiClient$Health;->model:Ljava/lang/String;

    .line 49
    iput-object v0, p0, Lcom/ajmal/ajuone/ApiClient$Health;->service:Ljava/lang/String;

    .line 50
    iput-object v0, p0, Lcom/ajmal/ajuone/ApiClient$Health;->error:Ljava/lang/String;

    return-void
.end method
