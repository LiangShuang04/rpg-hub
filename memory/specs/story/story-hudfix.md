# TASK: story-hudfix — one failing test (urgent, small)
tests/test_hud.gd (line ~227) assumes data/landmarks.json still holds the OLD site names; this branch renamed them
to the new ones (data/name_map.json "sites" values). Make the test work with the renamed data (pick the site by its
displayed name; keep the name_map mapping checks meaningful). Only edit tests/test_hud.gd. Check: every tests/*.gd
0 failures. REPORT.md, then DONE.
