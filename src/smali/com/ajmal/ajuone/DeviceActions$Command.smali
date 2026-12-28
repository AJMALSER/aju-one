.class public Lcom/ajmal/ajuone/DeviceActions$Command;
.super Ljava/lang/Object;
.source "DeviceActions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ajmal/ajuone/DeviceActions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Command"
.end annotation


# instance fields
.field public hour:I

.field public minute:I

.field public on:Z

.field public seconds:I

.field public spoken:Ljava/lang/String;

.field public target:Ljava/lang/String;

.field public type:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const/4 v0, -0x1

    iput v0, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->hour:I

    .line 36
    const/4 v0, 0x0

    iput v0, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->minute:I

    .line 38
    const-string v0, ""

    iput-object v0, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->target:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/ajmal/ajuone/DeviceActions$Command;->spoken:Ljava/lang/String;

    return-void
.end method
