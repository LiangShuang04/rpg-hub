# TASK: story-lore — canonical lore, main quest line, story notes, data test

You write CONTENT (JSON) plus one test script. The manager designed the premise below; you expand it into
finished, polished prose and data. Tone: post-apocalyptic + hard-ish SCI-FI, dry and human, a little dark humour.
ORIGINALITY (hard rule): nothing from existing games/films/books. Forbidden words/ideas: Vault, Pre-War, caps as
money, radroach, ghoul (use "the scorched"/"Penitents" in NEW text; the existing enemy id cinder_ghoul stays),
Brotherhood, Enclave, Stalker/Zone, Metro, Reaper, Mad Max, Immortan, Sith/Jedi, Halo/Forerunner, Covenant, Spartan,
Horizon/Gaia, Borderlands/Vault Hunter, Wasteland "Rangers", NCR, Legion, Super Mutant.
Originality checked by manager: web search for "orbital sunshade mirror swarm burned cities" (closest: the generic
"sun gun" trope, a single weapon satellite in When Dawn Burned / Die Another Day). Ours differs: a COOLING array that
was never a weapon, failed by desync, still in the sky, and whose steering mind still sends freight orders.

## Premise (canon — expand, do not change the facts)
- The world overheated. People built the **Shadeline**: forty thousand orbital mirror-kites ("foils") that shaded
  the planet. At night it is a faint silver ribbon across the sky.
- Freight trains of the **Kestrel Rail Authority** carried new foils to the **Kestrel Lift**, a magnetic launch track
  (mass driver) out on the dry lake north of the depot. The Rust Flats were its freight yards: **Kestrel Depot**,
  the switchyard, signal tower, loading docks. The nearby town was **Marrow Crossing** (pop. 412).
- The foils were steered by **SEXTANT**, a distributed navigation mind. 71 years ago a solar storm desynced it; to
  avoid collisions every foil fell back to a default angle, which focused reflected sunlight into a ring on the
  ground for eleven hours: the **White Noon** (folk name: "the Flash"). Cities in the ring burned; electronics fused.
- Fallen foils littered the land. To clean them up the Authority released **Rustbloom**, an engineered microbe that
  eats refined metal; it never stopped. That is why everything is rust-red and why the flats are called the Rust Flats.
- Today SEXTANT is half-awake. It talks over the old depot radio as "DISPATCH", issuing polite, out-of-date freight
  orders (the existing "radio" quests come from it). Its yard automata (Scrap Sentinels, Rail Scarecrows) still obey.
- Money: **tallies** (stamped brass freight tokens). Old world = "Before-Noon".
- The player: a **foil-picker**, a scavenger who salvages fallen mirror foil. Never named, never gendered ("you").

## Factions (expand each: name, short_name, description 2-3 sentences, belief, look, attitude_to_player, enemies[] ids)
- **The Sidings** — survivors living in parked freight cars at the depot; pragmatic, trade in tallies. (no enemy ids)
- **The Wireline Toll** — raiders who string wire across the rails and charge passage. enemies: dust_reaver, scrap_slinger.
- **The Noonward Penitents** — the scorched: survivors burned by the White Noon who believe it was a verdict and walk
  into noon light to "finish burning". enemies: cinder_ghoul, bloated_penitent.
- **The Yard Hands** — SEXTANT's depot automata, still loading freight that will never ship. enemies: scrap_sentinel, rail_scarecrow, yardmaster.
- **Bloom-beasts** — animals plated by Rustbloom. enemies: rust_hound, sump_crawler.

## NPCs (4; in lore.json "characters"; dialogue comes in a later task)
- odessa_varn — Odessa Varn, the Sidings' radio-keeper, elderly, sardonic; main quest giver.
- tollkeeper_brann — Brann Okafor, boss of the Wireline Toll, a businessman with a crossbow.
- sister_calla — Sister Calla, a Penitent who has started to doubt.
- jory_switch — Jory, a teenage rail-runner and trader who sells rumours; side quests.

## Main quest line (6 quests, giver "npc", in order; each unlocks the next; 30-45 min total)
Use ONLY these step types and targets (they exist in the game):
- kill: enemy ids above (yardmaster = the boss, count 1)
- collect: item ids that exist in data/items.json and spawn (check: `rg '"id"' data/items.json`; e.g. copper_wire_spool, duct_tape_roll, box_of_screws, twisted_scrap_metal, rubber_tire_strip)
- visit: a landmarks site name EXACTLY: "Depot Ticket Yard", "Passenger Platform", "Dispatch Quarter",
  "Freight Switchyard", "East Freight Platform", "Northern Loading Docks"
- read: a story note id from data/notes_story.json (you create these) or a dialogue flag "talk_<npc>_<topic>"
  (the dialogue task will set these flags). Every read/visit step has count 1.
