# Task: label declutter on the full paper map (map team)

## Context
scripts/map/world_map.gd draws the full map. Its inner class WorldMapInk._draw() draws, in order: region names
(big spaced capitals), ruin rects (+ ruin names at zoom >= 2.6), scribbled notes, site glyphs + names, live
markers, quest/death/waypoint labels (_labelled), the player, a compass rose and a scale bar.
Problem seen in screenshots: at zoom 1-1.6 labels overlap each other (e.g. the region name "DEAD SIGNAL MESA" runs
through the site label "East Freight Platform"; a note runs under loot glyphs; "Depot Ticket Yard" sits on
the "Turntable Stub" ruin name). Production maps hide or shift lower-priority labels instead.
Library: none (no addon does this); use Rect2.intersects and Font.get_string_size.

## Files
- TOUCH ONLY scripts/map/world_map.gd. Must NOT touch any other file.

## What to build
- Label priority, highest first: quest/waypoint/death labels > site names > region names > notes > ruin names.
- Before drawing labels each redraw, place them greedily in that order: compute each label's screen Rect2
  (Font.get_string_size at the size used), and if it intersects an already placed label rect (grown by 3 px),
  try up to 3 alternative offsets (above / below / right of its anchor); if all collide, skip that label for this
  frame (region names may instead drop alpha to 0.12). Glyphs stay drawn; only TEXT is decluttered.
- Cache the placement: recompute only when zoom, center, sheet size or the data's marker list changes
  (MapData emits `markers_changed` and `revealed`), not every frame. Reuse arrays (clear(), not new) so a
  redraw does not allocate new Arrays.
- Keep every existing behaviour and public function (open, close, toggle, set_zoom, pan, world_to_sheet,
  sheet_to_world, base_ppm, ppm, is_open, zoom, center, sheet, ink, data) unchanged.

## Interfaces
- Add `func placed_label_rects() -> Array[Rect2]` on WorldMap returning the rects drawn last time (for tests).

## Check (run before writing REPORT.md)
- godot --headless --path . --import twice; --check-only on scripts/map/world_map.gd: no SCRIPT ERROR.
- godot --headless --path . --script res://tests/test_map.gd -> 0 failures (41 PASS), exit 0.
- every tests/*.gd exits 0.
- In REPORT.md give the number of labels placed / skipped at zoom 1.0 and 3.0 with the map centred on (0,0),
  measured with a small temporary script (delete it after), and confirm that no two rects in
  placed_label_rects() intersect.
