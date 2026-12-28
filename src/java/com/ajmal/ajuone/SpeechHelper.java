package com.ajmal.ajuone;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.speech.RecognitionListener;
import android.speech.SpeechRecognizer;
import android.speech.tts.TextToSpeech;
import java.util.ArrayList;
import java.util.Locale;

/* loaded from: classes.dex */
public class SpeechHelper {
    private final Context ctx;
    private Listener listener;
    private boolean listening;
    private final Handler main = new Handler(Looper.getMainLooper());
    private SpeechRecognizer recognizer;
    private TextToSpeech tts;
    private boolean ttsReady;

    /* loaded from: classes.dex */
    public interface Listener {
        void onError(String str);

        void onFinal(String str);

        void onLevel(float f);

        void onListening(boolean z);

        void onPartial(String str);
    }

    public SpeechHelper(Context context) {
        this.ctx = context.getApplicationContext();
        initTts();
    }

    public boolean recognitionAvailable() {
        return SpeechRecognizer.isRecognitionAvailable(this.ctx);
    }

    private void initTts() {
        this.tts = new TextToSpeech(this.ctx, new TextToSpeech.OnInitListener() { // from class: com.ajmal.ajuone.SpeechHelper$$ExternalSyntheticLambda2
            @Override // android.speech.tts.TextToSpeech.OnInitListener
            public final void onInit(int i) {
                SpeechHelper.this.m86lambda$initTts$0$comajmalajuoneSpeechHelper(i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$initTts$0$com-ajmal-ajuone-SpeechHelper, reason: not valid java name */
    public /* synthetic */ void m86lambda$initTts$0$comajmalajuoneSpeechHelper(int i) {
        boolean z = i == 0;
        this.ttsReady = z;
        if (z) {
            try {
                this.tts.setSpeechRate(0.98f);
                this.tts.setPitch(1.0f);
            } catch (Exception e) {
            }
        }
    }

    public boolean ttsReady() {
        return this.ttsReady;
    }

    public void setListener(Listener listener) {
        this.listener = listener;
    }

    public boolean isListening() {
        return this.listening;
    }

    public void start(final String str) {
        if (this.listener == null) {
            return;
        }
        if (!SpeechRecognizer.isRecognitionAvailable(this.ctx)) {
            this.listener.onError("Speech recognition is not available on this phone. Install or enable the Google app.");
        } else {
            this.main.post(new Runnable() { // from class: com.ajmal.ajuone.SpeechHelper$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    SpeechHelper.this.m87lambda$start$1$comajmalajuoneSpeechHelper(str);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$start$1$com-ajmal-ajuone-SpeechHelper, reason: not valid java name */
    public /* synthetic */ void m87lambda$start$1$comajmalajuoneSpeechHelper(String str) {
        stopInternal();
        SpeechRecognizer createSpeechRecognizer = SpeechRecognizer.createSpeechRecognizer(this.ctx);
        this.recognizer = createSpeechRecognizer;
        createSpeechRecognizer.setRecognitionListener(new RecognitionListener() { // from class: com.ajmal.ajuone.SpeechHelper.1
            @Override // android.speech.RecognitionListener
            public void onReadyForSpeech(Bundle bundle) {
                SpeechHelper.this.listening = true;
                if (SpeechHelper.this.listener != null) {
                    SpeechHelper.this.listener.onListening(true);
                }
            }

            @Override // android.speech.RecognitionListener
            public void onBeginningOfSpeech() {
            }

            @Override // android.speech.RecognitionListener
            public void onRmsChanged(float f) {
                if (SpeechHelper.this.listener != null) {
                    SpeechHelper.this.listener.onLevel(Math.max(0.0f, Math.min(1.0f, (f + 2.0f) / 12.0f)));
                }
            }

            @Override // android.speech.RecognitionListener
            public void onBufferReceived(byte[] bArr) {
            }

            @Override // android.speech.RecognitionListener
            public void onEndOfSpeech() {
                SpeechHelper.this.listening = false;
                if (SpeechHelper.this.listener != null) {
                    SpeechHelper.this.listener.onListening(false);
                }
            }

            @Override // android.speech.RecognitionListener
            public void onError(int i) {
                SpeechHelper.this.listening = false;
                if (SpeechHelper.this.listener != null) {
                    SpeechHelper.this.listener.onListening(false);
                    SpeechHelper.this.listener.onError(SpeechHelper.this.describe(i));
                }
            }

            @Override // android.speech.RecognitionListener
            public void onResults(Bundle bundle) {
                SpeechHelper.this.listening = false;
                if (SpeechHelper.this.listener != null) {
                    SpeechHelper.this.listener.onListening(false);
                }
                ArrayList<String> stringArrayList = bundle.getStringArrayList("results_recognition");
                if (stringArrayList != null && !stringArrayList.isEmpty() && SpeechHelper.this.listener != null) {
                    SpeechHelper.this.listener.onFinal(stringArrayList.get(0));
                } else if (SpeechHelper.this.listener != null) {
                    SpeechHelper.this.listener.onError("Didn't catch that. Try again.");
                }
            }

            @Override // android.speech.RecognitionListener
            public void onPartialResults(Bundle bundle) {
                ArrayList<String> stringArrayList = bundle.getStringArrayList("results_recognition");
                if (stringArrayList != null && !stringArrayList.isEmpty() && SpeechHelper.this.listener != null) {
                    SpeechHelper.this.listener.onPartial(stringArrayList.get(0));
                }
            }

            @Override // android.speech.RecognitionListener
            public void onEvent(int i, Bundle bundle) {
            }
        });
        Intent intent = new Intent("android.speech.action.RECOGNIZE_SPEECH");
        intent.putExtra("android.speech.extra.LANGUAGE_MODEL", "free_form");
        intent.putExtra("android.speech.extra.LANGUAGE", str);
        intent.putExtra("android.speech.extra.LANGUAGE_PREFERENCE", str);
        intent.putExtra("android.speech.extra.PARTIAL_RESULTS", true);
        intent.putExtra("android.speech.extra.MAX_RESULTS", 1);
        intent.putExtra("calling_package", this.ctx.getPackageName());
        try {
            this.recognizer.startListening(intent);
            this.listening = true;
            Listener listener = this.listener;
            if (listener != null) {
                listener.onListening(true);
            }
        } catch (Exception e) {
            this.listening = false;
            Listener listener2 = this.listener;
            if (listener2 != null) {
                listener2.onListening(false);
                this.listener.onError("Could not start the microphone: " + e.getClass().getSimpleName());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String describe(int i) {
        switch (i) {
            case 1:
            case 2:
                return "Speech recognition needs a network connection.";
            case 3:
                return "Microphone problem. Try again.";
            case 4:
                return "The speech service did not answer. Try again.";
            case 5:
                return "Speech was interrupted. Try again.";
            case IconView.BACK /* 6 */:
                return "No speech heard. Tap the mic and speak.";
            case IconView.TRASH /* 7 */:
                return "Didn't catch that. Try again.";
            case IconView.CLOSE /* 8 */:
                return "The recogniser is busy. Wait a second and try again.";
            case IconView.SPEAKER /* 9 */:
                return "Microphone permission is needed for voice input.";
            default:
                return "Speech recognition failed. Try again.";
        }
    }

    public void stop() {
        this.main.post(new Runnable() { // from class: com.ajmal.ajuone.SpeechHelper$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                SpeechHelper.this.stopInternal();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopInternal() {
        this.listening = false;
        SpeechRecognizer speechRecognizer = this.recognizer;
        if (speechRecognizer != null) {
            try {
                speechRecognizer.stopListening();
                this.recognizer.cancel();
            } catch (Exception e) {
            }
            try {
                this.recognizer.destroy();
            } catch (Exception e2) {
            }
            this.recognizer = null;
        }
    }

    public void speak(String str) {
        speak(str, null);
    }

    public void speak(String str, String str2) {
        Locale locale;
        int language;
        if (!this.ttsReady || str == null) {
            return;
        }
        String forSpeech = forSpeech(str);
        if (forSpeech.isEmpty()) {
            return;
        }
        if ("ml".equals(str2) || (str2 == null && hasMalayalam(str))) {
            locale = new Locale("ml", "IN");
        } else {
            locale = new Locale("en", "IN");
        }
        int language2 = this.tts.setLanguage(locale);
        if ((language2 == -1 || language2 == -2) && ((language = this.tts.setLanguage(new Locale("en", "IN"))) == -1 || language == -2)) {
            this.tts.setLanguage(Locale.US);
        }
        try {
            this.tts.speak(forSpeech, 0, null, "ajuone");
        } catch (Exception e) {
        }
    }

    public void stopSpeaking() {
        TextToSpeech textToSpeech = this.tts;
        if (textToSpeech != null) {
            try {
                textToSpeech.stop();
            } catch (Exception e) {
            }
        }
    }

    public void shutdown() {
        stopInternal();
        TextToSpeech textToSpeech = this.tts;
        if (textToSpeech != null) {
            try {
                textToSpeech.stop();
                this.tts.shutdown();
            } catch (Exception e) {
            }
            this.tts = null;
        }
    }

    public static boolean hasMalayalam(String str) {
        if (str == null) {
            return false;
        }
        for (int i = 0; i < str.length(); i++) {
            char charAt = str.charAt(i);
            if (charAt >= 3328 && charAt <= 3455) {
                return true;
            }
        }
        return false;
    }

    static String forSpeech(String str) {
        String trim = str.replaceAll("```[\\s\\S]*?```", " code block. ").replaceAll("`([^`]*)`", "$1").replaceAll("\\*\\*([^*]*)\\*\\*", "$1").replaceAll("(?m)^\\s*[-*]\\s+", "").replaceAll("(?m)^\\s*#+\\s*", "").replaceAll("\\[([^\\]]*)\\]\\(([^)]*)\\)", "$1").replaceAll("https?://\\S+", "link").replaceAll("\\s+", " ").trim();
        return trim.length() > 900 ? trim.substring(0, 900) : trim;
    }
}
