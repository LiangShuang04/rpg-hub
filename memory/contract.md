# Team contract — Browser RPG (Godot 4.8, GDScript, Jolt)

Lead: Claude (main session). It merges everything; nothing merges until it has read the full diff and run the game.
Each team works ONLY in its own git worktree and branch (paths below), never in /Users/liang/dev/rpg itself or another team's worktree. Do not commit, merge, push, stash or reset; leave your changes uncommitted for review. Read CLAUDE.md in your worktree first: its checks and rules apply (opencode/deepseek rules, Sculta rules, the check list).

| Team | Who | Worktree (branch) |
|---|---|---|
| Character & movement | Astra (Codex) #1 | .worktrees/character (character) |
| Enemies & combat | Astra (Codex) #2 | .worktrees/enemies (enemies) |
| Game UI | Claude | .worktrees/ui (ui) |
| Audio | Claude | .worktrees/audio (audio) |
| Backend | Claude | .worktrees/backend (backend) |

All of them are under /Users/liang/dev/rpg/.worktrees/. Every team except character starts from branch `inventory` @ 78506a4. Character merges in later.

## Use deepseek for content (Claude teams)
Offload easy content to deepseek through opencode, as CLAUDE.md says: `opencode run --dir ~/dev/rpg --model soclaas/deepseek-v4.1-flash "<task + exact JSON schema + names already used>" < /dev/null`. It is text only. Extract the JSON, validate it (schema, ranges, duplicates) with a script, and only then save it. Never `--auto`. Content means names, descriptions, text lines, data tables, sound recipes, tuning tables. The lead already has deepseek writing: data/enemies.json, data/barks.json, data/sounds.json, data/ui_text.json (they will appear in your worktree when validated; until then code against the schemas below).

## What exists (branch inventory)
- Autoloads, always reached through `Game` (scripts/game.gd), never by bare name (bare names fail `--check-only`):
  - `Game.items()`: ItemDB with `get_item(id) -> Dictionary` (id, name, category weapon|armor|tool|consumable|material|junk, rarity, value, weight, stack, description, stats {damage, attackSpeed, armor, heal, radiation, water, food}, look {shape, size[3], color, metal, rough}, spawn {where, count}) and `all_items()`.
  - `Game.inventory()`: `slots`, `add(id, n) -> int`, `remove(id, n) -> int`, `take_slot(i, n)`, `use(i)`, `room_for`, `weight()`, `MAX_WEIGHT` 30, `equip(i) -> bool`, `unequip(kind)`, `equipped {weapon, armor}`, `equipped_item(kind) -> Dictionary`. Signals `changed`, `used(item)`, `equipped_changed`.
  - `Game.vitals()`: `health water food radiation` (0-100), `damage(amount, from := Vector3.INF) -> float` (armor soaks 2 % per point, up to 60 %), `apply(item)`, `dead`, `reset()`. Signals `changed`, `hurt(amount, from)`, `died`.
  - `Game.sfx(event: String, at := Vector3.INF)`: plays a sound event if the audio autoload `Sfx` exists, otherwise does nothing. Call it freely.
  - `Game.state() -> Node`: the backend's `GameState` autoload, or null.
