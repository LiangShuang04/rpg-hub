# Decisions (newest first)

- 2026-12-31: Astra (Codex) becomes the command hub with persistent memory in ~/dev/rpg-hub; the Claude lead session becomes the integrator worker. Reason: the user's request; Codex tokens are scarce, Claude's are plentiful.
- 2026-12-31: All teams were rebased onto `integrate` 746fb3d so new work builds against the real systems. Reason: the teams had coded against stand-ins, which caused 15 integration failures.
- 2026-12-31: Quests and crafting logic went to backend, their screens to UI. Reason: no team owned them.
- 2026-12-31: deepseek's balance pass was applied, except machete damage 12 (not 10) and the trauma kit heal at 60 (not 40). Reason: those proposals overcorrected.
- Earlier: camera shake removed for good (the user's request); physics interpolation on.
