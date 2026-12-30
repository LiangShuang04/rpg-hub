# TASK: story-cinema — opening and ending sequences (in engine)

## Goal
A new player must feel the premise in the first 40 seconds, and finishing the game must feel like a finale.
- Opening (new game only, skippable with Esc/Space): slow Camera3D fly-over of the real map (the sites, the elder),
  title "Lanterns Above the Mist" (data/ui_text.json game_title/subtitle), 4-6 short narration lines from data/lore.json
  premise, then hand control back with a hint to talk to Elder Mu. Never on a loaded save.
- Ending (when q_main_unstruck_bell completes and the elder's ending dialogue closes): the ninth lantern lights
  (warm OmniLight + GPUParticles3D at the last site), the mist light warms, camera rises, short epilogue lines,
  "THE END" + continue playing.
No screen shake. Use built-ins (Camera3D, Tween/AnimationPlayer, CanvasLayer, path by Tween/Curve3D); the manager
found no addon needed.

## Files
scripts/story/cinematics.gd (new), data/cinematics.json (new, all text/timings), tests/test_story_cinema.gd, one-line
hooks in scripts/story/story.gd. Do not edit scripts/ui, world.gd or others' files. Must stay inert in tests and tool
scripts (tools/shots.gd, tools/story_playtest.gd, headless) unless a test starts it explicitly.

## Check
All tests/*.gd and tools/story_playtest.gd pass. Provide tools/cinema_shots.gd (windowed: saves 4 PNGs, 2 per
sequence, to the dir after --) for the manager to run. REPORT.md, then DONE.
