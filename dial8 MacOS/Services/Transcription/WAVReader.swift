import Foundation
import AVFoundation

enum WAVReader {
    /// Reads a 16 kHz mono recording as float samples in [-1, 1].
    /// Throws instead of resampling: Dial8 records at 16 kHz mono, so anything else is a bug upstream.
    static func read16kMono(_ url: URL) throws -> [Float] {
        let file: AVAudioFile
        do {
            file = try AVAudioFile(forReading: url, commonFormat: .pcmFormatFloat32, interleaved: false)
        } catch {
            throw NeedleError.unsupportedAudio("\(url.lastPathComponent): \(error.localizedDescription)")
        }
        let format = file.processingFormat
        guard format.sampleRate == 16_000, format.channelCount == 1 else {
            throw NeedleError.unsupportedAudio("expected 16 kHz mono, got \(Int(format.sampleRate)) Hz × \(format.channelCount) channels")
        }
        let frames = AVAudioFrameCount(file.length)
        if frames == 0 { return [] }
        guard let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frames) else {
            throw NeedleError.unsupportedAudio("could not allocate \(frames) frames")
        }
        try file.read(into: buffer)
        guard let channel = buffer.floatChannelData?[0] else {
            throw NeedleError.unsupportedAudio("no float channel data")
        }
        return Array(UnsafeBufferPointer(start: channel, count: Int(buffer.frameLength)))
    }
}
