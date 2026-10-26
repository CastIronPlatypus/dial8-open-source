<!--stratified-action
{
  "created": 1793047500,
  "edges": [
    {
      "dst": "text-insertion",
      "reason": "reciprocal of text-insertion accomplished-by impl-dial8-macos-services-textinteractionservice-accessibilitytex",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TextInteractionService/AccessibilityTextInsertion.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-services-textinteractionservice-accessibilitytex",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:72464",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0067",
  "version": 1
}
-->

The Accessibility-API text writing layer, and currently a deliberately degraded one. `insertText` formats the string with `formatTextWithCapitalization` (capitalising the first character of a new session and updating the finalized-text callback) and then immediately delegates to [[impl-dial8-macos-services-textinteractionservice-clipboardtextins|flow]], because text-field identification was judged unreliable; the substantial AX machinery below it — system-wide focused-app lookup, `findFirstTextFieldInElement`, `findWebTextInput`, `insertTextUsingValueAttribute`, restricted-read-access writes for apps that block AX, and Cursor/Mail special cases — is retained but commented out. `checkAccessibilityPermissions` gates the debug helpers and opens System Settings when trust is missing, which is the same signal [[impl-dial8-macos-services-permissionmanager-swift|flow]] surfaces in onboarding. Treat any prose elsewhere claiming true AX insertion as aspirational: the live path pastes.
