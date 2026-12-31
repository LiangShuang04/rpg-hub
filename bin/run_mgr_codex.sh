#!/bin/zsh
# Launch a CODEX team leader (instead of a Claude one) in its team worktree. Usage: run_mgr_codex.sh <team>
# Same brief and rules as run_mgr.sh. Codex is on the user's small plan: use for at most one or two teams.
T=$1; cd /Users/liang/dev/rpg/.worktrees/$T || exit 1
B=~/dev/rpg-hub/memory/briefs/mgr
exec codex "$(cat $B/_common.md; echo; cat $B/$T.md; echo; echo "You are a Codex team leader: the same rules apply as for Claude managers (you write NO game code; SoCLaaS agents do; you review, amend, merge into your team branch and report READY to the hub). If MANAGER_NOTES.md exists here, read it first and continue. Follow the Token budget section of MANAGER_FORMAT.md strictly.")"
