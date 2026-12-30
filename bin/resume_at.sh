#!/bin/zsh
# Wait until HH:MM (default 07:55), then tell every Claude session to continue after the usage-limit reset.
# Usage: resume_at.sh [HH:MM]   Log: ~/dev/rpg-hub/resume.log
AT=${1:-07:55}; CM=/Applications/cmux.app/Contents/Resources/bin/cmux; LOG=~/dev/rpg-hub/resume.log
now=$(date +%s); target=$(date -j -f "%Y-%m-%d %H:%M" "$(date +%Y-%m-%d) $AT" +%s)
[ $target -le $now ] && target=$((target + 86400))
echo "$(date) waiting until $(date -r $target)" >> $LOG
while [ $(date +%s) -lt $target ]; do left=$((target - $(date +%s))); sleep $(( left < 300 ? left : 300 )); done
MSG="Resume: the Claude usage limit has reset ($(date +%H:%M)). If you stopped because of the limit, continue your current milestone from where you left off. If your context was lost, re-read your brief (~/dev/rpg-hub/memory/briefs/mgr/), REPORT.md files and git log in your worktree first. Keep following MANAGER_FORMAT.md."
for s in 1000020012 1000020019 1000020020 1000020021 1000020022 1000020023 1000020024; do
  echo "$(date +%T) surface:$s $($CM agent message surface:$s --from Resume -- "$MSG" 2>&1 | head -1)" >> $LOG
done
HUB="Resume (hub): the usage limit has reset. Continue as command hub: read ~/dev/rpg-hub/memory/workers.md, state.md and the end of log.md, collect STATUS/READY from every manager, review and merge READY work into integrate (integrate into main once every test passes), and keep the teams going toward the user's goal."
echo "$(date +%T) hub $($CM agent message surface:1000020000 --from Resume -- "$HUB" 2>&1 | head -1)" >> $LOG
