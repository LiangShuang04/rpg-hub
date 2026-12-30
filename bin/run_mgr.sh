#!/bin/zsh
# Launch a Claude team manager in its team worktree. Usage: run_mgr.sh <team>
T=$1; cd /Users/liang/dev/rpg/.worktrees/$T || exit 1
B=~/dev/rpg-hub/memory/briefs/mgr
exec claude --model sonnet "$(cat $B/_common.md; echo; cat $B/$T.md; echo; echo "RESTART NOTE: you replace an earlier manager of this team. Read MANAGER_NOTES.md in this worktree FIRST and continue from it; your SoCLaaS agents are still running in the surfaces it lists. Follow the Token budget section of MANAGER_FORMAT.md strictly.")"
