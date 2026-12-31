#!/bin/zsh
# Push a repo's branch to GitHub with an old author email replaced by the repo's current
# user.email (the GitHub no-reply address). The rewrite happens in a temporary clone, so
# the local repo, worktrees and branches are untouched. It is deterministic (the same
# commits always get the same new ids), so later pushes are normal fast-forwards.
# Usage: OLD_EMAIL=<address to replace> publish_github.sh <local-repo> <owner/name> [branch=main]
# The old address is passed in at run time on purpose: never write it into a tracked file.
set -e
SRC=$1; DEST=$2; BR=${3:-main}
[ -n "$OLD_EMAIL" ] && [ -e "$SRC/.git" ] || { echo "usage: OLD_EMAIL=... $0 <local-repo> <owner/name> [branch]"; exit 1; }
NEW_EMAIL=$(git -C "$SRC" config user.email)
case "$NEW_EMAIL" in *@users.noreply.github.com) ;; *) echo "set user.email to the GitHub no-reply address first"; exit 1;; esac
TMP=$(mktemp -d "${TMPDIR:-/tmp}/publish.XXXXXX")
git clone -q --no-local --single-branch --branch "$BR" "$SRC" "$TMP/repo"
cd "$TMP/repo"
export OLD_EMAIL NEW_EMAIL
FILTER_BRANCH_SQUELCH_WARNING=1 git filter-branch -f --env-filter '
[ "$GIT_AUTHOR_EMAIL" = "$OLD_EMAIL" ] && export GIT_AUTHOR_EMAIL="$NEW_EMAIL"
[ "$GIT_COMMITTER_EMAIL" = "$OLD_EMAIL" ] && export GIT_COMMITTER_EMAIL="$NEW_EMAIL"
true' -- "$BR" >/dev/null
if git log "$BR" --format='%ae%n%ce' | grep -qvF "$NEW_EMAIL"; then
  echo "other author emails remain:"; git log "$BR" --format='%ae%n%ce' | sort -u | grep -vF "$NEW_EMAIL" | grep -v "noreply@anthropic.com" && { echo "not pushing"; exit 1; }
fi
git -c credential.helper= -c credential.helper="!gh auth git-credential" push -q "https://github.com/$DEST.git" "$BR:$BR"
echo "pushed $BR to https://github.com/$DEST ($(git rev-parse --short $BR))"
rm -rf "$TMP"
