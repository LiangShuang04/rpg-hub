# Morning report (2026-12-31 07:32)
main @ d60ec2c. Merged overnight (see log.md): story world + names + scripted playthrough; map fast travel, icons, minimap, Spirit Sense; release rename + save migration, settings/pause, cultivation HUD, gamepad; enemies LimboAI, Unstruck Bell (3 phases), 8 beasts with signature attacks; character movement kit + Codex cultivator polish; graphics cultivation landscape.
Open: test_map_sense fails on main (wall-clock timing; map fixing). Gameplay (alchemy, tribulation) and spells READYs pending; release save slots + macOS export in progress; story opening/ending + NPC looks.
Skipped for approval: none. Codex used once (cultivator model).
Hub hit its usage limit at 07:32; resume_at.sh messages managers at 07:55.
Managers out of usage too (handover in .worktrees/<team>/MANAGER_NOTES.md):
- spells (weapons team): spells-core fce7c26 ready but unmerged; needs an integrate merge + pad defaults. spells-scrolls agent (surface:1000020101) still running, unreviewed.
- story: 9683e94 not ready (test_story_cinema has 1 failure); story-fix agent still running.
- graphics: gfx-temple and gfx-polish running, unreviewed; gfx-photo and gfx-dress paused with SIGSTOP (resume with kill -CONT).
READY, waiting for the hub's review (merge these first on resume):
- map 406cf3b: Spirit Sense test stepped with a fixed delta; per-kind glyphs on sense marks. Map reports 31/31 suites pass.
- character c852111: sword flight (G to fly, Space rise, X descend, Shift boost) + plunge strike, Materials.dress hook. Fly is on G because V clashed with map's Spirit Sense. The character manager has stopped and has no agents running. Still to do: robe colours, emotes, climbing, swimming.
- gameplay d0546c4: realms + tribulation, alchemy, HUD re-skin, 40 m safe start, freed-enemy crash fix, meditate on Q. Gameplay reports all suites pass and 120 fps.
