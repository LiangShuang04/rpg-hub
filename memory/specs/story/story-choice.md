# TASK: story-choice — the player's choice at the ninth lantern (two endings)
## Goal
After the Unstruck Bell falls, the player decides: relight the ninth lantern (current ending) or let it rest, as the
Quiet Tide argued (data/lore.json). Make it a real dilemma: notes/dialogue before the boss give both sides fairly
(a few new optional lines or notes), Elder Mu and Shu react differently, and the in-engine ending differs (lantern
stays dark, cool mist, the sea's own light; its own epilogue lines). Choice persists in the save; NPC lines after the
ending reflect it. Original writing only.
## Files
data/dialogue_*.json, data/cinematics.json, data/notes_story.json, scripts/story/*, tests/test_story*.gd,
tools/story_playtest.gd (cover both endings), tools/cinema_shots.gd (also shoot the second ending). Nothing else.
## Check
Every tests/*.gd 0 failures, ONE AT A TIME; playtest passes. No screen shake. Never
OS.execute/create_process/shell_open/kill. REPORT.md, then DONE.
