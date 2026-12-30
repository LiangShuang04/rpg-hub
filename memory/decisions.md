# Decisions (newest first)

- 2026-12-31: The Claude session (surface:1000020000) is the command hub again: Astra (Codex) is out of tokens. This folder stays the hub's persistent memory, kept by Claude. Claude does not code everything itself: SoCLaaS models write the code in their own worktrees and panes, Claude reviews and sends amendments back.
- 2026-12-31: Coding bake-off (a minimap projection function, 9 Godot checks, 3 tries each): deepseek-v4.1-flash 27/27, qwen4:35b 27/27, gpt-oss-120b 25, glm-5.3-flash 25, qwen3.8:27b 18 (one hang), nemotron3.5:30b 2. Coding goes to deepseek (first) and qwen4 (second); nemotron never codes (bulk lists only). Test: scratchpad/bakeoff (task.prompt, test.gd, score.py).
- 2026-12-31: graphify has no GDScript support (.gd is not in its CODE_EXTENSIONS), so its graphs here cover only data JSON, Python, shell and docs. It was run on every worktree at the user's request; agents are told to run `graphify update .` and use it for the data files, but it will not map the game code.
- 2026-12-31: SoCLaaS coding agents may edit files in their own worktree only (opencode.json there: edit allow, external_directory deny, webfetch deny, bash allowlist godot/sculta/read-only commands). The user approved this. The main checkout keeps deny-all.

- 2026-12-31: Astra (Codex) becomes the command hub with persistent memory in ~/dev/rpg-hub; the Claude lead session becomes the integrator worker. Reason: the user's request; Codex tokens are scarce, Claude's are plentiful.
- 2026-12-31: All teams were rebased onto `integrate` 746fb3d so new work builds against the real systems. Reason: the teams had coded against stand-ins, which caused 15 integration failures.
- 2026-12-31: Quests and crafting logic went to backend, their screens to UI. Reason: no team owned them.
- 2026-12-31: deepseek's balance pass was applied, except machete damage 12 (not 10) and the trauma kit heal at 60 (not 40). Reason: those proposals overcorrected.
- Earlier: camera shake removed for good (the user's request); physics interpolation on.
