# TASK: story-npc — NPCs that look like cultivators and show where the story goes

## Goal
- Use res://assets/models/cultivator.glb (read-only) for NPCs instead of scavenger.glb, each clearly distinct
  (robe colour, hat/hair accessory, prop from data/dialogue_<id>.json "look"), with a believable idle pose
  (not a T-pose; use the model's animations/skeleton if it has them).
- Quest marker above an NPC who has a quest to offer or a talk_ step waiting ("!" / "?" Label3D), updated on change.
- Make those NPCs show on the minimap/map: check how scripts/map/map_data.gd collects markers
  (Game.state().map_markers or groups) and feed it without editing scripts/map or scripts/ui; if impossible, say so.
## Files
scripts/npc/npc.gd, scripts/story/story.gd (markers only; another agent adds a one-line hook there too),
data/dialogue_*.json "look", tests/test_story_dialogue.gd. Also tools/npc_shots.gd (windowed: one PNG per NPC, camera
3 m in front, to the dir after --) for the manager to run.
## Check
All tests/*.gd and tools/story_playtest.gd pass. REPORT.md, then DONE.
