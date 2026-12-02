# Novaauto Flutter concept (0.1.0)

This is a Flutter/Dart UI prototype for comparing the Novaauto product direction.

## Included
- Liquid-glass inspired dashboard and floating five-tab navigation
- Inbox conversation list
- Content planning view
- Automation workflow list with demo switches
- Account health and alert overview
- Light/dark theme toggle

## Run
1. Install Flutter SDK and Android SDK.
2. From this folder run:
   - `flutter pub get`
   - `flutter run`
3. To create an Android APK:
   - `flutter build apk --release`

## Important integration boundary
This prototype intentionally uses demo data and does not connect to Supabase, Composio, Instagram, or existing Edge Functions. It does not write to or modify the existing Novaauto backend.

The production integration should reuse the existing Novaauto backend through authenticated repository/service classes. Keep Instagram automation execution, webhook processing, and token refresh server-side; the Android app should be the control panel, not the automation worker.

## Status
Source prototype only. No APK has been built or tested in this environment.

## Build APK from an Android phone using GitHub Actions
1. Create a new GitHub repository.
2. Upload the contents of this project folder to the repository root (do not upload the ZIP as a single file).
3. Open the repository's **Actions** tab.
4. Select **Build Novaauto Android APK** and tap **Run workflow**.
5. When the run finishes, open it and download the `novaauto-android-apk` artifact.
6. Extract the downloaded artifact ZIP; it contains `app-release.apk`.
