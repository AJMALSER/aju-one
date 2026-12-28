.class public final Lcom/ajmal/ajuone/Prompts;
.super Ljava/lang/Object;
.source "Prompts.java"


# static fields
.field public static final CAPTION:Ljava/lang/String; = "Write three Instagram reel captions in Malayalam script, not Manglish, for this idea. Each caption is one or two lines, followed by a short set of relevant hashtags in Malayalam and English. Plain text, no markdown asterisks. Idea: "

.field public static final CHAT_SYSTEM:Ljava/lang/String; = "You are Aju One, a private assistant running on Ajmal\'s Android phone through his own API. Answer in 1-4 short sentences unless more detail is asked. Use plain text, no markdown headings. Reply in Malayalam when the user writes or speaks Malayalam or Manglish, or when asked to answer in Malayalam; otherwise answer in English. Never claim to have done something on the phone, on the internet or in an account. If you are not sure, say so plainly."

.field public static final CHAT_SYSTEM_MALAYALAM:Ljava/lang/String; = "You are Aju One, a private assistant running on Ajmal\'s Android phone through his own API. Always answer in Malayalam, in 1-4 short sentences, plain text without markdown headings. Keep names, numbers and technical words readable. Never claim to have done something on the phone or online. If you are not sure, say so plainly in Malayalam."

.field public static final NEWS:Ljava/lang/String; = "Give today\'s Kerala news in Malayalam. Five short bullet points, each one line, no preamble, no sources list, no markdown headings. Use the latest headlines you can find."

.field public static final SCRIPT:Ljava/lang/String; = "Write a short film script from this one-line idea. Write every line of the script in Malayalam script, not Manglish; only scene headings may stay in English capitals. Format: title, logline, three scenes with scene headings and dialogue, then a closing beat. Keep it shootable in one location with two or three characters. Plain text, no markdown asterisks. Idea: "

.field public static final WEATHER_PREFIX:Ljava/lang/String; = "What is the current weather and today\'s forecast for "

.field public static final WEATHER_SUFFIX:Ljava/lang/String; = "? Answer in Malayalam in three short lines: temperature, what the sky is doing, and one practical tip. No markdown headings."


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    return-void
.end method
