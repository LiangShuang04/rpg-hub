# TASK: story-fix — three small fixes (urgent)
1. tests/test_story_cinema.gd fails "warm mist light stays after the ending" since newer world code was merged
   (likely a day/night or weather system now drives the Environment every frame). Make the ending's warm mist
   really persist by working with that system (find it; do not edit other teams' files if a public hook/property
   exists; say if not). Do not just weaken the test.
2. Respawn points are still named "... Relay" in data/encounters.json (and name_map if present): the game shows
   spirit beacons, so rename display names to "... Spirit Beacon". Ids unchanged; update tests that assert them.
3. tests/test_bestiary.gd writes a fixed user:// fixture shared across worktrees: make the path unique per run and
   clean it up.
Never use OS.execute/create_process/shell_open/kill. Check: every tests/*.gd 0 failures and
tools/story_playtest.gd passes. REPORT.md, then DONE.
