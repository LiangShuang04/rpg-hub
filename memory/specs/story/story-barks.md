# TASK: story-barks — NPCs react to your progress without being talked to
## Goal
The four NPCs speak short ambient lines (floating text above the head, fading) when the player is within ~7 m: varied
by quest progress, ending choice, and time of day/weather if a public getter exists. Rate-limited, never during
dialogue, cinematics or combat; no audio needed. 8+ original lines per NPC, in their lore.json voices.
## Files
scripts/npc/*, scripts/story/*, data/npc_barks.json (new), tests/test_story_barks.gd. Nothing else.
## Check
Every tests/*.gd 0 failures, ONE AT A TIME; tools/story_playtest.gd passes. Never
OS.execute/create_process/shell_open/kill. tools/bark_shots.gd (windowed, one PNG with a bark visible, dir after --).
REPORT.md, then DONE.
