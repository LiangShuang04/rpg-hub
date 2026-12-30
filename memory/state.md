# Project state (handover from the Claude lead, 2026-12-31)

Game: 3D third-person post-apocalyptic action RPG ("The Rust Flats": a ruined rail depot; raiders on the old track, ghouls who were depot workers). Godot 4.8 + GDScript + Jolt, Terrain3D, Effekseer. Repo: ~/dev/rpg (rules in its CLAUDE.md). Models made with Sculta.

## Branches
- `main` f59861a: realism + sculpted scavenger. **Nothing newer is on main yet.**
- `optimise` 0ac4d16: rendering optimisation (5.6 ms/frame vs 11.5, 178 fps). Not merged.
- `inventory` 134c62e (main checkout ~/dev/rpg is on it): inventory, pickups, 83 items, readable notes, landmarks, balance. Contains `optimise`. Not merged.
- `integrate` 746fb3d (.worktrees/integrate): inventory + character + enemies + UI + audio + backend, with the cross-team fixes. **The current best build.** 272 tests pass; 1 known failure (enemy physics cost 3.8 ms, Astra #2 is on it). Windowed: runs at ~5.5 ms/frame; HUD, compass, banners, enemies, barks, running all work.
- Team branches (character, enemies, ui, audio, backend, map, weapons) were all fast-forwarded to `integrate` 746fb3d and each team works on top of it in its own worktree.
- **The user must see the result before anything merges to `main`.** Plan: once round 3 lands and passes, the integrator re-integrates on `integrate`, shows the user, and on the user's yes merges `integrate` into `main`.

## What the user saw and asked for (latest)
- "The character can't run": running was not merged yet in what they played. It is in `integrate` now: hold a direction 0.6 s → run 8 m/s, Shift = walk. The integrator's side-view check: the lean and flight phase exist, but both legs kick back together, the arms hang and the cadence is too slow. Astra #1 is fixing it.
- Minimap that expands to a larger map: the map team (new) + backend (fog grid, markers) + audio (map sounds).
- Items were almost invisible until close: the UI team (rarity glints, scan).
- Couldn't see enemies or combat: they exist in `integrate` (28 enemies, 8 types, elites, light/heavy attacks on LMB/F, dodge C/Left Alt). Enemies looked like untextured mannequins: Astra #2 is making them AAA.
- Weapons: Astra #3 (models, in-hand, trails, VFX, upgrades).
- "Make this AAA grade; offload as much as possible to SoCLaaS/deepseek."

## Content made by SoCLaaS (all validated; in the worktrees that use them)
items (83, incl. 15 notes), landmarks (20 ruins, 6 sites), enemies (8), barks + per-enemy barks, elites (10), enemy names (75), sounds (48), ui text, quests (14), recipes (25), movesets (16), weapon upgrades (12), map markers. Weapon designs: integrator reports 14 of 15 validated and delivered to Astra #3; salvaged_spear was rejected because its parts were too short, and Astra #3 will model it separately. Integrator and SoCLaaS are idle, awaiting orders.

## Open problems
- Enemy physics 3.8 ms (budget 1.5) for 28 enemies.
- Camera can sit inside enemies (Astra #1, round 3).
- Hint line overflows at 1280×720; barks overlap it (UI, round 3).
- The audio team's loop sounds (campfire, burning, hum, radio) have start_loop() but nothing places them yet.

## Key files
- Team contract (interfaces between teams): memory/contract.md. Earlier briefs: memory/briefs/.

