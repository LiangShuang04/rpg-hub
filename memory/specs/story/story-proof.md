# TASK: story-proof — editorial pass over all story text
Read every player-visible string in data/{lore,quests,notes_story,dialogue_*,npc_barks,cinematics,bestiary,shops}.json.
Fix: typos and grammar, contradictions with data/lore.json or with what the game actually does (directions, counts,
names, item names, places), leftover post-apocalyptic/sci-fi wording, lines that read as filler or repeat each
other, quest texts that do not tell the player where to go. Keep ids, keys, structure and story beats; keep lengths
the UI can show. Edit text only (plus tests if they assert a changed string).
Check: every tests/*.gd 0 failures ONE AT A TIME; tools/story_playtest.gd 0 failures. Never
OS.execute/create_process/shell_open/kill. REPORT.md: the 20 most important fixes (old -> new) and counts. DONE.
