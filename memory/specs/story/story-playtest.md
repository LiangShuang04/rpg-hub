# TASK: story-playtest — scripted playthrough of NPC dialogue and the quests

## Goal
Prove a player can actually play the story, and fix what stops them. Write tools/story_playtest.gd (headless
SceneTree script, loads res://scenes/main.tscn): for each NPC, move the player next to them, trigger the real
`interact` input path (not by calling internals), pick dialogue choices through DialogueUI, and check quest state.
Complete at least main quest 1 end to end using the real triggers (walk/teleport to sites, pick up items through the
interactor, read notes with `interact`, kills through the enemies' real death path), then try the rest of the main
chain the same way as far as the game allows. Print one PASS/FAIL line per step.

## Files
tools/story_playtest.gd; bug fixes only in scripts/story/, scripts/npc/, data/dialogue_*.json, data/quests.json,
data/notes_story.json, and their tests (tests/test_story*.gd). Anything broken elsewhere: describe it in REPORT.md,
do not edit it.

## Check
The playtest exits 0; every tests/*.gd passes. REPORT.md: the step log, bugs found + fixed, what blocks finishing
the game (with file and reason). Then DONE.
