#!/usr/bin/env bash
# Stop hook: after every reply, commit and push the repository so nothing is lost.
#
# Source: TariqDev43/claude-code-skills-lite (MIT), hooks/autosave.sh.
# Install: copy to .claude/hooks/autosave.sh, chmod +x, and register it as a
# Stop hook in settings.json. It commits everything in the working tree, so
# gitignore .env and any credential files first.
REPO="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$REPO" || exit 0
git add -A
git diff --cached --quiet && exit 0
git commit -q -m "Autosave: $(date '+%Y-%m-%d %H:%M')" || exit 0
git pull -q --rebase --autostash >/dev/null 2>&1
git push -q >/dev/null 2>&1 || true
exit 0
