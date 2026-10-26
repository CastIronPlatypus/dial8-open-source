# Implementing Cactus Needle (Whistle STT) in Dial8

Status: plan only, nothing implemented. Written 2026-10-25 from a read of this repo and of `/data/projects/CastIronPlatypus/cactus_needle_transcribe` (the reference integration).

## 1. What "Cactus Needle" actually is for Dial8

`cactus-needle` (PyPI, v3.1.1) is a Python wrapper around a single native C library, `libneedle.dylib`. Speech-to-text is the **Whistle** model, which runs on that same engine. The Python layer is only `ctypes` glue; everything Dial8 needs is the dylib plus one weights file.

| Piece | Where it is on ShadowGoose now | Facts |
| --- | --- | --- |
| Engine | `~/.cache/cactus-needle/v3/3.1.0/libneedle.dylib` | 1.0 MB, arm64 only, minOS 11.0, ad-hoc signed, install name `@rpath/libneedle.dylib`, links only libc++ and libSystem. No network strings in the binary (Python's telemetry lives in Python only). |
| Weights | `~/.cache/cactus-needle/whistle/2.0.0/whistle.cact` | 16 MB. Published at Hugging Face `Cactus-Compute/whistle`, file `whistle.cact`. |
| Engine source of truth | HF `Cactus-Compute/needle3`, wheel `python/cactus_needle-3.1.0-py3-none-macosx_11_0_arm64.whl`, member `needle/libneedle3.dylib` | This is how `needle/agent/fetch.py` obtains it. |

Smoke test I ran today via the reference repo's venv on a 12 s clip of `meeting.wav`: model load 0.04 s, transcription 0.04 s, ttft 18 ms, ~890 tok/s. That is far faster than shelling out to whisper.cpp with `ggml-small.bin`.

### The C API (derived from `needle/agent/whistle.py` and `needle/__init__.py`)

No header ships with the package. These signatures are reconstructed from the `ctypes` bindings and confirmed against `nm -gU` exports:

```c
// Loads a .cact archive from memory. Returns < 0 on failure.
int needle_load(const char *data, uint64_t size);

// samples: 16 kHz mono float32 in [-1, 1], at most 30 s (480 000 samples).
// language: "en","de","fr","es","it","nl","pl", or NULL to auto-detect.
// keywords: newline-separated bias words/phrases, or NULL.
// word_timestamps: 0 or 1.
// out/out_size: caller-owned buffer; receives a NUL-terminated JSON object.
// Returns < 0 on failure.
int needle_transcribe(const float *samples, int count,
                      const char *language, const char *keywords,
                      int word_timestamps, char *out, int out_size);

// Last error message for the calling thread/process.
const char *needle_last_error(void);

// Also exported, not needed for dictation: needle_init, needle_complete,
// needle_embed, needle_reset, needle_models, needle_set_audio.
```

Output JSON: `{"text", "language", "ttft_ms", "decode_tps"}` plus `"words": [{word,start,end,probability}]` when timestamps are requested. The Python wrapper uses a 256 KiB (`1 << 18`) output buffer.

Constraints the reference code establishes:

- **30 s hard ceiling per call.** `cactus_needle_transcribe/pipeline/asr.py` windows audio in 30 s chunks for exactly this reason.
- **One loaded model per process, not thread-safe.** `Whistle` says so in its docstring; all calls must go through one serial queue.
- **Only 7 languages:** en, de, fr, es, it, nl, pl.
- **Keyword biasing** is supported and cheap.
- Near-silence windows can return text with no word times; the reference keeps the text rather than dropping it. For dictation we don't request word times, so this only matters if meeting mode is ported later.

## 2. How Dial8 transcribes today (the seam we're replacing)

- `AudioRecordingService` / `AudioEngineService` already capture **16 kHz mono PCM WAV**, which is exactly Whistle's input format. No resampling is needed.
- Two call sites invoke the engine:
  - `AudioTranscriptionService.processCurrentAudioFile(at:mode:)` handles the final segment on key release (`AudioSegmentationService.handleFinalSegment`).
  - `AudioProcessingQueueService.processWithWhisper(audioURL:timestamp:)` handles streaming segments split on silence.
- Both call `WhisperManager.shared.transcribe(audioURL:mode:targetLanguage:completion:)`. That spawns `Resources/Whisper/whisper` (whisper.cpp CLI) with `ggml-*.bin` from `~/Library/Application Support/Whisper/`, writes a `.txt`, reads it back and strips `[...]`, `(...)` and `♪`.
- Results go to `TranscriptionResultHandler.shared.handleTranscriptionResult`, which runs text replacements and insertion. That stays untouched.
- `WhisperManager.transcribeWithTimestamps` exists but has **no callers**. Ignore it.

Defects in the current seam that matter for this work. The first is the reason Dial8 broke this week:

1. **Silent failure.** Both call sites `print("Transcription error: …")` and drop the result. When the model file vanished on Oct 24, the HUD waveform showed and nothing was ever typed. That violates Fail Loud (rule 1).
2. **Silent fallback to a server.** When `isReady` is false, both sites POST to `http://localhost:8180/stt`, which doesn't exist (rule 14).
3. **Language default mismatch.** `AudioProcessingQueueService` and `AudioTranscriptionService` default `selectedLanguage` to `"english"`, but the picker writes codes (`"en"`, `"auto"`). Whisper tolerated this; Whistle will not.
4. **Block mode can exceed 30 s.** In non-streaming mode the whole hold is one file, so a long dictation exceeds Whistle's ceiling. Windowing is mandatory.

## 3. Target design

```
WAV (16 kHz mono) ──► TranscriptionEngine (protocol)
                          ├─ WhisperEngine  (existing WhisperManager, unchanged behavior)
                          └─ NeedleEngine   (new: dlopen libneedle, serial queue, 30 s windows)
                     ──► TranscriptionResultHandler (unchanged)
                     ✗ any error ──► HUD/notification error (new), never print-and-drop
```

### 3.1 Files to add

All of these sit under the synchronized root groups, so dropping them in the folder adds them to the target with no `.pbxproj` source edits.

| Path | Purpose |
| --- | --- |
| `dial8 MacOS/Services/Transcription/TranscriptionEngine.swift` | Protocol + `TranscriptionEngineKind` enum + router singleton. |
| `dial8 MacOS/Services/Transcription/NeedleEngine.swift` | The Needle implementation. |
| `dial8 MacOS/Services/Transcription/NeedleLibrary.swift` | `dlopen`/`dlsym` bindings to the C API. |
| `dial8 MacOS/Services/Transcription/WAVReader.swift` | WAV → `[Float]` via `AVAudioFile`. |
| `Resources/Needle/libneedle.dylib` | Vendored engine, copied to `Contents/Frameworks/`. |
| `Resources/Needle/whistle.cact` | Vendored weights, a bundle resource. See 3.4 for the download alternative. |
| `Resources/Needle/VERSION` | `engine 3.1.0 / whistle 2.0.0` plus the SHA-256 of both files. |

### 3.2 Binding strategy: `dlopen`, not link-time

Load the library at runtime with `dlopen(Bundle.main.privateFrameworksURL!/libneedle.dylib, RTLD_NOW)` and resolve the three symbols with `dlsym` into `@convention(c)` typealiases. Why:

- No bridging header, no `LIBRARY_SEARCH_PATHS` or `OTHER_LDFLAGS` edits. The project has neither today.
- A missing or broken dylib becomes a catchable, surfaced error at startup instead of a dyld crash at launch.
- `com.apple.security.cs.disable-library-validation` is already `true` in `dial8_MacOS.entitlements`, so loading a separately-signed dylib under the hardened runtime is already permitted. Re-signing on copy makes it moot anyway.

```swift
// NeedleLibrary.swift (sketch)
import Darwin

struct NeedleLibrary {
    typealias Load = @convention(c) (UnsafePointer<CChar>, UInt64) -> Int32
    typealias Transcribe = @convention(c) (UnsafePointer<Float>, Int32,
        UnsafePointer<CChar>?, UnsafePointer<CChar>?, Int32,
        UnsafeMutablePointer<CChar>, Int32) -> Int32
    typealias LastError = @convention(c) () -> UnsafePointer<CChar>?

    let load: Load
    let transcribe: Transcribe
    let lastError: LastError

    static func open(at url: URL) throws -> NeedleLibrary {
        guard let handle = dlopen(url.path, RTLD_NOW | RTLD_LOCAL) else {
            throw NeedleError.libraryLoad(String(cString: dlerror()))
        }
        func sym<T>(_ name: String, _: T.Type) throws -> T {
            guard let p = dlsym(handle, name) else { throw NeedleError.missingSymbol(name) }
            return unsafeBitCast(p, to: T.self)
        }
        return NeedleLibrary(load: try sym("needle_load", Load.self),
                             transcribe: try sym("needle_transcribe", Transcribe.self),
                             lastError: try sym("needle_last_error", LastError.self))
    }

    func errorMessage() -> String {
        lastError().map { String(cString: $0) } ?? "unknown needle error"
    }
}
```

### 3.3 `NeedleEngine`

```swift
final class NeedleEngine: TranscriptionEngine {
    static let shared = NeedleEngine()
    static let sampleRate = 16_000
    static let windowSamples = 30 * sampleRate          // engine ceiling
    static let supportedLanguages: Set<String> = ["en","de","fr","es","it","nl","pl"]

    private let queue = DispatchQueue(label: "com.dial8.needle", qos: .userInitiated) // serial: engine is not thread-safe
    private var lib: NeedleLibrary?
    private var output = [CChar](repeating: 0, count: 1 << 18)

    @Published private(set) var state: EngineState = .notLoaded   // .notLoaded / .ready / .failed(String)

    func prepare() { queue.async { /* open dylib, read whistle.cact into Data, needle_load; set state */ } }

    func transcribe(audioURL: URL, language: String?, keywords: [String],
                    completion: @escaping (Result<String, Error>) -> Void) {
        queue.async {
            // 1. guard state == .ready else fail loudly with the stored reason
            // 2. samples = try WAVReader.read16kMono(audioURL)  (throws if not 16 kHz mono)
            // 3. split samples into 30 s windows; for each call needle_transcribe with
            //    language (nil for auto) and keywords joined by "\n"; < 0 → throw lastError
            // 4. decode JSON, take "text", trim; join windows with " "
            // 5. apply the same bracket/♪ cleanup WhisperManager does, so downstream output looks the same
            // 6. completion on main
        }
    }
}
```

Notes:

- Hold the weights `Data` alive only for the `needle_load` call. The Python wrapper reads the file and passes the bytes; it doesn't keep them. Verify the engine copies them: if transcription crashes after the `Data` is freed, keep it as a stored property.
- Windows **overlap**, and the overlap is used to merge them after transcription (Jeff, 2026-10-25). See 3.3.1.
- Empty audio (count 0) and an empty `text` are both legitimate "no speech" results. Return `.success("")` and let the HUD say "no speech detected". Do not treat them as an error, and do not drop them silently either.

### 3.3.1 Overlapping chunks and overlap merge (decided by Jeff, 2026-10-25)

Audio longer than one window is split into overlapping windows, and the transcripts are merged using the overlap. Without the overlap, a word cut at a hard 30 s boundary gets mangled or lost.

- **Windowing.** Window length `W = 30 s` (the engine ceiling) and overlap `O = 5 s`, so windows advance by `W − O = 25 s`. Audio of 30 s or less is a single window with nothing to merge. Window *k* covers `[25k, 25k + 30)`, and the last window is clipped to the end of the audio. `W` and `O` are named constants; Jeff approved `O = 5 s` on 2026-10-25.
- **Transcribe with word timestamps.** Call `needle_transcribe` with `word_timestamps = 1` for every window of a multi-window recording. Re-base each word's times by the window offset onto the whole-recording clock, exactly as `cactus_needle_transcribe/pipeline/asr.py` `_clean_words` does, clamping each word into its window.
- **Merge at the overlap midpoint.** For adjacent windows A and B, the overlap is `[B.start, A.end]` and its midpoint is `m`. Keep A's words whose time-midpoint is `< m` and B's words whose time-midpoint is `≥ m`. Each region of audio is then taken from the window where it sits farther from an edge, which is where the model is most accurate.
- **Text cross-check at the seam.** Look for the longest run of identical normalised words (lowercase, punctuation stripped) where the end of A's overlap words matches the start of B's. If there is a run of 2 or more words, cut there instead of at `m`, keeping one copy. This catches timestamp jitter that would otherwise duplicate or drop a word at the seam.
- **No word times in a window.** The reference repo notes that near-silent windows can return text with no word times. If either side of a seam has text but no word times, that seam can't be merged by time. Use the text cross-check alone. If that finds no match, append both texts and **log a seam warning** with both texts, so a duplicate is traceable rather than silent.
- **Output.** Join the kept words with single spaces, then apply the bracket/♪ cleanup.
- **Streaming mode** segments on silence and normally stays under 30 s, so it usually gets one window. Overlap only applies when a single file is over 30 s.

### 3.4 Shipping the weights: bundle vs. download

**Decision (Jeff, 2026-10-25): bundle `whistle.cact` (16 MB) in the app.** The Oct 24 breakage was precisely a runtime-downloaded model disappearing from Application Support. Bundling removes that whole failure class, and 16 MB is smaller than the whisper binary plus any ggml model.

Alternative, if bundle size matters: download from `https://huggingface.co/Cactus-Compute/whistle/resolve/main/whistle.cact` into `~/Library/Application Support/Dial8/Needle/2.0.0/`, verify the SHA-256 against the pinned value in `VERSION`, and surface "model missing" loudly in the HUD. This is Jeff's call.

### 3.5 Copying the dylib into the app

Add `Needle/libneedle.dylib` to the existing **"Copy Files" → Frameworks** phase (`2368A9862D714F9D00BDFFE7`) the same way the three frameworks are. In `project.pbxproj`, inside the `2368A98F2D714FB200BDFFE7` exception set:

```
attributesByRelativePath = {
    ...
    Needle/libneedle.dylib = (CodeSignOnCopy, );
};
membershipExceptions = (
    ...
    Needle/libneedle.dylib,
);
```

Also add `Needle/libneedle.dylib` to the target's resource exception set (`236D39C32CDDA2E400F8B429`) so it is **not** also copied into `Resources/`. `whistle.cact` stays a normal resource. Doing this through Xcode's UI ("Build Phases → Copy Files → +, Code Sign On Copy ✓") produces the same edit with less risk; prefer that.

For the ad-hoc dev build used this week (`CODE_SIGN_IDENTITY="-"`), CodeSignOnCopy re-signs ad-hoc. Verify with `codesign -dv Dial8.app/Contents/Frameworks/libneedle.dylib`.

### 3.6 Engine selection and routing

- New `UserDefaults` key `transcriptionEngine`: `"needle"` | `"whisper"`. **The app always uses whatever this setting holds**; there is no other notion of a default engine (Jeff, 2026-10-25). When the setting has never been set, its initial value is `"whisper"` (Jeff, 2026-10-25).
- **Whisper stays a selectable engine permanently** (Jeff, 2026-10-25).
- `TranscriptionEngineRouter.shared.current` returns the active engine. `isReady` and an error message are published for the UI.
- Replace the two `WhisperManager.shared.transcribe(...)` calls with `TranscriptionEngineRouter.shared.current.transcribe(...)`.
- `WhisperManager` conforms to `TranscriptionEngine` via a thin extension. Its internals don't change.
- Do **not** build an automatic "Needle failed → try Whisper" path (rule 14). Switching engines is an explicit user setting only.

### 3.7 Language handling

Map the stored picker value to a Whistle language:

| Stored value | Passed to Needle |
| --- | --- |
| `"auto"` | `nil` (auto-detect) |
| `"english"` (legacy default in code) | `"en"`. Fix the two `?? "english"` defaults to `?? "auto"` at the same time. |
| One of the 7 supported codes | itself |
| Any other code (zh, ru, ko, ja, pt, tr, vi, fa, ar) | **Error, surfaced in the HUD:** "Needle doesn't support <language>; pick another language or switch the engine to Whisper." |

In `WhisperModelSelectionView`, when the engine is Needle, show only the supported languages plus Auto.

### 3.8 Keyword biasing from text replacements (decided by Jeff, 2026-10-25)

- Whistle takes a newline-separated `keywords` list. Dial8 can send it the **"replace with" text of every enabled text replacement** (the output side, not the triggers).
- New setting `needleKeywordsFromReplacements` (Bool), **default off**, shown in Settings as a toggle in the Needle engine section, labelled something like "Bias recognition toward my text-replacement words".
- When it's on, read the current replacements from `TextReplacementService` on every transcription, so edits apply immediately. Skip empty values, de-duplicate, and pass the list. When it's off, pass `NULL`.
- Replacements that are code or symbols (for example backtick snippets) are passed as-is. If any of them make recognition worse, filtering them out is a follow-up, not part of this work.

### 3.9 Fail-loud error surfacing (required, not optional)

Replace `print("Transcription error: \(error)")` in both call sites with a single `TranscriptionErrorPresenter.present(error)`. It shows the error in the HUD status (`HUDStatusView`) and posts a user notification, and it still logs. Remove the `sendAudioToBackend` path from the dictation flow, or gate it behind an explicit setting. A transcription that fails must be visible to Jeff within the same keypress.

### 3.10 Settings UI

In `WhisperModelSelectionView` (or a new "Engine" section in `UnifiedSettingsView`):

- An engine picker: Needle (Whistle, 16 MB, 7 languages, fastest) / Whisper (whisper.cpp, larger, more languages).
- Needle status: Ready / Failed: <reason> / Loading.
- Hide the Whisper model download list when Needle is selected.
- When Needle is selected, show the "Bias recognition toward my text-replacement words" toggle (default off; see 3.8).

## 4. Implementation order

Each step builds and runs on its own.

1. **Vendor the artifacts.** Copy the dylib and `.cact` into `Resources/Needle/`, write `VERSION` with SHA-256s, and wire the Copy Files phase. Build, then confirm `Contents/Frameworks/libneedle.dylib` exists and is signed.
2. **`NeedleLibrary` + `WAVReader`.** Add a debug-only startup self-test: load the model and transcribe 1 s of silence, logging the JSON. This proves the dlopen, symbols and signature.
3. **`NeedleEngine`**, with windowing and JSON decode.
4. **`TranscriptionEngine` protocol + router.** Make `WhisperManager` conform and switch the two call sites to the router. Behavior is unchanged while the default is still `whisper`.
5. **Fail-loud presenter.** Replace both print-and-drop sites and remove the localhost fallback from dictation.
6. **Language mapping** and the `"english"` default fix.
7. **Overlapping windows and overlap merge** (3.3.1).
8. **Settings UI:** the engine picker bound to `transcriptionEngine`, plus the keyword toggle.
9. **Keyword biasing** from replacement values, default off (3.8).

Whisper is not retired; it stays a selectable engine.

## 5. Verification (decided by Jeff, 2026-10-25)

Jeff will verify **manually, by using it** in the real app. There are no unit tests and no test target. After each build I'll install it the way we did this week and leave it running for Jeff to try. Things worth trying:

- a short phrase;
- a dictation over 30 s in block mode, to exercise overlap and merge;
- switching the engine in Settings and confirming the next dictation uses the other engine;
- the keyword toggle on and off;
- an unsupported language, which must show an error rather than doing nothing.

## 6. Decisions and open questions

Decided by Jeff, 2026-10-25:

1. Bundle `whistle.cact` in the app.
2. Whisper stays a selectable engine.
3. Needle chunks overlap, and the overlap is used to merge them (3.3.1).
4. Keyword biasing from the "replace with" values is available but off by default, with a setting for it (3.8).
5. Verification is manual use.
6. The engine used is whatever is set in Settings.

7. The engine setting starts as Whisper when it has never been set.
8. The overlap is 5 s.

## 7. Reference pointers

- Reference integration: `/data/projects/CastIronPlatypus/cactus_needle_transcribe/pipeline/asr.py` (windowing, absolute times, empty-word handling).
- Binding source of truth: `.../cactus_needle_transcribe/.venv/lib/python3.13/site-packages/needle/agent/whistle.py` (C signatures, buffer size, language list) and `needle/agent/fetch.py` (HF repos, pinned versions, wheel layout).
- Dial8 seams: `dial8 MacOS/Services/WhisperManager.swift:468`, `dial8 MacOS/Services/AudioServices/AudioTranscriptionService.swift:111`, `dial8 MacOS/Services/AudioServices/AudioProcessingQueueService.swift:89`.
