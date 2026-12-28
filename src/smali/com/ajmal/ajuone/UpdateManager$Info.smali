.class public Lcom/ajmal/ajuone/UpdateManager$Info;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ajmal/ajuone/UpdateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Info"
.end annotation


# instance fields
.field public available:Z

.field public error:Ljava/lang/String;

.field public notes:Ljava/lang/String;

.field public sha256:Ljava/lang/String;

.field public url:Ljava/lang/String;

.field public versionCode:I

.field public versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const-string v0, ""

    iput-object v0, p0, Lcom/ajmal/ajuone/UpdateManager$Info;->versionName:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lcom/ajmal/ajuone/UpdateManager$Info;->url:Ljava/lang/String;

    .line 29
    iput-object v0, p0, Lcom/ajmal/ajuone/UpdateManager$Info;->notes:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Lcom/ajmal/ajuone/UpdateManager$Info;->sha256:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lcom/ajmal/ajuone/UpdateManager$Info;->error:Ljava/lang/String;

    return-void
.end method
