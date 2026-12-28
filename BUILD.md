# Aju One — build notes

Package `com.ajmal.ajuone` · versionName **2.0.1** · versionCode **3** · minSdk 24 · targetSdk 34 · compileSdk 34

A private Android assistant. Chat runs on the owner's own Cloudflare Worker endpoint; voice in, spoken
replies, device commands, weather, news, notes, in-app updates.

## Layout

- `index.html` — the install page served at https://ajmalser.github.io/aju-one/
- `src/AndroidManifest.xml`, `src/res/`, `src/assets/`, `src/smali/`, `src/apktool.yml` — the app exactly as
  shipped in `AjuOne-2.0.1.apk`, decoded with apktool 2.11.1. This is the authoritative copy.
- `src/java/` — the same code as Java, decompiled with jadx 1.5.0, for reading and editing.

**Read this before editing.** The original hand-written sources and the original build script were lost when
the build machine expired, so this tree was decoded from the shipped 2.0.1 APK. It is complete and it
rebuilds (verified, see below), but `src/java` is decompiler output: comments are gone, local variable names
are meaningless, and compiler-generated lambda classes appear as ordinary classes. `src/smali` is exact.
Treat `src/java` as the working copy for small edits and `src/smali` as the reference when the two disagree.

## Toolchain that produced 2.0.0 and 2.0.1

- JDK 17 (`javac`, `keytool`)
- Android SDK build-tools **34.0.0** (`aapt2`, `d8`, `zipalign`, `apksigner`)
- Platform **android-34** (`android.jar`)
- **No Gradle, no AndroidX.** The app is framework-only Java, built with plain `aapt2` + `javac` + `d8` + `apksigner`.

## Rebuild the exact APK (route A, no Java compile)

    java -jar apktool_2.11.1.jar b src -o unsigned.apk --use-aapt2
    zipalign -f -p 4 unsigned.apk aligned.apk
    apksigner sign --ks ajuone.p12 --ks-pass pass:"$PW" --key-pass pass:"$PW" --out AjuOne-2.0.1.apk aligned.apk
    apksigner verify --print-certs AjuOne-2.0.1.apk

Verified on 2026-12-28: this rebuild of `src/` produces the same 138 `com.ajmal.ajuone` classes, the same
permission list, the same launcher activity and versionCode 3 / versionName 2.0.1 as the shipped APK, and it
still contains the call-confirmation strings.

## Rebuild after editing the Java (route B)

    BT=$ANDROID_HOME/build-tools/34.0.0
    AJAR=$ANDROID_HOME/platforms/android-34/android.jar

    $BT/aapt2 compile --dir src/res -o res.zip
    $BT/aapt2 link -o base.apk -I $AJAR --manifest src/AndroidManifest.xml -R res.zip \
        --java gen --min-sdk-version 24 --target-sdk-version 34 \
        --version-code 3 --version-name 2.0.1 -A src/assets --auto-add-overlay
    javac -source 8 -target 8 -nowarn -bootclasspath $AJAR -classpath $AJAR -d classes \
        $(find src/java gen -name '*.java')
    jar cf classes.jar -C classes .
    $BT/d8 --lib $AJAR --min-api 24 --output dex classes.jar
    (cd dex && zip -q ../base.apk classes.dex)
    $BT/zipalign -f -p 4 base.apk aligned.apk
    $BT/apksigner sign --ks ajuone.p12 --ks-pass pass:"$PW" --key-pass pass:"$PW" --out AjuOne-<version>.apk aligned.apk

Bump `android:versionCode` and `android:versionName` in `src/AndroidManifest.xml` for every release: the
`aapt2 link --version-code/--version-name` flags do **not** override the manifest attributes.

## Signing

- Keystore: vault entry **"Aju One APK signing keystore (PKCS12 base64)"** — base64 PKCS12 keystore in the
  username field, store/key password in the password field. Alias `ajuone`, file name `ajuone.p12`.
  It is never committed here.
- Certificate SHA-256 (an update will not install unless this stays identical):
  `81840e5b1351e05f3f85f822736e7ac06f05cf30d51d8bb398893222c44cf653`
  DN: `CN=Aju One, OU=Private, O=Ajmal, L=Kerala, C=IN`
- Check any build with `apksigner verify --print-certs AjuOne-<version>.apk`.

## No secrets in this repo

The device key is never in the app. The owner pastes it in Settings and it is encrypted with the Android
Keystore (`Crypto.java`). The only endpoints in the source are public: the worker base URL
`https://aju-api.wddgrt.workers.dev/v1`, the Open-Meteo endpoints, and the update feed.

## Publishing a release (the in-app update path)

1. Build and sign, with the versionCode bumped (2.0.0 = 2, 2.0.1 = 3, so the next release is 4).
2. Write `update.json` beside the APK:

       {"versionCode":4,"versionName":"2.0.2",
        "url":"https://github.com/AJMALSER/aju-one/releases/latest/download/AjuOne-2.0.2.apk",
        "notes":"...","sha256":"<sha256 of the signed apk>"}

3. Create the GitHub release `v<version>` and attach both files: `AjuOne-<version>.apk` and `update.json`.
   The app polls `https://github.com/AJMALSER/aju-one/releases/latest/download/update.json`, compares
   `versionCode` with its own, downloads the APK, checks the sha256 and the signing certificate, then opens
   the installer. A missing or malformed feed must fail silently, never block the app.
4. Update `index.html` so the install button points at
   `https://github.com/AJMALSER/aju-one/releases/latest/download/AjuOne-<version>.apk`, and commit it.
   Pages redeploys about a minute later.
5. Verify before reporting: fetch the feed, download the APK from the URL the feed names, compare the sha256,
   run `aapt2 dump badging` for versionCode/versionName and `apksigner verify --print-certs` for the
   certificate, and load the install page.

## What 2.0.1 changed

Calls never dial on their own. `DeviceActions.execute()` refuses a call command with
"Call needs a confirmation first."; `MainActivity.confirmCall()` looks the contact up and shows
"«name» എന്ന കോൺടാക്ടിനെ വിളിക്കട്ടെ? («number»)" with **വിളിക്കൂ** and **വേണ്ട** chips;
`DeviceActions.placeCall()` is the only code that starts a CALL or DIAL intent and is reached only from the
വിളിക്കൂ tap. Without the CALL_PHONE permission it opens the dialer prefilled instead of calling.
Torch, alarm, timer and open-app still run immediately, with no confirmation.
