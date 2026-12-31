# TASK: story-merchant — the merchant guild: spend and earn spirit shards
## Goal
Spirit shards are earned but cannot be spent. Trader An and Herbalist Lin become merchants: buy (herbs, pills,
food/water, gear, technique scrolls if item category exists) and sell from your pack, prices from item value
(sell ~40%), a small per-merchant stock that restocks after quests complete. A short original guild name and flavour
consistent with data/lore.json. Library check done by manager: no shop addon fits our custom inventory
(Game.inventory()); use built-in Controls and UiTheme/UiRoot like scripts/story/dialogue_ui.gd.
## Files
scripts/story/shop.gd (logic, unit-testable), scripts/story/shop_ui.gd, data/shops.json, a dialogue effect
{"shop": id} in scripts/story/dialogue.gd + a "Trade" choice in those two dialogue files, tests/test_story_shop.gd.
Do not edit other teams' files. Shards = Game.state().caps (persisted); stock must persist or restock sensibly.
## Check
Every tests/*.gd 0 failures, run ONE AT A TIME (never parallel godot runs; fixed-delta timing); tools/story_playtest.gd
passes. Never use OS.execute/create_process/shell_open/kill. tools/shop_shots.gd (windowed, one PNG of the shop, to the
dir after --) for the manager. REPORT.md, then DONE.
