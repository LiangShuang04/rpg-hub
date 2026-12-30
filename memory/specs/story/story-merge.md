# TASK: story-merge — make the story branch agree with the map team's newest work (urgent)
The manager has merged `integrate` into your branch; tests/test_map.gd has conflict markers. Do not run git add/commit.
Context: our branch renamed the site names inside data/landmarks.json (and everywhere) to the new names. The map
team's code/tests (scripts/map/map_data.gd mapped_name, tests/test_map_travel.gd) assume landmarks still has OLD
names and translate them through data/name_map.json "sites". Make both work together: resolve the conflict, and
adjust data/name_map.json / tests (test_map.gd, test_map_travel.gd, test_story.gd) so every name shown on the map is
the new name and every suite passes. Prefer data/test changes over map code. Do not revert any renamed name.
Check: --import twice; every tests/*.gd 0 failures. REPORT.md, then DONE.
