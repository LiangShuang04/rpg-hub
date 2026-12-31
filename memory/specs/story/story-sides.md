# TASK: story-sides — prove every side and errand quest can be finished; fix what cannot
Extend tools/story_playtest.gd to also play the 4 q_side_* quests (offered by their NPC) and the older radio/note
quests, through the same real input paths, after the main chain. Fix blockers in story-owned files only
(data/quests.json, data/dialogue_*.json, data/notes_story.json, scripts/story, scripts/npc); report others.
Also check the text reads right: no old-theme wording (radio, rails, spikes, caravans...) left in quests.json.
Check: every tests/*.gd 0 failures, ONE AT A TIME; playtest passes. Never OS.execute/create_process/shell_open/kill.
REPORT.md, then DONE.
