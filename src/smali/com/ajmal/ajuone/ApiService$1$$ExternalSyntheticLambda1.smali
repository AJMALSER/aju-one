.class public final synthetic Lcom/ajmal/ajuone/ApiService$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/ApiService$Cb;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/ApiService$Cb;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/ApiService$1$$ExternalSyntheticLambda1;->f$0:Lcom/ajmal/ajuone/ApiService$Cb;

    iput-object p2, p0, Lcom/ajmal/ajuone/ApiService$1$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/ajmal/ajuone/ApiService$1$$ExternalSyntheticLambda1;->f$0:Lcom/ajmal/ajuone/ApiService$Cb;

    iget-object v1, p0, Lcom/ajmal/ajuone/ApiService$1$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ajmal/ajuone/ApiService$1;->lambda$onError$1(Lcom/ajmal/ajuone/ApiService$Cb;Ljava/lang/String;)V

    return-void
.end method
