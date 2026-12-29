# Release build

## App bundle

Google Play requires an Android App Bundle (`.aab`) for new apps and updates.

```bash
./gradlew :app:bundleRelease
# Output: app/build/outputs/bundle/release/app-release.aab
```

For KMP/CMP projects, the Android app module still produces the bundle; shared
code is compiled into it. Verify the bundle with bundletool or Play Console's
bundle explorer before rollout.

## Versioning

- `versionCode`: integer, must increase with every upload to any track
- `versionName`: user-visible string, e.g. `1.4.0`
- A rejected or halted release still consumes its `versionCode` — bump again

## R8 / minification

```kotlin
buildTypes {
    release {
        isMinifyEnabled = true
        isShrinkResources = true
        proguardFiles(
            getDefaultProguardFile("proguard-android-optimize.txt"),
            "proguard-rules.pro"
        )
    }
}
```

- Test the **release** build on a real device: login, payments, deep links,
  notifications, and any reflection/serialization-heavy feature
- Keep rules are usually needed for kotlinx.serialization, Retrofit/Ktor
  models, and JNI — add them per library docs, not by disabling R8
- Upload the R8 mapping file so Play Console crash reports are readable

## Signing

- Enrol in Play App Signing; Google holds the app signing key
- You sign uploads with an **upload key** — back it up in two places
- Never commit keystores or passwords; use `keystore.properties` (gitignored)
  locally and secret storage in CI
- Debug-signed builds are rejected by Play — check the signing config of the
  release variant explicitly

## Pre-upload sanity

- [ ] `targetSdk` meets the current Play requirement (verify in Play Console)
- [ ] No `android:debuggable="true"` in the release manifest
- [ ] Production base URLs only; no staging/localhost endpoints
- [ ] No verbose logging of tokens, passwords, or personal data
- [ ] App works offline / on slow network without crashing
- [ ] Permissions requested are the minimum the features need
