# Workers (2026-12-31 night)

Hub: Claude, cmux surface:1000020000. Staging branch: `integrate` (.worktrees/integrate) -> `main` when every check passes
(held back only by the enemies physics-budget test: 3.8 ms vs 1.5 ms, the enemies team's milestone 1).

| Team | Claude manager | SoCLaaS coders | Worktree / branch |
|---|---|---|---|
| character | surface:1000020019 | surface:1000020015 (deepseek) | .worktrees/character / character |
| enemies | surface:1000020020 | surface:1000020016 (deepseek; LimboAI queued) | .worktrees/enemies / enemies |
| weapons | surface:1000020021 | surface:1000020017 (deepseek) | .worktrees/weapons / weapons |
| map | surface:1000020012 | spawns its own | .worktrees/map / map |
| graphics | surface:1000020022 | spawns its own | .worktrees/graphics / graphics |
| story | surface:1000020023 | spawns its own | .worktrees/story / story |
| gameplay | surface:1000020024 | spawns its own | .worktrees/gameplay / gameplay |

Old panes: surface:1000020014 (Astra, out of tokens; don't message until ~06:45, then sparingly), surface:1000020007 (~/dev/rpg shell).
Launchers: bin/run_mgr.sh <team>, bin/soclaas_spawn.sh, bin/soclaas_close.sh. Briefs: memory/briefs/mgr/.
Merge flow: team READY -> hub reviews (diff, all tests, window) -> merge --no-ff into integrate -> integrate into main when all green.


## Update 04:10
All managers on Sonnet; surfaces in memory/manager_surfaces.txt (map, character, enemies, weapons, graphics, story, gameplay, release). Release team (new) owns scripts/ui/ + menus/settings/export. Backlog: memory/backlog.md. Standing order: keep improving until the user returns.
