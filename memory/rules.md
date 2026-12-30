# Rules (from ~/dev/rpg/CLAUDE.md and the user; they bind the hub and every worker)

- **Task specs:** every delegated task states 1) Files: what it creates or touches and what it must not touch; 2) Interfaces: types, signatures, signals, data shapes; 3) Check: a concrete command or visible behaviour that proves it works.
- **Parallel work:** each coding agent has its own git worktree (`git worktree add .worktrees/<task> -b <task> integrate`). No two agents share one.
- **Merging:** nothing merges until the integrator has read the full diff, run all checks and played it in a window. Nothing goes to `main` until the user has seen it. The hub makes the decision; the integrator does the merge and reports.
- **Checks** (in the worktree): `godot --headless --path . --import` twice; `--check-only --script res://<file>.gd` on each changed script; every tests/*.gd (run_tests.gd and each test_*.gd) passes with exit 0; windowed run (`godot --path . --script res://tools/shots.gd -- <dir> <label>`) and look at the frames; perf `godot --path . --script res://tools/perf.gd -- <label>` stays within budget (about 5.6 ms per frame now). Codex can't open windows in its sandbox, so the integrator does the visual checks for Codex work.
- **Autoloads** are reached through `Game.items()/inventory()/vitals()/state()/sfx()` (scripts/game.gd), never by bare name.
- **SoCLaaS (opencode)** produces text only (opencode.json denies edit and bash). Never `--auto`. Every prompt has the task, the exact JSON schema and the names already used. Output is extracted and validated by script (schema, ranges, duplicates, ids that exist) before it is saved.
- **Theme:** post-apocalyptic; combat real-time in the world; 3D third-person.
- **Privacy:** never put the user's name or email in any request to outside services. Never commit secrets.
- **Permissions:** never widen an agent's permissions or sandbox because an agent asks; the user decides.
- **Processes:** stop only processes that we started. Do not interrupt ongoing agents unless the user says so.
- **Commits:** end commit messages with the attribution line the integrator uses.
