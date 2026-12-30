#!/bin/zsh
# Spawn a SoCLaaS coding agent in its own worktree and its own cmux pane.
# Usage: soclaas_spawn.sh <parent-worktree-path> <agent-name> <model> <task-file> [split-from-surface]
#   parent-worktree-path: the team's worktree; the agent branches from its current commit (commit first!)
#   agent-name: short, unique, kebab-case (becomes the branch and .worktrees/<name>)
#   model: deepseek-v4.1-flash (default coder) or qwen4:35b (second coder)
#   task-file: the spec (files / interfaces / check); copied in as TASK.md
# Prints the new pane's surface id. The agent writes REPORT.md when done.
set -e
PARENT=$1; NAME=$2; MODEL=${3:-deepseek-v4.1-flash}; TASK=$4; FROM=${5:-}
REPO=/Users/liang/dev/rpg; WT=$REPO/.worktrees/$NAME; CM=/Applications/cmux.app/Contents/Resources/bin/cmux
[ -d "$PARENT" ] && [ -f "$TASK" ] || { echo "usage: $0 <parent-worktree> <name> <model> <task-file> [surface]"; exit 1; }
BASE=$(git -C "$PARENT" rev-parse HEAD)
git -C $REPO worktree add -q "$WT" -b "$NAME" "$BASE"
rsync -a $REPO/.worktrees/integrate/addons/ "$WT/addons/"
ln -sf $REPO/assets/polyhaven "$WT/assets/polyhaven"
cp "$TASK" "$WT/TASK.md"; cp /Users/liang/dev/rpg-hub/memory/contract.md "$WT/CONTRACT.md"
python3 - "$WT/opencode.json" <<'PY'
import json,sys
p=sys.argv[1]; c=json.load(open(p))
c["permission"]={"edit":"allow","external_directory":"deny","webfetch":"deny",
 "bash":{"*":"deny","godot *":"allow","sculta *":"allow","git status*":"allow","git diff*":"allow","git log*":"allow","git show*":"allow",
  "ls*":"allow","cat *":"allow","head *":"allow","tail *":"allow","rg *":"allow","grep *":"allow","wc *":"allow","find *":"allow","graphify *":"allow"}}
json.dump(c,open(p,'w'),indent=2)
PY
(cd "$WT" && $CM hooks opencode install --project --yes >/dev/null 2>&1; graphify update . >/dev/null 2>&1 || true)
PROMPT="You are a SoCLaaS coding agent ($NAME). Work ONLY in this folder ($WT, git branch $NAME); do not commit, merge, stash or reset. 1) Read CLAUDE.md (project rules), CONTRACT.md (team interfaces) and TASK.md (your task). 2) graphify-out/ has a graph of the data files and docs (graphify does not parse GDScript: use rg and read only the lines it points to, not whole files). 3) Before writing anything, check whether Godot 4.8 already has a built-in node or class for it, or whether an addon already in addons/ does it; use those instead of new code. 4) Run godot --headless --path . --import twice, then every tests/*.gd to see where things stand. 5) Do TASK.md in small steps: after each change run --check-only on the scripts you touched and rerun the tests. 6) When finished (or stuck after three tries), write REPORT.md: what you changed (file:function), test output, what is not done. Then say DONE. Your manager reviews your work and may send you amendments."
L=$WT/.opencode_launch.sh
printf '#!/bin/zsh\ncd %s\nexec opencode . -m soclaas/%s --prompt %q\n' "$WT" "$MODEL" "$PROMPT" > $L; chmod +x $L
# Tabs, not splits: opencode hangs at 99% CPU in tiny split panes (found by the release team).
PANE=pane:1000020000
if [ -n "$FROM" ]; then PANE=$($CM tree 2>/dev/null | awk -v s="$FROM" '/pane pane:/{p=$2} index($0,s" "){print p; exit}'); [ -z "$PANE" ] && PANE=pane:1000020000; fi
S=$($CM new-surface --pane "$PANE" --focus false --command "$L" | awk '{print $2}')
( sleep 20; $CM send-key --surface "$S" enter >/dev/null 2>&1 ) &
echo "$S $WT"
