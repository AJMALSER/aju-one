.class public final synthetic Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Lcom/ajmal/ajuone/ApiClient$ChatListener;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/MainActivity;Ljava/lang/String;Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda15;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iput-object p2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda15;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda15;->f$2:Ljava/util/List;

    iput-object p4, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda15;->f$3:Lcom/ajmal/ajuone/ApiClient$ChatListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda15;->f$0:Lcom/ajmal/ajuone/MainActivity;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda15;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda15;->f$2:Ljava/util/List;

    iget-object v3, p0, Lcom/ajmal/ajuone/MainActivity$$ExternalSyntheticLambda15;->f$3:Lcom/ajmal/ajuone/ApiClient$ChatListener;

    invoke-virtual {v0, v1, v2, v3}, Lcom/ajmal/ajuone/MainActivity;->lambda$runRequest$11$com-ajmal-ajuone-MainActivity(Ljava/lang/String;Ljava/util/List;Lcom/ajmal/ajuone/ApiClient$ChatListener;)V

    return-void
.end method
