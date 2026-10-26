import Foundation

class TranscriptionResultHandler {
    static let shared = TranscriptionResultHandler()
    
    
    // Block mode text accumulation; each segment keeps the model pinned when it was transcribed
    private var accumulatedSegments: [(text: String, model: TranscriptionModelID)] = []
    private var accumulatedText: String { accumulatedSegments.map(\.text).joined(separator: " ") }
    private var isBlockMode: Bool = false
    private let textFormatter = TextFormatter()
    private let defaults: UserDefaults
    private let replacementService: TextReplacementService
    private let insert: (String, Bool) -> Void
    
    private convenience init() {
        self.init(defaults: .standard, replacements: .shared) { text, isTemporary in
            TranscriptionResultHandler.insertForReal(text, isTemporary: isTemporary)
        }
    }
    
    /// - Parameters:
    ///   - defaults: where the cleaning, punctuation and language settings are read.
    ///   - replacements: the store whose rules are applied.
    ///   - insert: receives the final processed text; `shared` types it into the focused app. Tests capture it instead, so no keystrokes are sent.
    init(defaults: UserDefaults, replacements: TextReplacementService, insert: @escaping (String, Bool) -> Void) {
        self.defaults = defaults
        self.replacementService = replacements
        self.insert = insert
    }
    
    private let queue = DispatchQueue(label: "com.dial8.transcriptionHandler")
    
    
    /// Set block mode state
    func setBlockMode(_ blockMode: Bool) {
        isBlockMode = blockMode
        print("📝 TranscriptionResultHandler: Block mode set to \(blockMode)")
        
        // Clear accumulated text when switching modes
        if !blockMode && !accumulatedSegments.isEmpty {
            // If switching from block to streaming mode, insert accumulated text
            insertAccumulatedText(accumulatedText)
            accumulatedSegments = []
        }
    }
    
    /// Get current accumulated text (for block mode)
    func getAccumulatedText() -> String {
        return accumulatedText
    }
    
    /// Clear accumulated text
    func clearAccumulatedText() {
        accumulatedSegments = []
        print("📝 TranscriptionResultHandler: Cleared accumulated text")
    }
    
    /// Insert accumulated text and clear buffer
    func flushAccumulatedText() {
        if !accumulatedSegments.isEmpty {
            // Clean the accumulated text before inserting
            Task {
                await cleanAndInsertAccumulatedText()
            }
        }
    }
    
    /// Clean text using Foundation Models and insert it (for streaming mode)
    private func cleanAndInsertText(_ text: String, model: TranscriptionModelID, isTemporary: Bool) async {
        // Check if cleaning is enabled in settings
        let cleaningEnabled = self.defaults.bool(forKey: "enableTranscriptionCleaning")
        
        if cleaningEnabled && TranscriptionCleaner.shared.isAvailable() && !text.isEmpty {
            do {
                print("🧹 TranscriptionResultHandler: Cleaning streaming text...")
                print("📝 Original text: \"\(text)\"")
                let cleanedText = try await TranscriptionCleaner.shared.cleanTranscription(text)
                print("✨ Cleaned text: \"\(cleanedText)\"")
                print("✅ TranscriptionResultHandler: Text cleaned successfully")
                
                await MainActor.run {
                    // Apply text replacements after AI cleaning but before insertion
                    let processedText = self.replacementService.applyReplacements(to: cleanedText, for: model)
                    self.handleTranscriptionInsertion(processedText, isTemporary: isTemporary)
                }
            } catch {
                print("⚠️ TranscriptionResultHandler: Cleaning failed, using original text")
                await MainActor.run {
                    // Apply text replacements even when cleaning fails
                    let processedText = self.replacementService.applyReplacements(to: text, for: model)
                    self.handleTranscriptionInsertion(processedText, isTemporary: isTemporary)
                }
            }
        } else {
            // If cleaning is disabled or unavailable, use original text
            await MainActor.run {
                var processedText = text
                
                // Apply auto-punctuation if enabled and this is final text
                let autoPunctuationEnabled = self.defaults.bool(forKey: "enableAutoPunctuation")
                if autoPunctuationEnabled && !isTemporary {
                    processedText = self.textFormatter.autoPunctuate(processedText)
                }
                
                // Apply text replacements
                processedText = self.replacementService.applyReplacements(to: processedText, for: model)
                self.handleTranscriptionInsertion(processedText, isTemporary: isTemporary)
            }
        }
    }
    
    /// Clean accumulated text using Foundation Models and insert it
    private func cleanAndInsertAccumulatedText() async {
        let segments = accumulatedSegments
        accumulatedSegments = []
        let processedText = await finishBlock(segments)
        insertAccumulatedText(processedText)
        print("📝 TranscriptionResultHandler: Flushed accumulated text")
    }
    
