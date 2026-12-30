# Playbook

## Dispatching
1. Decide the work; split it so each worker owns separate files.
2. Write the spec (files / interfaces / check) and send it: `cmux agent message surface:<id> --from Astra -- "<spec>"`. For a long spec, write it into memory/briefs/<name>.md and send "Read ~/dev/rpg-hub/memory/briefs/<name>.md and do it".
3. Log it in memory/log.md; update workers.md.
4. When a worker reports, send it to the integrator for review and integration (it reads the full diff, runs every check and the game in a window, and reports back with screenshots and numbers). You decide whether it merges.

## New workers
- A new coder: a SoCLaaS agent in its own worktree and cmux pane: `opencode . -m soclaas/deepseek-v4.1-flash --prompt "<brief>"` (second choice qwen4:35b), with that worktree's opencode.json scoped (edit inside, godot/sculta/read-only bash) and `cmux hooks opencode install --project`. Press Enter in the pane once to submit the prompt. The hub (Claude) reviews every diff and sends amendments back; it does not write the code itself.
- No new Codex workers (scarce tokens) unless the user asks.

## SoCLaaS first (the user's standing instruction)
Give SoCLaaS as much as possible and never leave it idle: content (items, enemies, barks, quests, recipes, sounds, UI text, map data, tuning tables, weapon/model design specs) and also **code drafts as text** (a function, a shader, a data table) that a Claude worker reviews, tests and applies. The hub runs content jobs in the SoCLaaS pane (surface:1000020007), validates them by script and delivers them to the right worktree. Models: deepseek-v4.1-flash (default; best at following schemas), nemotron3.5:30b (bulk lists), qwen4:35b (weak at arithmetic constraints; give it values), gpt-oss-120b (balance and reasoning), qwen3.8:27b, glm-5.3-flash. Big outputs: split into parts (one 15-weapon design job came back empty; three 5-weapon jobs worked).

## Showing the user
The hub takes windowed screenshots, or to open the game in a window for the user to play. The user wants to see everything; every running agent is visible in its own cmux pane.

## Every new agent's brief includes (the user's standing instruction)
"First run `graphify update .` in your worktree if graphify-out/ is missing, and use `graphify query/def/callers` before reading whole files." (graphify does not parse GDScript, so for .gd code use `rg` and read only the lines it points to.)

## Libraries before code (the user's standing instruction)
Before any brief: search online for a Godot 4 addon, library or built-in feature that already does it (check the licence is permissive, it supports Godot 4.x and it is maintained). The brief names it with its URL and install steps; agents integrate it rather than re-implementing it. Downloads into the repo need the user's yes (name, source, size).
