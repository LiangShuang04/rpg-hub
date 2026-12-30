# Playbook

## Dispatching
1. Decide the work; split it so each worker owns separate files.
2. Write the spec (files / interfaces / check) and send it: `cmux agent message surface:<id> --from Astra -- "<spec>"`. For a long spec, write it into memory/briefs/<name>.md and send "Read ~/dev/rpg-hub/memory/briefs/<name>.md and do it".
3. Log it in memory/log.md; update workers.md.
4. When a worker reports, send it to the integrator for review and integration (it reads the full diff, runs every check and the game in a window, and reports back with screenshots and numbers). You decide whether it merges.

## New workers
- A new Claude worker: the integrator opens it (a cmux split running `claude "<brief>"` in a new worktree) on your order, so it is visible to the user. Claude has plenty of tokens: prefer Claude workers for all coding.
- No new Codex workers (scarce tokens) unless the user asks.

## SoCLaaS first (the user's standing instruction)
Give SoCLaaS as much as possible and never leave it idle: content (items, enemies, barks, quests, recipes, sounds, UI text, map data, tuning tables, weapon/model design specs) and also **code drafts as text** (a function, a shader, a data table) that a Claude worker reviews, tests and applies. Send the request to the integrator (surface:1000020000), which runs it in the SoCLaaS pane, validates it and delivers it to the right worktree. Models: deepseek-v4.1-flash (default; best at following schemas), nemotron3.5:30b (bulk lists), qwen4:35b (weak at arithmetic constraints; give it values), gpt-oss-120b (balance and reasoning), qwen3.8:27b, glm-5.3-flash. Big outputs: split into parts (one 15-weapon design job came back empty; three 5-weapon jobs worked).

## Showing the user
Ask the integrator for windowed screenshots, or to open the game in a window for the user to play. The user wants to see everything; every running agent is visible in its own cmux pane.

## Every new agent's brief includes (the user's standing instruction)
"First run `graphify update .` in your worktree if graphify-out/ is missing, and use `graphify query/def/callers` before reading whole files." (graphify does not parse GDScript, so for .gd code use `rg` and read only the lines it points to.)
