.class public final synthetic Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/MainActivity;

.field public final synthetic f$1:Lcom/ajmal/ajuone/ApiClient$Health;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/MainActivity;Lcom/ajmal/ajuone/ApiClient$Health;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda5;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iput-object p2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda5;->f$1:Lcom/ajmal/ajuone/ApiClient$Health;

    iput-object p3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda5;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda5;->f$1:Lcom/ajmal/ajuone/ApiClient$Health;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/ajmal/ajuone/MainActivity;->lambda$testConnection$23$com-ajmal-ajuone-MainActivity(Lcom/ajmal/ajuone/ApiClient$Health;Ljava/lang/String;)V

    return-void
.end method
