.class public final synthetic Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/ApiService$Cb;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lcom/ajmal/ajuone/ApiClient;

.field public final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/ApiService$Cb;ZLcom/ajmal/ajuone/ApiClient;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda1;->f$0:Lcom/ajmal/ajuone/ApiService$Cb;

    iput-boolean p2, p0, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda1;->f$1:Z

    iput-object p3, p0, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda1;->f$2:Lcom/ajmal/ajuone/ApiClient;

    iput-object p4, p0, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda1;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda1;->f$0:Lcom/ajmal/ajuone/ApiService$Cb;

    iget-boolean v1, p0, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda1;->f$1:Z

    iget-object v2, p0, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda1;->f$2:Lcom/ajmal/ajuone/ApiClient;

    iget-object v3, p0, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda1;->f$3:Ljava/util/List;

    invoke-static {v0, v1, v2, v3}, Lcom/ajmal/ajuone/ApiService;->lambda$ask$1(Lcom/ajmal/ajuone/ApiService$Cb;ZLcom/ajmal/ajuone/ApiClient;Ljava/util/List;)V

    return-void
.end method
