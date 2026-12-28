.class public final synthetic Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/ApiService$Cb;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/ApiService$Cb;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda0;->f$0:Lcom/ajmal/ajuone/ApiService$Cb;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/ajmal/ajuone/ApiService$$ExternalSyntheticLambda0;->f$0:Lcom/ajmal/ajuone/ApiService$Cb;

    invoke-static {v0}, Lcom/ajmal/ajuone/ApiService;->lambda$ask$0(Lcom/ajmal/ajuone/ApiService$Cb;)V

    return-void
.end method
