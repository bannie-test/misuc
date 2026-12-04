# Melody Maker (Android)

**Download:** [MelodyMaker.apk](MelodyMaker.apk) (Android 6.0+). Open it on your phone and allow "Install unknown apps".

Compose music by choosing an instrument for each track and typing notes (or tapping the on-screen piano).
Everything runs offline; sounds are synthesized live (no sample downloads).

## Features
- Multiple tracks, 17 instruments: Piano, Electric Piano, Organ, Acoustic Guitar, Bass, Violin, Cello,
  String Ensemble, Choir, Trumpet, Clarinet, Flute, Marimba, Music Box, Synth Lead, Synth Pad, Drum Kit
- Note input: `C4 D# Bb3`, solfège `Do Re Mi Fa Sol La Si`, durations `/w /h /q /e /s /8t /q.`,
  chords `C4+E4+G4` or `Cmaj3 Am Gdom7`, rests `R`, ties `~`, repeats `[ ... ]x4`, drums `K S H O C T L P`
- **🎹 Piano screen**: a full-screen piano (88 keys, scroll with the key map) with realistic key action: the key travels
  down and the hammer strikes after an adjustable delay (default 40 ms; softer touches are slower and quieter, tap near the
  front edge of a key to play louder). Holding a key lets the note ring, releasing it damps the string; Sustain pedal
  (hold `Space` on a computer), multi-finger chords and glissando. Computer keys `A W S E D … ;` play from the first C shown.
- Piano roll preview with playhead; tempo, beats per bar, transpose, reverb, loop, mute/solo, volume/pan
- **Audio → Notes**: convert an MP3/WAV/M4A/OGG melody into editable note symbols (pitch detection + tempo detection)
- Save songs on the device; export **WAV** (audio) and **MIDI** (open in MuseScore, FL Studio, etc.)

## Web version
The same app runs in the browser: it installs like an app (PWA) and works offline.
On a computer you can also play the piano with the keyboard (`A W S E D F T G Y H U J K O L P ;`,
`Z`/`X` change octave, `Space` plays/stops) and drag an MP3 onto the page to convert it to notes.

- **Live site:** https://bannie-test.github.io/misuc/
- **Deployment:** `.github/workflows/deploy-pages.yml` builds and publishes the site on every push to the
  `web` branch (or run it by hand from the Actions tab). One-time setup: Settings → Pages → Source: *GitHub Actions*.
- **Run locally:** `./build-web.sh && cd _site && python3 -m http.server 8000`, then open http://localhost:8000
- `build-web.sh` copies `assets/index.html` (shared with the Android app) and adds the PWA files from `web/`.

## Build (Android)
```
sudo apt install android-sdk-platform-23 aapt apksigner zipalign dalvik-exchange default-jdk
./build.sh            # -> MelodyMaker.apk (signed with a generated debug key)
```
The UI is `assets/index.html` (open it in a desktop browser to develop quickly);
`src/.../MainActivity.java` is a WebView shell that also saves exported files via the system file picker.
