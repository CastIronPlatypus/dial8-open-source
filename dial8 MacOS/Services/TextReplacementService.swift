import Foundation

/// Text replacement rule with support for multiple trigger texts
struct TextReplacement: Codable, Identifiable {
    let id: UUID
    let triggerTexts: [String]  // Multiple texts that should be replaced (e.g., ["Sean", "Shawn", "Shaun"])
    let replacement: String     // What to replace them with (e.g., "Shaun")
    let enabled: Bool          // Whether this replacement is active
    let models: Set<String>?   // `TranscriptionModelID` keys this rule applies under; nil only for a legacy (v1) rule before migration
    
    init(triggerTexts: [String], replacement: String, enabled: Bool = true, models: Set<String>) {
        self.id = UUID()
        self.triggerTexts = triggerTexts.filter { !$0.isEmpty }
        self.replacement = replacement
        self.enabled = enabled
        self.models = models
    }
    
    // Convenience initializer for single trigger text
    init(triggerText: String, replacement: String, enabled: Bool = true, models: Set<String>) {
        self.init(triggerTexts: [triggerText], replacement: replacement, enabled: enabled, models: models)
    }
    
    // Initializer for updating existing replacement (preserving ID and enabled state)
    init(id: UUID, triggerTexts: [String], replacement: String, enabled: Bool, models: Set<String>?) {
        self.id = id
        self.triggerTexts = triggerTexts.filter { !$0.isEmpty }
        self.replacement = replacement
        self.enabled = enabled
        self.models = models
    }
    
    // Legacy support for old data format during migration
    enum CodingKeys: String, CodingKey {
        case id, triggerTexts, replacement, enabled, shortcut, models
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        replacement = try container.decode(String.self, forKey: .replacement)
        enabled = try container.decode(Bool.self, forKey: .enabled)
        models = try container.decodeIfPresent(Set<String>.self, forKey: .models)
        
        // Try to decode new format first, fall back to legacy format
        if let triggerTexts = try? container.decode([String].self, forKey: .triggerTexts) {
            self.triggerTexts = triggerTexts.filter { !$0.isEmpty }
        } else if let shortcut = try? container.decode(String.self, forKey: .shortcut) {
            // Legacy format migration
            self.triggerTexts = [shortcut].filter { !$0.isEmpty }
        } else {
            self.triggerTexts = []
        }
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(triggerTexts, forKey: .triggerTexts)
        try container.encode(replacement, forKey: .replacement)
        try container.encode(enabled, forKey: .enabled)
        try container.encode(models, forKey: .models)
    }
    
    /// A copy with a different set of models.
    func withModels(_ models: Set<String>) -> TextReplacement {
        TextReplacement(id: id, triggerTexts: triggerTexts, replacement: replacement, enabled: enabled, models: models)
    }
}

enum TextReplacementStoreError: LocalizedError {
    case undecodable(String)
    case writeRefused
    case encodeFailed(String)

    var errorDescription: String? {
        switch self {
        case .undecodable(let reason):
            return "Text replacements could not be read (\(reason)). The stored data was kept untouched and copied to textReplacements.corrupt; replacements are off until it is fixed."
        case .writeRefused:
            return "Text replacements were not saved: the stored data could not be read, and saving would overwrite it."
        case .encodeFailed(let reason):
            return "Text replacements could not be saved: \(reason)"
        }
    }
}

/// Simple service for managing text replacements
class TextReplacementService: ObservableObject {
    static let shared = TextReplacementService()
    
    @Published var replacements: [TextReplacement] = []
    @Published var isEnabled: Bool = true
    
    private let userDefaults: UserDefaults
    private let replacementsKey = "textReplacements"
    private let enabledKey = "textReplacementsEnabled"
    private let backupKey = "textReplacements.v1.backup"
    private let corruptKey = "textReplacements.corrupt"
    private let schemaVersionKey = "textReplacementsSchemaVersion"
    private let schemaVersion = 2
    
    /// D4: rules saved before models existed apply to Whisper Large V3 Turbo and Whisper Large V3.
    static let legacyModels: Set<String> = [TranscriptionModelID.whisperLargeV3Turbo.key, TranscriptionModelID.whisperLargeV3.key]
    
    /// Set when stored data exists but cannot be decoded. While set, nothing is written to `textReplacements`.
    private(set) var loadError: Error?
    
    /// - Parameter defaults: the store every read and write goes through. `shared` uses `.standard`; tests inject a `UserDefaults(suiteName:)` suite.
    init(defaults: UserDefaults = .standard) {
        self.userDefaults = defaults
        loadReplacements()
        isEnabled = userDefaults.bool(forKey: enabledKey)
    }
    
    /// The rules checked for `model`, enabled or not.
    func replacements(for model: TranscriptionModelID) -> [TextReplacement] {
        replacements.filter { $0.models?.contains(model.key) == true }
    }
    