Outline (write titles/summaries/step texts/complete_text yourself, original and vivid):
1. q_main_dead_air — talk_odessa_dead_air; visit Dispatch Quarter; read note_dispatch_order_0001 (DISPATCH has
   issued its first new order in 71 years: "Prepare Lift for final payload").
2. q_main_signal — collect copper_wire_spool x3; visit East Freight Platform; kill scrap_sentinel x2 (re-light the
   signal tower so the Sidings can hear SEXTANT clearly); read note_signal_tower_log.
3. q_main_toll — talk_brann_toll; kill dust_reaver x4 OR (both are fine, pick one path in data: kill) ; read note_toll_ledger_key
   (the Toll holds the switchyard gate key).
4. q_main_noonward — talk_calla_doubt; visit Passenger Platform; read note_penitent_sermon (the truth: the Flash was a desync,
   not a verdict; SEXTANT wants to launch a "correction foil" to re-sync the Shadeline and dim the noon).
5. q_main_yard_hands — visit Northern Loading Docks; kill rail_scarecrow x2; read note_cradle_manifest (the correction foil
   is in the cradle; the Yardmaster guards it and will not release it without a valid freight order).
6. q_main_last_freight — visit Freight Switchyard; kill yardmaster x1; talk_odessa_last_freight (ending).
Rewards: escalating tallies (field name stays "caps" — it is the game's key) 40..300, and items that exist.

## Side quests (4, giver "npc", one per NPC except Odessa may give 1), 1-3 steps each, same rules.

## Files you create / touch
- CREATE data/lore.json, schema EXACTLY:
  {"title":"The Rust Flats","premise":str(400-1200 chars),"currency":{"name":"tallies","description":str},
   "old_world_term":"Before-Noon",
   "timeline":[{"year":int (negative = years before today; 0 = today),"event":str}]  (8-14 entries, sorted),
   "places":[{"id":snake,"name":str,"site":landmarks site name or null,"description":str}] (>= 10; include every landmarks site, Kestrel Lift, Marrow Crossing, the Sidings, the Shadeline),
   "factions":[{"id","name","short_name","description","belief","look","attitude_to_player","enemies":[enemy ids]}],
   "characters":[{"id","name","faction","role","description","voice":str (how they talk)}],
   "terms":[{"term","meaning"}] (>= 10: Shadeline, foil, White Noon, Flash, Rustbloom, SEXTANT, DISPATCH, tallies, Before-Noon, foil-picker, ...),
   "rename_suggestions":[{"file","old","new","why"}]  (for Fallout-like names in other teams' files: caps, Radroach, Pre-War, ghoul wording in item/ui text)}
- APPEND to data/quests.json: the 6 main + 4 side quests (same schema as the existing entries; keep every existing
  entry byte-identical; main quests first after the existing ones is fine). giver "npc", start_note null.
- CREATE data/notes_story.json: [{"id":"note_...","title":str,"site":landmarks site name,"text":str 120-700 chars}]
  — every note id used by a read step, plus 6 more ambient notes (one per site at least overall).
- CREATE tests/test_story.gd: extends SceneTree, same pattern as tests/run_tests.gd (check(cond,msg), print
  "Result: N failure(s)", quit(0/1)). It loads the JSON with FileAccess/JSON (no scene needed) and checks:
  lore schema + every field type; faction enemy ids exist in data/enemies.json (except yardmaster, allowed);
  every quest with giver "npc": ids unique, steps valid (kill targets in enemies.json or yardmaster; collect targets
  are items; visit targets are landmarks sites; read targets are a notes_story id or match ^talk_[a-z_]+$);
  main chain q_main_* present in order; note ids unique; every note site is a landmarks site;
  no forbidden word (case-insensitive: "vault","pre-war","radroach","ghoul","caps","brotherhood","wasteland ranger") in
  lore.json, notes_story.json, or the TEXT fields of npc quests (the "caps" reward KEY is allowed; check values only).
- Must NOT touch: anything under scripts/, data/items.json, data/enemies.json, data/landmarks.json, other tests.

## Check
1. `godot --headless --path . --import` twice.
2. `godot --headless --path . --check-only --script res://tests/test_story.gd` clean.
3. `godot --headless --path . --script res://tests/test_story.gd` → all PASS, exit 0.
4. `godot --headless --path . --script res://tests/run_tests.gd` and the other tests/test_*.gd: report results.
   NOTE: tests/test_backend.gd's data validator will reject giver "npc" and talk_/notes_story read targets until
   the backend validator is extended (requested from the hub). Report exactly which validator messages appear;
   do NOT edit the validator.
5. `python3 -m json.tool` style sanity: every JSON parses (use godot or cat to view).
Write REPORT.md: counts (places, factions, timeline, quests, notes), test output, word counts.
