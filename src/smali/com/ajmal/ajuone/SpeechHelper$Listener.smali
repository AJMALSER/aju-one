.class public interface abstract Lcom/ajmal/ajuone/SpeechHelper$Listener;
.super Ljava/lang/Object;
.source "SpeechHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ajmal/ajuone/SpeechHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onError(Ljava/lang/String;)V
.end method

.method public abstract onFinal(Ljava/lang/String;)V
.end method

.method public abstract onLevel(F)V
.end method

.method public abstract onListening(Z)V
.end method

.method public abstract onPartial(Ljava/lang/String;)V
.end method
