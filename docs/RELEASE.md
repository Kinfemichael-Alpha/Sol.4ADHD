# Releasing Solnest (signed APK)

Only the owner does these steps. Never commit the keystore or any password.

## 1. Create the keystore (once, on your own computer)

```
keytool -genkeypair -v -keystore solnest-release.jks -alias solnest \
  -keyalg RSA -keysize 4096 -validity 10000
```

Keep `solnest-release.jks` and its passwords somewhere safe and backed up.
If you lose it, installed apps cannot be updated.

## 2. Add four GitHub Secrets

Repository, Settings, Secrets and variables, Actions, New repository secret:

| Name | Value |
|---|---|
| `ANDROID_KEYSTORE_BASE64` | output of `base64 -w0 solnest-release.jks` |
| `ANDROID_STORE_PASSWORD` | the keystore password |
| `ANDROID_KEY_ALIAS` | `solnest` |
| `ANDROID_KEY_PASSWORD` | the key password |

## 3. What happens next

On every push to `main`, CI signs the release APK with this key and publishes
it to the `latest-apk` release. Branches and pull requests never read the
secrets and keep using debug signing.

## Note for existing installs

The first signed build has a different signature from earlier debug builds.
Uninstall the old app once, then install the new APK.
