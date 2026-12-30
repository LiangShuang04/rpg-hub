# TASK: story-rename — originality pass + backend validator for story data

## Goal
1. Nothing the player can READ looks borrowed from an existing franchise (especially Fallout). Canon: currency is
   "tallies" (stamped brass freight tokens), the old world is "Before-Noon", the sun-burned people are the "Noonburnt"
   or "Penitents" (NOT "ghoul", NOT "scorched"), rust-plated animals are "bloom-beasts".
   Replace: Bottle caps / caps as money, Radroach, Pre-War, ghoul wording, and anything else you judge franchise-like
   in item/enemy/elite/landmark/bark/ui names and descriptions, and in player-visible strings in scripts/ui and
   scripts/inventory_ui.gd.
2. Extend the backend data validator so story quests are valid: quest giver "npc" is allowed; a "read" step target may
   be an id in data/notes_story.json (the file may not exist yet) or a dialogue flag matching ^talk_[a-z_]+$.

## Files
- May edit: data/*.json EXCEPT data/quests.json, data/lore.json, data/notes_story.json; player-visible STRING
  literals only in scripts/**/*.gd; scripts/backend/data_validator.gd; tests/test_backend.gd (add tests).
- Keep every id and JSON key unchanged (e.g. the reward key "caps", ids like cinder_ghoul stay): change only what is
  displayed. If an id really must change, do not; list it in REPORT.md instead.

## Check
godot --headless --path . --import twice; --check-only each touched script; every tests/*.gd passes, exit 0.
REPORT.md: a table old -> new (file), ids you left alone, test output. Also list the player-visible "caps" strings in
data/quests.json as old -> new (do not edit that file; another agent owns it).
