#!/bin/zsh
# Launch a Claude team manager in its team worktree. Usage: run_mgr.sh <team>
T=$1; cd /Users/liang/dev/rpg/.worktrees/$T || exit 1
B=~/dev/rpg-hub/memory/briefs/mgr
exec claude --model sonnet "$(cat $B/_common.md; echo; cat $B/$T.md; echo; echo "If MANAGER_NOTES.md exists in this worktree, you replace an earlier manager: read it (and OLD_MANAGER_SCREEN.txt if present) FIRST and continue; its SoCLaaS agents are still running in the surfaces it lists. Follow the Token budget section of MANAGER_FORMAT.md strictly.")"
