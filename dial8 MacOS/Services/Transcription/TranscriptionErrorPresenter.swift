import AppKit

/// Shows transcription failures on screen so a failed dictation is never silent.
enum TranscriptionErrorPresenter {
    private static var panel: NSPanel?
    private static var dismissWork: DispatchWorkItem?

    static func present(_ error: Error) {
        let message = error.localizedDescription
        print("❌ Transcription failed: \(message)")
        DispatchQueue.main.async { show(message) }
    }

    private static func show(_ message: String) {
        NSSound.beep()
        dismissWork?.cancel()
        panel?.orderOut(nil)

        let label = NSTextField(wrappingLabelWithString: "Dial8 couldn't transcribe: \(message)")
        label.textColor = .white
        label.font = .systemFont(ofSize: 13, weight: .medium)
        label.preferredMaxLayoutWidth = 420
        let size = label.fittingSize
        let frame = NSRect(x: 0, y: 0, width: size.width + 32, height: size.height + 24)

        let panel = NSPanel(contentRect: frame, styleMask: [.borderless, .nonactivatingPanel],
                            backing: .buffered, defer: false)
        panel.level = .statusBar
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        panel.ignoresMouseEvents = true

        let background = NSView(frame: frame)
        background.wantsLayer = true
        background.layer?.backgroundColor = NSColor.systemRed.withAlphaComponent(0.92).cgColor
        background.layer?.cornerRadius = 10
        label.frame = NSRect(x: 16, y: 12, width: size.width, height: size.height)
        background.addSubview(label)
        panel.contentView = background

        if let screen = NSScreen.main?.visibleFrame {
            panel.setFrameOrigin(NSPoint(x: screen.midX - frame.width / 2, y: screen.maxY - frame.height - 12))
        }
        panel.orderFrontRegardless()
        self.panel = panel

        let work = DispatchWorkItem { panel.orderOut(nil) }
        dismissWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + 8, execute: work)
    }
}
