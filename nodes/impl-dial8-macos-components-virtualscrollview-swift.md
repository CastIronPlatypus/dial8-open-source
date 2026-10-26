<!--stratified-action
{
  "created": 1793047491,
  "edges": [
    {
      "dst": "hud-feedback",
      "reason": "reciprocal of hud-feedback accomplished-by impl-dial8-macos-components-virtualscrollview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Components/VirtualScrollView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-components-virtualscrollview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:7812",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0030",
  "version": 1
}
-->

Two generic virtualised list containers. `VirtualScrollView` assumes a fixed `itemHeight`: it tracks the scroll offset through a `ScrollOffsetPreferenceKey` fed by a background `GeometryReader`, computes a visible range padded by a five-item buffer on each side, renders only that slice of items, and pads above and below with spacers so the scrollbar still reflects the full list. `DynamicVirtualScrollView` drops the fixed height: it measures each rendered row with its own `GeometryReader`, caches heights by item id, substitutes spacers for off-screen rows from that cache (falling back to an estimate), and recomputes visible indices by walking cumulative heights. Both exist to keep long transcription or folder lists cheap; neither is referenced by a view in the current app.
