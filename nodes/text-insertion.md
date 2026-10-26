<!--stratified-action
{
  "created": 1793048007,
  "edges": [
    {
      "dst": "impl-dial8-macos-services-textinteractionservice-accessibilitytex",
      "reason": "recovered by ingest: AccessibilityTextInsertion.swift is one of the files that implements text-insertion",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-textinteractionservice-textinsertionser",
      "reason": "recovered by ingest: TextInsertionService.swift is one of the files that implements text-insertion",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-textinteractionservice-textselectionser",
      "reason": "recovered by ingest: TextSelectionService.swift is one of the files that implements text-insertion",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-textinteractionservice-repetitionhandle",
      "reason": "recovered by ingest: RepetitionHandler.swift is one of the files that implements text-insertion",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-textprocessingservice-textprocessingser",
      "reason": "recovered by ingest: TextProcessingServiceRequierments.md is one of the files that implements text-insertion",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-textinteractionservice-directtextinsert",
      "reason": "recovered by ingest: DirectTextInsertion.swift is one of the files that implements text-insertion",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-textinteractionservice-textformatter-sw",
      "reason": "recovered by ingest: TextFormatter.swift is one of the files that implements text-insertion",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-utils-transcriptionutils-swift",
      "reason": "recovered by ingest: TranscriptionUtils.swift is one of the files that implements text-insertion",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-textinteractionservice-clipboardtextins",
      "reason": "recovered by ingest: ClipboardTextInsertion.swift is one of the files that implements text-insertion",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-textinteractionservice-transcriptionres",
      "reason": "recovered by ingest: TranscriptionResultHandler.swift is one of the files that implements text-insertion",
      "type": "accomplished-by"
    },
    {
      "dst": "impl-dial8-macos-services-textinteractionservice-transcriptioncle",
      "reason": "recovered by ingest: TranscriptionCleaner.swift is one of the files that implements text-insertion",
      "type": "accomplished-by"
    },
    {
      "dst": "text-delivery",
      "reason": "reciprocal of text-delivery accomplished-by text-insertion",
      "type": "serves"
    }
  ],
  "is_bead": false,
  "name": "text-insertion",
  "no_requirement": "recovered by ingest; requirements are linked later",
  "node_type": "impl",
  "status": "drafting",
  "stratum": "components",
  "uid": "n0122",
  "version": 1
}
-->

What turns text into keystrokes in other apps: formatting, punctuation, repetition repair, text replacements, and the insertion strategies (direct field writes, clipboard paste, simulated typing) plus the backlog of a requirements-only text rewriter and the legacy backend JSON parser.


What answers that responsibility is the component set below: [[impl-dial8-macos-services-textinteractionservice-accessibilitytex]], [[impl-dial8-macos-services-textinteractionservice-clipboardtextins]], [[impl-dial8-macos-services-textinteractionservice-directtextinsert]], [[impl-dial8-macos-services-textinteractionservice-repetitionhandle]], [[impl-dial8-macos-services-textinteractionservice-textformatter-sw]], [[impl-dial8-macos-services-textinteractionservice-textinsertionser]], [[impl-dial8-macos-services-textinteractionservice-textselectionser]], [[impl-dial8-macos-services-textinteractionservice-transcriptioncle]], [[impl-dial8-macos-services-textinteractionservice-transcriptionres]], [[impl-dial8-macos-services-textprocessingservice-textprocessingser]] and [[impl-dial8-macos-services-utils-transcriptionutils-swift]] — each carries one part of it, and none of them exists for its own sake.
