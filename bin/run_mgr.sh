#!/bin/zsh
# Launch a Claude team manager in its team worktree. Usage: run_mgr.sh <team>
T=$1; cd /Users/liang/dev/rpg/.worktrees/$T || exit 1
B=~/dev/rpg-hub/memory/briefs/mgr
exec claude "$(cat $B/_common.md; echo; cat $B/$T.md)"
