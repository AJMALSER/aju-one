.class public interface abstract Lcom/ajmal/ajuone/ApiClient$ChatListener;
.super Ljava/lang/Object;
.source "ApiClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ajmal/ajuone/ApiClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ChatListener"
.end annotation


# virtual methods
.method public abstract onDelta(Ljava/lang/String;)V
.end method

.method public abstract onDone(Ljava/lang/String;Lorg/json/JSONArray;)V
.end method

.method public abstract onError(Ljava/lang/String;Ljava/lang/String;)V
.end method
