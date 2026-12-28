package com.ajmal.ajuone;

import android.os.Handler;
import android.os.Looper;
import com.ajmal.ajuone.ApiClient;
import com.ajmal.ajuone.ApiService;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class ApiService {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    /* loaded from: classes.dex */
    public interface Cb {
        void onError(String str);

        void onText(String str);
    }

    private ApiService() {
    }

    public static void ask(String str, String str2, String str3, String str4, final boolean z, final Cb cb) {
        final ApiClient apiClient = new ApiClient(str, str2);
        final ArrayList arrayList = new ArrayList();
        if (str3 != null) {
            try {
                if (!str3.isEmpty()) {
                    arrayList.add(new JSONObject().put("role", "system").put("content", str3));
                }
            } catch (Exception e) {
                MAIN.post(new Runnable() { // from class: com.ajmal.ajuone.ApiService$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        ApiService.Cb.this.onError("Could not prepare the request.");
                    }
                });
                return;
            }
        }
        arrayList.add(new JSONObject().put("role", "user").put("content", str4));
        new Thread(new Runnable() { // from class: com.ajmal.ajuone.ApiService$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                ApiService.lambda$ask$1(ApiService.Cb.this, z, apiClient, arrayList);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.ajmal.ajuone.ApiService$1, reason: invalid class name */
    /* loaded from: classes.dex */
    public class AnonymousClass1 implements ApiClient.ChatListener {
        final /* synthetic */ Cb val$cb;

        AnonymousClass1(Cb cb) {
            this.val$cb = cb;
        }

        @Override // com.ajmal.ajuone.ApiClient.ChatListener
        public void onDelta(String str) {
        }

        @Override // com.ajmal.ajuone.ApiClient.ChatListener
        public void onDone(String str, JSONArray jSONArray) {
            final String trim = str == null ? "" : str.trim();
            Handler handler = ApiService.MAIN;
            final Cb cb = this.val$cb;
            handler.post(new Runnable() { // from class: com.ajmal.ajuone.ApiService$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ApiService.AnonymousClass1.lambda$onDone$0(trim, cb);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public static /* synthetic */ void lambda$onDone$0(String str, Cb cb) {
            if (!str.isEmpty()) {
                cb.onText(str);
            } else {
                cb.onError("The API answered with an empty message.");
            }
        }

        @Override // com.ajmal.ajuone.ApiClient.ChatListener
        public void onError(String str, final String str2) {
            Handler handler = ApiService.MAIN;
            final Cb cb = this.val$cb;
            handler.post(new Runnable() { // from class: com.ajmal.ajuone.ApiService$1$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    ApiService.Cb.this.onError(str2);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$ask$1(Cb cb, boolean z, ApiClient apiClient, List list) {
        AnonymousClass1 anonymousClass1 = new AnonymousClass1(cb);
        if (!z) {
            apiClient.chat(list, anonymousClass1);
        } else {
            apiClient.agent(list, anonymousClass1);
        }
    }
}