    /// Cleaning, auto-punctuation and the pinned model's replacements for one block of text. Returns only when all of it is done.
    /// One model for the whole block: replacements run after cleaning, as in streaming mode.
    /// Segments from different models (the engine changed mid-dictation) each get their own model's rules first, and no rules run after cleaning.
    func finishBlock(_ segments: [(text: String, model: TranscriptionModelID)]) async -> String {
        let models = Set(segments.map(\.model))
        let blockModel: TranscriptionModelID? = models.count == 1 ? models.first : nil
        let textToClean: String
        if let blockModel {
            textToClean = segments.map(\.text).joined(separator: " ")
            print("📝 TranscriptionResultHandler: Finishing \(segments.count) segment(s) pinned to \(blockModel.key)")
        } else {
            print("⚠️ TranscriptionResultHandler: Block mixes models \(models.map(\.key).sorted()); applying each segment's rules to that segment before cleaning")
            textToClean = segments.map { self.replacementService.applyReplacements(to: $0.text, for: $0.model) }.joined(separator: " ")
        }
        let applyBlockRules: (String) -> String = { text in
            blockModel.map { self.replacementService.applyReplacements(to: text, for: $0) } ?? text
        }
        
        // Check if cleaning is enabled in settings
        let cleaningEnabled = self.defaults.bool(forKey: "enableTranscriptionCleaning")
        
        if cleaningEnabled && TranscriptionCleaner.shared.isAvailable() {
            do {
                print("🧹 TranscriptionResultHandler: Cleaning accumulated text...")
                print("📝 Original text: \"\(textToClean)\"")
                let cleanedText = try await TranscriptionCleaner.shared.cleanTranscription(textToClean)
                print("✨ Cleaned text: \"\(cleanedText)\"")
                print("✅ TranscriptionResultHandler: Text cleaned successfully")
                // Apply text replacements after AI cleaning but before insertion
                return applyBlockRules(cleanedText)
            } catch {
                print("⚠️ TranscriptionResultHandler: Cleaning failed, using original text")
                // Apply text replacements even when cleaning fails
                return applyBlockRules(textToClean)
            }
        }
        
        // If cleaning is disabled or unavailable, use original text
        var processedText = textToClean
        
        // Apply auto-punctuation if enabled
        if self.defaults.bool(forKey: "enableAutoPunctuation") {
            processedText = self.textFormatter.autoPunctuate(processedText)
        }
        
        // Apply text replacements when cleaning is disabled
        return applyBlockRules(processedText)
    }
    
    /// Inserts final text and resets the insertion tracking; returns once both have happened on the main actor.
    @MainActor
    func insertFinal(_ text: String) {
        handleTranscriptionInsertion(text, isTemporary: false)
        TextInsertionService.shared.resetTextTrackingState()
    }
    
    /// Handles transcription for streaming mode
    /// - Parameters:
    ///   - transcription: The transcription text
    ///   - model: The model pinned when this text's transcription started; its rules are the ones applied
    ///   - recordingStartTime: When the recording started
    ///   - isTemporary: Whether this is a temporary transcription that might be replaced
    func handleTranscriptionResult(_ transcription: String, model: TranscriptionModelID, recordingStartTime: Date?, isTemporary: Bool = false) {
        print("🔤 TranscriptionResultHandler: Processing \(isTemporary ? "temporary" : "final") text [\(model.key)]: \"\(transcription)\"")
        
        queue.async { [weak self] in
            guard let self = self else { return }
            
            // Handle text insertion based on mode
            if self.isBlockMode && !isTemporary {
                    // In block mode, accumulate final text instead of inserting immediately
                    self.accumulatedSegments.append((text: transcription, model: model))
                    print("📝 TranscriptionResultHandler: Accumulated text in block mode: \"\(self.accumulatedText)\"")
                } else if !self.isBlockMode {
                    // In streaming mode, clean and insert text
                    if !isTemporary {
                        // For final text in streaming mode, apply cleaning
                        Task {
                            await self.cleanAndInsertText(transcription, model: model, isTemporary: false)
                        }
                    } else {
                        // For temporary text, insert without cleaning to maintain responsiveness
                        DispatchQueue.main.async {
                            print("📲 TranscriptionResultHandler: Inserting temporary text: \"\(transcription)\"")
                            // Apply text replacements to temporary text for immediate feedback
                            let processedText = self.replacementService.applyReplacements(to: transcription, for: model)
                            self.handleTranscriptionInsertion(processedText, isTemporary: true)
                        }
                    }
                }
                // In block mode, ignore temporary transcriptions (don't show them)
        }
    }
    
    /// Handles final text insertion without counting words - needed for backward compatibility
    func insertAccumulatedText(_ text: String) {
        queue.async { [weak self] in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                self.handleTranscriptionInsertion(text, isTemporary: false)
            }
            
            self.resetSession()
        }
    }
    
    
    /// Helper method to handle text insertion
    private func handleTranscriptionInsertion(_ text: String, isTemporary: Bool = false) {
        print("📝 Inserting \(isTemporary ? "temporary" : "final") text: \"\(text)\"")
        insert(text, isTemporary)
    }
    
    /// Types the text into the focused app and records final text in history.
    private static func insertForReal(_ text: String, isTemporary: Bool) {
        // Get the current language from UserDefaults
        let language = UserDefaults.standard.string(forKey: "selectedLanguage") ?? "auto"

        // Use the TextInsertionService to insert the text
        print("🔤 Calling TextInsertionService to insert \(isTemporary ? "temporary" : "final") text with language: \(language)")
        TextInsertionService.shared.insertText(text, language: language, isTemporary: isTemporary)
        
        // Add to history if it's final text (not temporary)
        if !isTemporary && !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            TranscriptionHistoryManager.shared.addTranscription(text)
        }

        // Word counting removed - no longer tracking usage
    }
    
    /// Reset the current speech session
    func resetSession() {
        queue.async { [weak self] in
            guard let self = self else { return }
            
            // Reset the text tracking state in TextInsertionService
            DispatchQueue.main.async {
                TextInsertionService.shared.resetTextTrackingState()
            }
        }
    }
    
    /// Called when silence is detected
    func handleSilenceDetected() {
        resetSession()
    }
} 