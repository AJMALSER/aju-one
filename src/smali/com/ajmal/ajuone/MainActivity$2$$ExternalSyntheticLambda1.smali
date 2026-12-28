.class public final synthetic Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ajmal/ajuone/MainActivity$2;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:[Z

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/util/List;

.field public final synthetic f$5:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lcom/ajmal/ajuone/MainActivity$2;Ljava/lang/String;[ZLjava/lang/String;Ljava/util/List;Lorg/json/JSONArray;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;->f$0:Lcom/ajmal/ajuone/MainActivity$2;

    iput-object p2, p0, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;->f$2:[Z

    iput-object p4, p0, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;->f$4:Ljava/util/List;

    iput-object p6, p0, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;->f$5:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget-object v0, p0, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;->f$0:Lcom/ajmal/ajuone/MainActivity$2;

    iget-object v1, p0, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;->f$2:[Z

    iget-object v3, p0, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;->f$4:Ljava/util/List;

    iget-object v5, p0, Lcom/ajmal/ajuone/MainActivity$2$$ExternalSyntheticLambda1;->f$5:Lorg/json/JSONArray;

    invoke-virtual/range {v0 .. v5}, Lcom/ajmal/ajuone/MainActivity$2;->lambda$onDone$1$com-ajmal-ajuone-MainActivity$2(Ljava/lang/String;[ZLjava/lang/String;Ljava/util/List;Lorg/json/JSONArray;)V

    return-void
.end method