    /// Apply the enabled text replacements checked for `model` to the given text
    func applyReplacements(to text: String, for model: TranscriptionModelID) -> String {
        guard isEnabled && !replacements.isEmpty else { return text }
        
        var processedText = text
        let enabledReplacements = replacements(for: model).filter { $0.enabled }
        var fired: [String] = []
        
        // Apply each replacement
        for replacement in enabledReplacements {
            // Apply each trigger text for this replacement
            for triggerText in replacement.triggerTexts {
                let before = processedText
                processedText = processedText.replacingOccurrences(
                    of: triggerText, 
                    with: replacement.replacement,
                    options: .caseInsensitive
                )
                if processedText != before { fired.append("\(triggerText) → \(replacement.replacement)") }
            }
        }
        
        print("🔁 Replacements [\(model.key)] \(enabledReplacements.count) rule(s) checked, fired: \(fired.isEmpty ? "none" : fired.joined(separator: ", "))")
        return processedText
    }
    
    /// Add a new replacement
    func addReplacement(_ replacement: TextReplacement) {
        replacements.append(replacement)
        saveReplacements()
    }
    
    /// Remove a replacement
    func removeReplacement(_ replacement: TextReplacement) {
        replacements.removeAll { $0.id == replacement.id }
        saveReplacements()
    }
    
    /// Update an existing replacement
    func updateReplacement(_ replacement: TextReplacement) {
        if let index = replacements.firstIndex(where: { $0.id == replacement.id }) {
            replacements[index] = replacement
            saveReplacements()
        }
    }
    
    /// Check or uncheck one model for one rule, and persist it
    func setModel(_ model: TranscriptionModelID, enabled: Bool, for id: UUID) {
        guard let index = replacements.firstIndex(where: { $0.id == id }) else {
            print("❌ TextReplacementService: setModel for unknown rule \(id)")
            return
        }
        var models = replacements[index].models ?? []
        if enabled {
            models.insert(model.key)
        } else {
            models.remove(model.key)
        }
        replacements[index] = replacements[index].withModels(models)
        saveReplacements()
    }
    
    /// Set enabled state
    func setEnabled(_ enabled: Bool) {
        isEnabled = enabled
        userDefaults.set(enabled, forKey: enabledKey)
    }
    
    private func saveReplacements() {
        if let loadError {
            print("❌ TextReplacementService: refusing to save over unreadable data: \(loadError.localizedDescription)")
            TranscriptionErrorPresenter.present(TextReplacementStoreError.writeRefused)
            return
        }
        do {
            let data = try JSONEncoder().encode(replacements)
            userDefaults.set(data, forKey: replacementsKey)
            userDefaults.set(schemaVersion, forKey: schemaVersionKey)
        } catch {
            print("❌ TextReplacementService: encode failed: \(error)")
            TranscriptionErrorPresenter.present(TextReplacementStoreError.encodeFailed(error.localizedDescription))
        }
    }
    
    private func loadReplacements() {
        guard let data = userDefaults.data(forKey: replacementsKey) else {
            // Start with some default replacements showing the new capabilities
            let models = TextReplacementService.legacyModels
            replacements = [
                TextReplacement(triggerTexts: ["PM", "product mgr"], replacement: "product manager", models: models),
                TextReplacement(triggerTexts: ["CEO", "chief exec"], replacement: "chief executive officer", models: models),
                TextReplacement(triggerTexts: ["btw", "by the way"], replacement: "by the way", models: models),
                TextReplacement(triggerTexts: ["Sean", "Shawn", "Shaun"], replacement: "Shaun", models: models)
            ]
            return
        }
        
        let loadedReplacements: [TextReplacement]
        do {
            loadedReplacements = try JSONDecoder().decode([TextReplacement].self, from: data)
        } catch {
            // Fail loud: keep the bytes, copy them aside, never seed or overwrite.
            print("❌ TextReplacementService: stored replacements (\(data.count) bytes) do not decode: \(error)")
            userDefaults.set(data, forKey: corruptKey)
            replacements = []
            let failure = TextReplacementStoreError.undecodable(String(describing: error))
            loadError = failure
            TranscriptionErrorPresenter.present(failure)
            return
        }
        
        replacements = loadedReplacements
        if userDefaults.integer(forKey: schemaVersionKey) < schemaVersion {
            migrateToV2(rawData: data)
        }
    }
    
    /// One-time v1 -> v2 migration: back up the raw bytes, give legacy rules the D4 models, save, then stamp the version.
    private func migrateToV2(rawData: Data) {
        if userDefaults.data(forKey: backupKey) == nil {
            userDefaults.set(rawData, forKey: backupKey)
        } else {
            print("⚠️ TextReplacementService: \(backupKey) already exists; keeping the earlier backup")
        }
        var migrated = 0
        replacements = replacements.map { rule in
            guard rule.models == nil else { return rule }
            migrated += 1
            return rule.withModels(TextReplacementService.legacyModels)
        }
        saveReplacements()
        print("🔁 TextReplacementService: migrated \(migrated) of \(replacements.count) rule(s) to schema v\(schemaVersion) with models \(TextReplacementService.legacyModels.sorted())")
    }
}
