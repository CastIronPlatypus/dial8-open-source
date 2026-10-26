<!--stratified-action
{
  "created": 1793047501,
  "edges": [
    {
      "dst": "text-insertion",
      "reason": "reciprocal of text-insertion accomplished-by impl-dial8-macos-services-textinteractionservice-textselectionser",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TextInteractionService/TextSelectionService.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-textinteractionservice-textselectionser",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:22314",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0073",
  "version": 1
}
-->

Reads whatever the user currently has selected in the frontmost app, which is what the selected-text overlay previews. `getSelectedText` resolves the focused app's bundle id and name, then picks a strategy: code editors matching `commonCodeEditorPatterns`/`knownClipboardFallbackApps` (VS Code, Xcode, Cursor, JetBrains, vim…) go straight to the clipboard-copy trick, while everything else tries the Accessibility path first and falls back to clipboard on AX errors such as `.cannotComplete` or `.apiDisabled`. Apps that returned those errors are remembered in `accessibilityRestrictedApps` so later reads skip the slow attempt, and `checkAccessibilityPermission` runs at init to record trust. The overlay that consumes it lives in [[impl-dial8-macos-controllers-selectedtextoverlaycontroller-swift|flow]] and [[impl-dial8-macos-views-selectedtextview-swift|flow]], and the same trust check is surfaced by [[impl-dial8-macos-services-permissionmanager-swift|flow]].
