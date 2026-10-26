import Foundation
import Darwin

enum NeedleError: LocalizedError {
    case libraryMissing(String)
    case libraryLoad(String)
    case missingSymbol(String)
    case weightsMissing(String)
    case weightsLoad(String)
    case notReady(String)
    case transcription(String)
    case badOutput(String)
    case unsupportedAudio(String)
    case unsupportedLanguage(String)

    var errorDescription: String? {
        switch self {
        case .libraryMissing(let path): return "Needle engine not found in the app bundle (\(path))."
        case .libraryLoad(let reason): return "Needle engine failed to load: \(reason)"
        case .missingSymbol(let name): return "Needle engine is missing \(name)."
        case .weightsMissing(let path): return "Needle model not found in the app bundle (\(path))."
        case .weightsLoad(let reason): return "Needle model failed to load: \(reason)"
        case .notReady(let reason): return "Needle is not ready: \(reason)"
        case .transcription(let reason): return "Needle transcription failed: \(reason)"
        case .badOutput(let reason): return "Needle returned unreadable output: \(reason)"
        case .unsupportedAudio(let reason): return "Needle can't read this recording: \(reason)"
        case .unsupportedLanguage(let code): return "Needle doesn't support the language \"\(code)\". Pick English, German, French, Spanish, Italian, Dutch, Polish or Auto, or switch the engine to Whisper."
        }
    }
}

/// Runtime bindings to libneedle's C API, resolved with dlopen/dlsym.
///
/// Signatures are taken from the cactus-needle Python package's ctypes bindings
/// (needle/agent/whistle.py), engine 3.1.0.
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
        guard FileManager.default.fileExists(atPath: url.path) else {
            throw NeedleError.libraryMissing(url.path)
        }
        guard let handle = dlopen(url.path, RTLD_NOW | RTLD_LOCAL) else {
            throw NeedleError.libraryLoad(String(cString: dlerror()))
        }
        func symbol<T>(_ name: String, _: T.Type) throws -> T {
            guard let pointer = dlsym(handle, name) else { throw NeedleError.missingSymbol(name) }
            return unsafeBitCast(pointer, to: T.self)
        }
        return NeedleLibrary(load: try symbol("needle_load", Load.self),
                             transcribe: try symbol("needle_transcribe", Transcribe.self),
                             lastError: try symbol("needle_last_error", LastError.self))
    }

    func errorMessage() -> String {
        lastError().map { String(cString: $0) } ?? "unknown needle error"
    }
}
