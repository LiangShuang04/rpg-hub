# Task: tests for the map reading the BACKEND fog grid and markers (map team)

## Context
The map (scripts/map/*.gd) is built and its own tests (tests/test_map.gd, 41 checks) pass. It duck-types two
backend features the backend team is adding: `Game.state().explored` (PackedByteArray, 64*64 cells over the
±64 m map, row-major `cells[y*64 + x]`, x = (world_x+64)/2, y = (world_z+64)/2, 1 = seen) and
`Game.state().map_markers() -> Array[Dictionary]` ({type: String (a key of data/map_markers.json marker_types),
position: Vector3, label: String, id: String}). Nothing tests those paths yet. Read scripts/map/map_data.gd
(fog(), backend_fog(), reveal_around(), refresh(), grave(), _active_quests()) to see what they do.
Library: none needed; this is a plain SceneTree test like tests/test_ui.gd.

## Files
- CREATE tests/test_map_backend.gd (only this file).
- Must NOT touch anything else (no scripts/, data/, project.godot, other tests).

## Interfaces
- Same pattern as tests/test_ui.gd: `extends SceneTree`, `check(cond, what)` printing `PASS <what>` / `FAIL <what>`,
  `Result: N failure(s)`, `quit(0 if failures == 0 else 1)`, a 60 s timeout.
- Swap the real GameState for a stand-in exactly like tests/test_ui.gd `_node()` does (remove the real autoload
  node named "GameState", add a script node with the same name) BEFORE instantiating scenes/main.tscn. The stand-in:
  `var explored := PackedByteArray()` (resized to 4096, all 0, in _init), `var markers: Array = []`,
  `func map_markers() -> Array: return markers`. Nothing else (so the map takes the backend paths only for these).
- Reach the map nodes as main.get_node("MapData") (MapData), "Minimap" (Minimap), "WorldMap" (WorldMap).

## Checks the test must make (each one check() line)
1. MapData.backend_fog() is true and data.fog() has size 4096.
2. After a few frames, the stand-in's `explored` has 1s around the start (cell of world (0,0) is 1): the map writes
   reveals INTO the backend array.
3. Teleport the player to (-40, y, -40), wait 0.6 s: the stand-in explored cell for (-40,-40) is 1 and
   data.explored_count() equals stand-in explored.count(1).
4. Setting a cell in the stand-in directly (e.g. world (50, 50) cell to 1) makes data.is_explored(Vector3(50,0,50)) true.
5. Add a marker {type:"workbench", position: Vector3(10,0,-10), label:"Bench", id:"wb1"} to stand-in markers,
   call data.refresh(): data.dynamic contains a Mark with type "workbench" and pos Vector2(10,-10).
6. A marker with an unknown type ("banana") is ignored (not in data.dynamic).
7. A {type:"death", position: Vector3(-5,0,5)} marker makes data.grave() == Vector2(-5,5).
8. Opening the full map (full.open()), waiting 3 frames and closing it raises no error and leaves get_tree().paused false.
9. All the other test files still pass.

## Check (run before writing REPORT.md)
- godot --headless --path . --import (twice)
- godot --headless --path . --check-only --script res://tests/test_map_backend.gd  (no SCRIPT ERROR)
- godot --headless --path . --script res://tests/test_map_backend.gd  -> all PASS, exit 0
- godot --headless --path . --script res://tests/test_map.gd and tests/run_tests.gd still exit 0
If a check fails because of a bug in scripts/map/*, do NOT edit those files: describe the bug (file:line, failing
output) in REPORT.md.
