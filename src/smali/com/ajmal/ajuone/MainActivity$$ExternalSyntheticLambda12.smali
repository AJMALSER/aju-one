.class public final synthetic Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/MainActivity;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Lcom/ajmal/ajuone/ApiClient$ChatListener;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/MainActivity;Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda12;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iput-object p2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda12;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda12;->f$2:Lcom/ajmal/ajuone/ApiClient$ChatListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda12;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda12;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda12;->f$2:Lcom/ajmal/ajuone/ApiClient$ChatListener;

    invoke-virtual {v0, v1, v2}, Lcom/ajmal/ajuone/MainActivity;->lambda$retryWithLookup$44$com-ajmal-ajuone-MainActivity(Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V

    return-void
.end method