- Scene: main.tscn → World (scripts/world.gd) builds Terrain3D (±64 m, walls at ±60.5), ruins `Ruin%02d` (StaticBody3D + BoxShape3D, Dressing.dress_ruin), props, loot (`Loot.spawn`, group "pickup", `Pickup.create(id, n)`), `Interactor` under the player (prompt, `show_toast(text)`, `take`, `drop`, signal `picked(id, n)`), `InventoryUI` (CanvasLayer 6, Tab / I). Player: `Player` (CharacterBody3D, scripts/player.gd), `Player/CameraRig` (`get_yaw()`, yaw, pitch; LMB click captures the mouse, Esc releases it).
- Input actions: move_forward/back/left/right (WASD + arrows), interact E, inventory Tab / I, attack LMB / F. From the character branch: sprint Shift, jump Space, ragdoll R, dodge (see below).
- Player API (character branch): `state` ("idle","walk","run","jump","fall","land","climb","ragdoll","dodge","attack"), `reach_for(point, duration)`, `signal reached`, `set_ragdoll(on)`, `apply_hit(impulse: Vector3)`. Being added now: `play_attack(kind: String) -> float` (kind "light"/"heavy", returns seconds until the blow lands), `signal attack_landed(kind)`, `dodge(direction: Vector3)`, `var invulnerable: bool` (true during the dodge's i-frames), `hit_react(from: Vector3, strength: float)`. Call these with `has_method`/`get` guards, because the character branch merges later.
- Ruin rects: world.gd passes `ruin_rects: Array[Rect2]` (x, z footprints) to the dressing, loot and (new) spawner calls.
- Tests: tests/run_tests.gd (the lead owns it). Each team adds its OWN test file `tests/test_<team>.gd`: extends SceneTree, same pattern as run_tests.gd (load main.tscn, `check()`, print `Result: N failure(s)`, `quit(0 if no failures else 1)`). The lead wires them in at merge.
- Shared files you may need to touch, ONE small hook each, nothing else: scripts/world.gd (add your system after `Loot.spawn(...)`), project.godot (only your own autoload or input lines). Keep those edits to the lines needed.

## Interfaces each team provides
### Enemies & combat (Astra #2)
- Files: scripts/enemies/*, scripts/combat/*, assets/models/enemy_*.sculta + .glb, data/enemies.json (provided), tests/test_enemies.gd, one hook line in world.gd, input/autoload lines in project.godot.
- Enemy root node: group "enemy", `enemy_id: String`, `spawn_uid: String` (stable across runs, e.g. "raider#3"), `health`, `max_health`, `faction`, `take_hit(damage: float, from: Vector3, impulse := Vector3.ZERO) -> void`. Signals `damaged(enemy, amount)`, `died(enemy)`, `barked(enemy, text: String)` (lines from data/barks.json), `state_changed(enemy, state)`.
- `class_name Spawner`, `static func spawn(world: Node3D, terrain: Terrain3D, rects: Array[Rect2]) -> Node3D` (seeded; skips spawn_uids listed in `Game.state().killed` if the backend exists).
- Player combat: node `PlayerCombat` under the player. Uses `Game.inventory().equipped_item("weapon")` (damage, attackSpeed; bare fists = damage 5, speed 1.0). attack = light, holding attack 0.4 s = heavy (×1.8 damage, slower). Enemies hurt the player with `Game.vitals().damage(dmg, position)` plus `player.apply_hit(impulse)`, and skip it when `player.get("invulnerable")` is true. Every attack has a visible windup (the telegraph) before the hit lands.
- Combat intensity for the music: `signal combat_intensity(value: float)` on PlayerCombat, 0 = calm, 1 = fighting several.
- Sound events (call `Game.sfx`): swing_light, swing_heavy, hit_flesh, hit_metal, hit_block, enemy_alert, enemy_attack, enemy_hurt, enemy_death, beast_growl, construct_whir.
### Game UI (Claude)
- Files: scripts/ui/*, scripts/inventory_ui.gd, scripts/interactor.gd (visuals and prompts), data/ui_text.json (provided), tests/test_ui.gd, one hook line in world.gd.
- HUD: vitals bars, equipped weapon/armor, damage vignette on `Game.vitals().hurt`, enemy health bars and bark text over nodes in group "enemy" (duck-typed: health, max_health, signal barked, if present), compass strip, crosshair while the mouse is captured, toasts. Pack screen: Equip/Unequip, equipped markers, tooltips, sorting. Death screen on `died` (message from ui_text.json; Respawn calls `Game.state().respawn()` if present, else `Game.vitals().reset()` and reloads the scene). Pause menu (Esc when the mouse is already free, or P) with resume, settings (volume per bus, mouse sensitivity, FOV) through `Game.state().settings` if present, and quit. Loading overlay with tips while the world builds. One shared Theme for all of it.
- Sound events: ui_open, ui_close, ui_click, ui_error, pickup, drop, equip, use_item.
### Audio (Claude)
- Files: scripts/audio/*, scripts/ambience.gd, data/sounds.json (provided), default_bus_layout.tres, tests/test_audio.gd, autoload line `Sfx` in project.godot.
- `Sfx` autoload: `play(event: String, at := Vector3.INF) -> void` (a voice pool, ≤ 24 voices, 3D when `at` is finite), `set_intensity(v: float)` for the music, `has_event(name) -> bool`. Every event synthesised from data/sounds.json recipes, cached to user:// as with Ambience.cached. Buses Master, SFX, Ambience, Music, UI. A procedural ambient score that rises with combat intensity (it finds `PlayerCombat` and its signal by duck typing). Ambience.steps (5 footstep variants) stays as an API; the character branch uses it.
- Event list: step_sand, step_concrete, step_metal, jump, land_soft, land_hard, pickup, drop, equip, ui_open, ui_close, ui_click, ui_error, use_item, swing_light, swing_heavy, hit_flesh, hit_metal, hit_block, player_hurt, player_death, enemy_alert, enemy_attack, enemy_hurt, enemy_death, beast_growl, construct_whir, gust. It hooks player_hurt/player_death/use_item/equip itself from the Vitals/Inventory signals.
### Backend (Claude)
- Files: scripts/backend/*, scripts/loot.gd (stable loot uids), tests/test_backend.gd, tools/validate_data.gd, autoload line `GameState`, input lines quicksave F5 / quickload F9.
- `GameState` autoload: `save_game(slot := "auto") -> bool`, `load_game(slot := "auto") -> bool`, `has_save(slot)`, `respawn()`, `killed: Array[String]` (enemy spawn_uids, filled from enemies' `died` by duck typing), `taken: Array[String]` (loot uids), `settings: Dictionary` (master/sfx/music/ambience/ui volume 0-1, mouse_sensitivity, fov, persisted to user://settings.cfg), `signal settings_changed`, `signal saved(slot)`, `signal loaded(slot)`. It saves pack, equipment, vitals, player position and yaw, loot taken and enemies killed. Autosave every 90 s and on quit. Survival loop: water and food drain slowly (full to empty in ~25 min), empty water or food hurts, radiation above 60 hurts; tunables in data/survival.json (deepseek may fill it). Validation tool for every data/*.json (schemas above plus enemies, barks, sounds, ui_text), run from tests/test_backend.gd.

## Check for every team
1. `godot --headless --path . --import` twice. 2. `--check-only` on every new or changed script (clean). 3. `tests/run_tests.gd` still passes, and your tests/test_<team>.gd passes, exit 0. 4. Windowed: `godot --path . --script res://tools/shots.gd -- <scratch dir> <team>`, plus your own captures; look at them. If a windowed run fails, report the exact error. 5. Performance: `godot --path . --script res://tools/perf.gd -- <team>` must stay within +1.5 ms of the baseline (about 5.6 ms at the start view).
Finish with a report: what you built (file:function), test output, perf numbers, screenshots, and what is not done.

## Round 2 (after integration)
All teams are now on the integrated build: branch `integrate` @ 746fb3d (character + audio + backend + UI + enemies merged, 272 tests passing). Your branch has been fast-forwarded to it; keep working in your own worktree. Run ALL the test files (tests/run_tests.gd and every tests/test_*.gd), not only yours: the real systems now exist, so stand-ins must not mask them (if your test needs a stand-in for an autoload, swap the real one out the way tests/test_ui.gd `_node()` does).
Two new teams:
| Map & minimap | Claude | .worktrees/map (map) |
| Weapons | Astra (Codex) #3 | .worktrees/weapons (weapons) |
Shared hooks are still one line each in world.gd. New interfaces:
- Map (map team) reads `Game.state().explored` (backend: a PackedByteArray 64×64 fog grid over the ±64 m map, 1 = seen) and `Game.state().map_markers() -> Array[Dictionary]` ({type, position: Vector3, label, id}); it duck-types both and falls back to its own scan of the world when they are missing.
- Weapons (weapons team): `class_name WeaponVisuals`, `static func attach(player: Node3D) -> Node`, a child under the player that listens to `Game.inventory().equipped_changed` and puts the weapon model in the right hand (`player.get_hand("right")` / "left", which the character team adds), swing trails while `player.state == "attack"`, and hit sparks/blood on PlayerCombat's `hit_landed(target, point, kind)` signal (enemies team adds it). Upgrades: `Game.state().upgrade_weapon(item_index, upgrade_id) -> bool` (backend), shown on the model.
