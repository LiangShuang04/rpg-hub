# TASK: story-apply — apply data/name_map.json so nothing the player reads is from the old post-apocalypse theme

## Goal
The game is now a cultivation game (CLAUDE.md, data/lore.json). Apply data/name_map.json: item and enemy
display names/descriptions, landmarks site names (rename the key/name AND every reference in data/*.json and
scripts/ and tests/). Also rewrite every other player-visible old-theme text: the older radio/note quests,
data/barks.json, enemy_barks.json, elites.json, enemy_names.json, ui_text.json (keep game_title/game_subtitle),
recipes.json names, readable item texts, and visible string literals in scripts/.
Currency is shown as "spirit shards". NEVER change ids or JSON keys (reward key "caps" stays).

## Files
data/*.json (not dialogue_*.json, lore.json, bestiary.json, realms.json, name_map.json), string literals in
scripts/**/*.gd except scripts/ui/ and scripts/story/ (list needed changes there in REPORT.md), tests that assert
old names (not tests/test_backend.gd).

## Check
--import twice; every tests/*.gd: no new failures compared with before your change (run them first).
rg -i "caps|scrap|radio|ghoul|radroach|pre-war|wasteland" over data/ and report what remains and why.
REPORT.md, then DONE.
