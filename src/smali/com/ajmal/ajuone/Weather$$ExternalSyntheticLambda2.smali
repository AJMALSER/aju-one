.class public final synthetic Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/Weather$Cb;

.field public final synthetic f$1:Ljava/lang/Exception;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/Weather$Cb;Ljava/lang/Exception;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda2;->f$0:Lcom/ajmal/ajuone/Weather$Cb;

    iput-object p2, p0, Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Exception;

    iput-object p3, p0, Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda2;->f$0:Lcom/ajmal/ajuone/Weather$Cb;

    iget-object v1, p0, Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Exception;

    iget-object v2, p0, Lcom/ajmal/ajuone/Weather$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/ajmal/ajuone/Weather;->lambda$fetch$1(Lcom/ajmal/ajuone/Weather$Cb;Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
