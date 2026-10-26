<!--stratified-action
{
  "created": 1793047502,
  "edges": [
    {
      "dst": "text-insertion",
      "reason": "reciprocal of text-insertion accomplished-by impl-dial8-macos-services-textprocessingservice-textprocessingser",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Services/TextProcessingService/TextProcessingServiceRequierments.md",
  "is_bead": true,
  "name": "impl-dial8-macos-services-textprocessingservice-textprocessingser",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:5904",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0076",
  "version": 1
}
-->

A requirements document, with no implementation beside it: it specifies a `TextProcessingService` that would rewrite selected text into concise / professional / friendly tones through the local LLM utility mode, plus a `TextRewritingModel`, a `SelectedTextRewriteView` with tone tabs, and the integration into [[impl-dial8-macos-controllers-selectedtextoverlaycontroller-swift]] replacing its current content view. It names the exact prompts, the JSON contract (`tone`, `rewritten_text`) and the UX rules (greyed tabs while processing, no spinners) that a future implementation must honour. At HEAD the directory holds no Swift file, so the overlay still renders [[impl-dial8-macos-views-selectedtextview-swift]] and nothing in the app calls a text-rewriting service; the note is a design intent, not a live flow.
