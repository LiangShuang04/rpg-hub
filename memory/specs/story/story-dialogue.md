# TASK: story-dialogue — data-driven dialogue system + NPCs in the world

## Library decision (manager searched)
Dialogue Manager by nathanhoad (MIT, Godot 4.6+, github.com/nathanhoad/godot_dialogue_manager) was considered and
NOT used: it needs its own .dialogue file format, an editor plugin and an install-script change outside our team's
files, and our content must be JSON we can validate in tests. Build a small JSON runner on Godot built-ins:
CanvasLayer, PanelContainer, RichTextLabel (visible_ratio typewriter via Tween), VBoxContainer of Buttons,
Area3D/distance check, Label3D for the name tag. Reuse the game's look: `UiTheme` (scripts/ui/ui_theme.gd:
UiTheme.box(...), UiTheme.button(parent, text, callable, size)) and `UiRoot.on(canvas_layer)` — read those files
(rg "static func" scripts/ui/ui_theme.gd scripts/ui/ui_root.gd) and call them; do not edit them.

## Files
CREATE (you own these): scripts/story/dialogue.gd, scripts/story/dialogue_ui.gd, scripts/story/story.gd,
scripts/npc/npc.gd, data/dialogue_test.json (a tiny fixture used by tests), tests/test_story_dialogue.gd.
TOUCH (one line only): scripts/world.gd — add `Story.spawn(self, terrain, ruin_rects)` on the line right after
`Spawner.spawn(self, terrain, ruin_rects)`. Nothing else in world.gd.
MUST NOT touch: scripts/backend/*, scripts/ui/*, scripts/interactor.gd, scripts/player*.gd, data/quests.json,
data/lore.json, data/items.json, project.godot, tests/run_tests.gd, other tests. (data/lore.json, data/notes_story.json
and data/dialogue_<npc>.json content come from another agent; code must work if they are missing.)

## Data shape: data/dialogue_<npc_id>.json (one file per NPC; load every res://data/dialogue_*.json except dialogue_test.json in the game)
{
 "npc": "odessa_varn", "name": "Odessa Varn", "title": "Radio-keeper of the Sidings",
 "site": "<landmarks site name>" | null, "offset": [x, z] (metres from the site's first ruin, or from world origin if site null),
 "look": {"tint": [r,g,b], "hat": "none|hood|cap|helmet", "prop": "none|lantern|crossbow|staff|satchel"},
 "start": [ {"if": <cond>, "node": "id"}, ... , {"node": "default_id"} ],   // first matching entry wins
 "nodes": {
   "<id>": {
     "lines": [ {"speaker": "npc"|"player", "text": "..."} ],   // shown one after another (click / E / Space to advance)
     "choices": [ {"text": "...", "if": <cond>, "do": [<effect>...], "next": "<id>" | null} ],  // null/missing next = end
     "do": [<effect>...]   // optional, run when the node is entered
   }
 }
}
<cond> (all keys optional, all must hold): {"quest_active": id, "quest_done": id, "quest_not_started": id,
  "step": [quest_id, step_index], "flag": "talk_x", "not_flag": "talk_x", "has_item": [item_id, count]}
<effect>: {"start_quest": id} | {"flag": "talk_x"} | {"give": [item_id, count]} | {"take": [item_id, count]} |
  {"caps": int} | {"spawn_boss": [enemy_id, site]}
- "flag": add to the story's flag set AND call `Game.state().read_note(flag)` (this advances quest "read" steps
  whose target is the flag). Flags persist: store them in Game.state() read_notes (they are saved already), i.e. a
  flag is set when `flag in Game.state().quests.read_notes`. No separate save file.
- start_quest: `Game.state().quests.start(id)`. quest state: `Game.state().quests.active` (Dictionary id->{step,progress}),
  `.done` (Array). give/take: `Game.inventory().add/remove`. caps: `Game.state().caps += n`.
- spawn_boss: if the enemies team provides `Spawner.spawn_boss(world, id, at)` (check with
  `Spawner.has_method` / `ClassDB`-free: `(Spawner as Script).get_script_method_list()` or a has_method on an
  instance), call it at that site's position; else push_warning and do nothing. Guard everything with null checks:
  Game.state() may be null in tool runs.

## Interfaces
- `class_name Dialogue extends RefCounted`: `static func load_file(path) -> Dictionary` (validated; returns {} and
  push_warning on bad data), `static func validate(d: Dictionary) -> PackedStringArray` (errors: missing nodes,
  next pointing nowhere, unknown cond/effect keys, empty text), `func start(d: Dictionary) -> Dictionary` (returns
  the entered node), `func choices() -> Array` (only those whose `if` holds), `func choose(i: int) -> Dictionary`
  (runs `do`, returns next node or {} when ended), `func check(cond: Dictionary) -> bool`, `signal ended`,
  `signal flag_set(flag: String)`. Pure logic, no UI, unit-testable with a stand-in state.
- `class_name DialogueUI extends CanvasLayer` (layer 7): bottom-centre panel, speaker name, typewriter text
  (~45 chars/s; E/Space/click completes the line, then advances), numbered choice buttons (keys 1-4 work too).
  While open: frees the mouse (Input.MOUSE_MODE_VISIBLE) and sets `player.set_physics_process(false)`-style
  freeze ONLY via `player.set("input_locked", true)` if the property exists, else pauses movement by
  `player.process_mode = PROCESS_MODE_DISABLED`; restore both on close (and recapture the mouse if it was captured).
  `func open(npc: Node, data: Dictionary)`, `func close()`, `signal closed`. Esc closes.
- `class_name Npc extends Node3D`, group "npc": `npc_id`, `display_name`, `data: Dictionary`. Visual: instance
  res://assets/models/scavenger.glb (read-only) with every MeshInstance3D given a material_override tinted by
  look.tint (duplicate the surface material, multiply albedo), plus a simple primitive accessory for look.hat /
  look.prop (CSG or MeshInstance3D primitives), a Label3D name tag above the head (billboard, fades in < 8 m),
  a StaticBody3D capsule collider, idle breathing bob, and turns smoothly to face the player within 4 m.
  Prompt: when the player is within 2.2 m and in front of the camera, show "[E] Talk to <name>" (its own small
  Label on a CanvasLayer, like scripts/interactor.gd does) — but NOT while the player's Interactor has a pickup
  target (`player.get_node_or_null("Interactor").get("target") != null`). On `interact` (Input action exists):
  open the DialogueUI. Use `_unhandled_input` and `get_viewport().set_input_as_handled()` so a pickup is not taken
  at the same time.
- `class_name Story extends Node`: `static func spawn(world: Node3D, terrain: Terrain3D, rects: Array[Rect2]) -> Node`
  — adds a Story node to world; loads every dialogue_*.json (skip dialogue_test.json), places each NPC (site → the
  ruin's global position from world.get_node("Ruins/<RuinNN>") via data/landmarks.json sites, + offset; y from
  `terrain.data.get_height(pos)`; nudge out of any rect in rects), and places story notes from
  data/notes_story.json (if present) as small glowing paper/tablet props in group "story_note" near their site;
  pressing E on one opens a reader (reuse the visuals idea of scripts/ui/note_reader.gd: build your own simple panel
  in scripts/story/dialogue_ui.gd as `func show_note(title, text)`) and calls `Game.state().read_note(id)`.
  Notes already in read_notes show dimmer. Spawn must take < 5 ms.

## Check
1. `godot --headless --path . --import` twice.
2. `--check-only` on every new script and scripts/world.gd: clean (Effekseer disconnect noise is known/harmless).
3. tests/test_story_dialogue.gd (extends SceneTree, run_tests.gd pattern, print "Result: N failure(s)", exit 0/1):
   - Dialogue.validate passes on data/dialogue_test.json and catches 4 broken fixtures built in code
     (bad next, unknown effect, unknown cond key, empty text).
   - start/choices/choose walk: conditions hide choices (quest_active/flag/has_item), effects run
     (flag → read_note called, start_quest called, give adds to inventory) using a stand-in state object swapped in
     the way tests/test_ui.gd `_node()` does it, or the real GameState if present.
   - Loads res://scenes/main.tscn: a Story node exists under the world; with a dialogue_test-like NPC placed (the test
     may call Story's placement function with the fixture), an Npc in group "npc" exists, has a Label3D, and its y is
     within 0.5 m of the terrain height.
   - DialogueUI open → mouse visible, player movement locked; close → restored.
4. ALL other tests still pass: tests/run_tests.gd and every tests/test_*.gd (report counts).
Write REPORT.md (file:function list, test outputs) and say DONE.
