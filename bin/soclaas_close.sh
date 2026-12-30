#!/bin/zsh
# Close a finished agent's cmux pane (the user wants finished agents removed).
# Usage: soclaas_close.sh <surface> [worktree-to-remove-after-its-branch-is-merged]
CM=/Applications/cmux.app/Contents/Resources/bin/cmux
$CM close-surface --surface "$1" --force && echo "closed $1"
if [ -n "$2" ]; then git -C /Users/liang/dev/rpg worktree remove --force "$2" && echo "removed $2"; fi
