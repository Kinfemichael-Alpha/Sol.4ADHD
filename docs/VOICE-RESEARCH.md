# Offline voice capture: research (ROADMAP 4.3.14)

Goal: say a thought out loud and have it land in Brain Dump, with no audio
leaving the phone. Solnest's release build has no INTERNET permission
(only the debug and profile manifests have it), so it cannot use the network
at all. Any option must keep that.

## Options

| Option | Offline | Size cost | Problem |
|---|---|---|---|
| `speech_to_text` (Android recognizer) | Only if the phone has the offline language pack and the plugin forces on-device mode | none | The plugin's documented Android setup requires the INTERNET permission because recognition "may use remote services". Adding it removes our no-network guarantee. |
| Vosk (`vosk_flutter` and forks) | Yes, fully | about 40 MB for the small English model, per APK | The original plugin is not maintained and there are several forks of unclear quality. English-only small model is less accurate than Google's. |
| Whisper (`whisper_ggml` and similar) | Yes, fully | 75 MB or more | Slow on mid-range phones; heavy battery use. |
| Keyboard microphone (Gboard and others) | Depends on the keyboard | none | Not under our control, but it already works in every text field. |

## Recommendation

Do not build voice capture before the first release.

- Every real option either breaks the no-network promise or adds 40 MB or more.
- People can already dictate into the Brain Dump text box with their keyboard's
  microphone, and the Android share sheet already sends text from other apps.
- Revisit after launch if users ask for it. If so, Vosk with a bundled small
  model is the only option that keeps the promise; plan for a separate build
  flavor so the default download stays small.
