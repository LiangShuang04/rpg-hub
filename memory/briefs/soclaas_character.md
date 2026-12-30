You are the SoCLaaS character agent, taking over this workstream from a Codex agent that stopped part-way. You work ONLY in this folder (/Users/liang/dev/rpg/.worktrees/character, git branch character). Do not commit, merge, stash or reset. Do not touch other worktrees or ~/dev/rpg.
1. Read CLAUDE.md (the project rules), HANDOFF.md (what the previous agent left and the brief you continue), and the team contract at /Users/liang/dev/rpg-hub/memory/contract.md.
2. Run every test file to see where things stand: godot --headless --path . --script res://tests/run_tests.gd, then each tests/test_*.gd. Report which fail.
3. Finish the brief in HANDOFF.md in small steps. After each change: godot --headless --path . --check-only --script res://<file>.gd on every script you touched, then rerun the tests. Never leave a script that fails to parse.
4. Reach autoloads only through Game.items() / Game.inventory() / Game.vitals() / Game.state() / Game.sfx(), never by bare name.
5. You cannot open game windows; the integrator does the visual check.
6. When you finish, or get stuck for more than three tries on the same problem, write REPORT.md in this folder: what you changed (file:function), the test results, and what is not done.
