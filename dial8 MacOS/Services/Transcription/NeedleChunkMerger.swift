import Foundation

/// Overlapping 30 s windows and the overlap merge described in
/// docs/cactus-needle-implementation.md §3.3.1.
enum NeedleChunkMerger {
    static let windowSeconds: Double = 30
    static let overlapSeconds: Double = 5

    struct Window {
        let start: Double      // seconds, whole-recording clock
        let end: Double
        let sampleRange: Range<Int>
    }

    struct Token {
        let text: String
        let mid: Double?       // absolute time-midpoint; nil when the window had no word times
    }

    struct WindowResult {
        let window: Window
        let tokens: [Token]
    }

    static func windows(sampleCount: Int, sampleRate: Int) -> [Window] {
        guard sampleCount > 0 else { return [] }
        let size = Int(windowSeconds) * sampleRate
        let hop = Int(windowSeconds - overlapSeconds) * sampleRate
        var result: [Window] = []
        var start = 0
        while true {
            let end = min(start + size, sampleCount)
            result.append(Window(start: Double(start) / Double(sampleRate),
                                 end: Double(end) / Double(sampleRate),
                                 sampleRange: start..<end))
            if end >= sampleCount { break }
            start += hop
        }
        return result
    }

    /// Tokens for one window. Word times are relative to the window and are re-based and clamped here.
    static func tokens(text: String, words: [(word: String, start: Double, end: Double)], window: Window) -> [Token] {
        let timed = words.compactMap { entry -> Token? in
            let word = entry.word.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !word.isEmpty else { return nil }
            let s = min(max(window.start + entry.start, window.start), window.end)
            let e = max(min(window.start + entry.end, window.end), s)
            return Token(text: word, mid: (s + e) / 2)
        }
        if !timed.isEmpty { return timed }
        return text.split(whereSeparator: { $0.isWhitespace }).map { Token(text: String($0), mid: nil) }
    }

    static func merge(_ results: [WindowResult]) -> String {
        guard var merged = results.first?.tokens else { return "" }
        var previousEnd = results.first!.window.end
        for next in results.dropFirst() {
            merged = mergeSeam(merged, next.tokens, overlapStart: next.window.start, overlapEnd: previousEnd)
            previousEnd = next.window.end
        }
        return merged.map(\.text).joined(separator: " ")
    }

    private static func normalized(_ word: String) -> String {
        word.lowercased().filter { $0.isLetter || $0.isNumber }
    }

    private static func mergeSeam(_ a: [Token], _ b: [Token], overlapStart: Double, overlapEnd: Double) -> [Token] {
        let fallbackSpan = 20
        // Candidate regions: tokens that fall inside the overlap, or the nearest few when untimed.
        let aTail: Int = {
            if a.allSatisfy({ $0.mid != nil }) {
                return a.firstIndex(where: { $0.mid! >= overlapStart }) ?? a.count
            }
            return max(0, a.count - fallbackSpan)
        }()
        let bHead: Int = {
            if b.allSatisfy({ $0.mid != nil }) {
                return b.firstIndex(where: { $0.mid! > overlapEnd }) ?? b.count
            }
            return min(b.count, fallbackSpan)
        }()

        // Text cross-check: longest run of identical normalised words, at least 2 long.
        let aWords = a[aTail...].map { normalized($0.text) }
        let bWords = b[..<bHead].map { normalized($0.text) }
        var best = (length: 0, aEnd: 0, bEnd: 0)
        if !aWords.isEmpty && !bWords.isEmpty {
            var lengths = Array(repeating: Array(repeating: 0, count: bWords.count + 1), count: aWords.count + 1)
            for i in 1...aWords.count {
                for j in 1...bWords.count where !aWords[i - 1].isEmpty && aWords[i - 1] == bWords[j - 1] {
                    lengths[i][j] = lengths[i - 1][j - 1] + 1
                    if lengths[i][j] > best.length { best = (lengths[i][j], i, j) }
                }
            }
        }
        if best.length >= 2 {
            return Array(a[..<(aTail + best.aEnd)]) + Array(b[best.bEnd...])
        }

        let aTimed = a.allSatisfy { $0.mid != nil }
        let bTimed = b.allSatisfy { $0.mid != nil }
        if aTimed && bTimed {
            let midpoint = (overlapStart + overlapEnd) / 2
            return a.filter { $0.mid! < midpoint } + b.filter { $0.mid! >= midpoint }
        }

        print("⚠️ Needle seam at \(String(format: "%.2f", overlapStart))–\(String(format: "%.2f", overlapEnd)) s could not be merged; keeping both sides. A: \"\(a[aTail...].map(\.text).joined(separator: " "))\" B: \"\(b[..<bHead].map(\.text).joined(separator: " "))\"")
        return a + b
    }
}
