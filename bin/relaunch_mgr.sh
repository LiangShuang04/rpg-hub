#!/bin/zsh
# Close a manager's pane and relaunch it on Sonnet in the same spot. Usage: relaunch_mgr.sh <team> <old-surface-id>
T=$1; OLD=$2; CM=/Applications/cmux.app/Contents/Resources/bin/cmux; F=~/dev/rpg-hub/memory/manager_surfaces.txt
NEW=$($CM new-split down --surface surface:$OLD --focus false --command "$HOME/dev/rpg-hub/bin/run_mgr.sh $T" | awk '{print $2}')
$CM close-surface --surface surface:$OLD >/dev/null 2>&1
touch $F; grep -v "^$T " $F > $F.tmp; echo "$T ${NEW#surface:}" >> $F.tmp; mv $F.tmp $F
echo "$T $OLD -> $NEW"
