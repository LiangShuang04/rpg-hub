# The user's preferences

- Wants a AAA-grade game; judges by playing it in a window and by screenshots.
- SoCLaaS first: delegate as much as possible to the SoCLaaS models; Claude and Codex only for the harder tasks; never leave SoCLaaS idle.
- Codex (Astra) is out of tokens: Claude (surface:1000020000) is the command hub again; SoCLaaS does the coding.
- Every running agent and subagent must be visible in its own cmux pane.
- Do not interrupt ongoing agent processes.
- Show results before committing or merging to main when they've asked to see them.
- No screen shake (turned off earlier at their request; weapon camera kicks must stay tiny).
- Controls they care about: running must work and look right.
- SoCLaaS API is free: always prioritise giving tasks to SoCLaaS (coding included); Claude reviews and sends amendments.
- When making anything, always search online first for a ready-made library / Godot addon / built-in engine feature, and use it instead of coding it from scratch. Put the chosen library (URL, licence, install) in the brief.

## Overnight standing orders (2026-12-31, the user is asleep and approves nothing)
- Team format, always: one Claude manager per team, managing SoCLaaS sub-agents that do ALL the coding and heavy lifting. The manager only reviews, sends amendments back to its SoCLaaS agents, and reports to the hub once the code in its worktree is production quality. Claude (hub and managers) writes no code. Managers may spawn SoCLaaS agents; the hub may spawn more managers. As many agents as useful, to make the game AAA.
- Before writing any code: search online for an existing solution.
- The hub reviews (full diff, all tests, a windowed run) and merges into main everything the managers report ready, including what is waiting on `integrate`. Failures go back to the team, not into main. Every merge is its own merge commit (revertible).
- Downloads allowed without asking: MIT/BSD/Apache/CC0 libraries from official GitHub releases or the Godot Asset Library, with a verified checksum, pinned in tools/install_addons.sh. Never anything paid. Anything else that needs the user's approval is skipped (not held) and listed in the morning report.
- New SoCLaaS worktrees get the same scoped opencode.json (edit inside the worktree; bash: godot, sculta, read-only commands; no web, no external directories).
- Skills: install the confirmed list (not Claude Mem: overlaps the hub memory; not Headroom: an API proxy). Plain skills yes; hooks only after reading their code; nothing that weakens permission checks or safety hooks. Then `claude doctor` for health, keep one workflow system (superpowers) plus small single-purpose skills, report what was removed.
- Codex: the user's 5-hour Codex limit resets at about 06:45 (KST) on 2026-12-31; after that any Codex agent (Astra included) may help, but sparingly (a 30 USD plan). All token-heavy work stays on SoCLaaS.
- Every agent created must appear in cmux (its own pane) and be removed (pane closed) when it is done.
- Always run graphify (`graphify update .`) on every new worktree as it is created (soclaas_spawn.sh does it).
- GOAL (2026-12-31 night): make the game production ready, push toward AAA graphics, make it stand out, and surprise the user with a FUN game when they wake up.
- THEME (2026-12-31): post-apocalyptic + SCI-FI. Everything must be ORIGINAL (no names, characters, factions, designs, logos, lore, music or level layouts taken from existing games, films or books, so nothing can be copyright claimed). Before making any content or design, search the web for existing ideas in that space and make sure ours differs clearly; note what was checked in the report.
- TOKENS (2026-12-31 ~04:00): Claude is using too many tokens. Managers give SoCLaaS HIGH-LEVEL orders (goal, files, interfaces, check), read REPORT.md + tests + only the diff hunks that matter, don't poll screens (check every 20-30 min), batch amendments, STATUS every ~90 min, and hand reading/summarising/drafting to SoCLaaS. Same for the hub.
- KEEP IMPROVING (2026-12-31 ~04:05): keep improving the game until the user comes back. When a team runs out of milestones, it takes the next item from memory/backlog.md for its area (or proposes a new original feature to the hub) and keeps going. Never idle.
- PIVOT (2026-12-31 ~04:30): the game is now an original CULTIVATION (xianxia) action RPG (feel of "Battle Through The Heavens", nothing copied); spells are the main attacks; post-apoc and sci-fi dropped. Brief: memory/briefs/PIVOT_CULTIVATION.md. Codex (after ~06:45) may help with 3D models and effects, sparingly, via the hub; heavy lifting stays SoCLaaS.
