# Worker roster (cmux workspace "Browser RPG CLAUDE.md setup")

The hub itself: **surface:1000020014** (Codex, ~/dev/rpg-hub), the pane the user types to.

| Surface | Worker | Engine | Owns | Worktree / branch | Status at handover (2026-12-31) |
|---|---|---|---|---|---|
| surface:1000020000 | **Integrator** (the former lead) | Claude | Merges, diff reviews, windowed game checks and screenshots, cross-team fixes, **all SoCLaaS jobs** (runs them, validates the output, delivers it) | ~/dev/rpg and .worktrees/integrate | Idle, waiting for orders |
| surface:1000020007 | **SoCLaaS pane** | plain zsh | Where SoCLaaS (opencode) jobs run visibly; the integrator drives it | ~/dev/rpg | Idle |
| surface:1000020006 | Astra #1, character & movement | Codex | scripts/player.gd, scripts/character/*, scavenger model, scripts/third_person_camera.gd | .worktrees/character | Round 3: running gait (legs alternate, arm pump, stride cadence), camera never clips enemies, get_hand(side), set_off_hand_target. Finish, then retire |
| surface:1000020008 | Astra #2, enemies & combat | Codex | scripts/enemies/*, scripts/combat/*, enemy models, data/enemies.json | .worktrees/enemies | Round 3: physics cost 3.8 → ≤1.5 ms for 28 enemies, AAA enemy looks, PlayerCombat.hit_landed signal. Finish, then retire |
| surface:1000020013 | Astra #3, weapons | Codex | assets/models/weapon_*, scripts/weapons/*, weapon branch of pickup.gd | .worktrees/weapons | Round 1: received 14 validated designs; models salvaged_spear separately. 15 weapon models, in hand, trails, hit VFX, upgrades visible. Finish, then retire |
| surface:1000020009 | UI team | Claude | scripts/ui/*, inventory_ui.gd, interactor.gd, pickup visuals | .worktrees/ui | Round 3: loot visible from a distance (rarity glints, scan), controls card instead of the overflowing hint line, barks above enemies |
| surface:1000020010 | Audio team | Claude | scripts/audio/*, ambience.gd, data/sounds.json, bus layout | .worktrees/audio | Round 3: map and weapon-archetype sounds, footsteps from foot contacts, run breathing |
| surface:1000020011 | Backend team | Claude | scripts/backend/* (GameState, survival, quests, crafting, validator), loot.gd uids | .worktrees/backend | Round 3: explored fog grid + map_markers(), weapon upgrades + weapon_stats(), validator for the new data |
| surface:1000020012 | Map team | Claude | Minimap (expands to a full map with M), fog, legend, markers | .worktrees/map | Round 1 just started |

Engines: **Claude** = plenty of tokens: give it the coding. **SoCLaaS** (opencode models, text only) = content and drafts, as much as possible. **Codex** = scarce: no new coding tasks.
