#!/usr/bin/env bash
# Usage: verify_clone.sh [repo-url]   (default: the umbrella repo)
# Clones the umbrella with submodules into a scratch directory and checks it.
# Exit 0: all checks pass. Exit 1: at least one FAIL. The scratch clone is always removed.
set -u
URL="${1:-https://github.com/pjfitzgibbons/ms-security.git}"
SCRATCH=$(mktemp -d)
trap 'rm -rf "$SCRATCH"' EXIT
fails=0
ok()   { echo "ok    $*"; }
fail() { echo "FAIL  $*"; fails=$((fails + 1)); }

git clone -q --recurse-submodules "$URL" "$SCRATCH/clone" || { echo "FAIL  clone of $URL"; exit 1; }
cd "$SCRATCH/clone" || exit 1
ok "cloned $URL at $(git rev-parse --short HEAD)"

for f in README.md CLAUDE.md .gitmodules; do
  [ -f "$f" ] && ok "$f present" || fail "$f missing"
done
# The umbrella root is a launch directory too, and settings.json is read from the launch directory only.
[ -f .claude/settings.json ] && ok "root has .claude/settings.json" || fail "root lacks .claude/settings.json"
[ -f .claude/hooks/no_ai_attribution.py ] && ok "root has the attribution hook" || fail "root lacks the attribution hook"
[ -e .mcp.json ] && fail "umbrella root carries .mcp.json (it would reach every repo below)" || ok "no .mcp.json at the root"

# One entry per submodule: path, pinned commit, populated, pin on the remote default branch.
for path in $(git config -f .gitmodules --get-regexp '\.path$' | awk '{print $2}'); do
  pin=$(git ls-tree HEAD "$path" | awk '{print $3}')
  short=${pin:0:7}
  [ -n "$(ls -A "$path" 2>/dev/null)" ] && ok "$path populated (pin $short)" || { fail "$path empty"; continue; }
  git -C "$path" branch -r --contains "$pin" | grep -q 'origin/' \
    && ok "$path pin $short is on a remote branch" || fail "$path pin $short is not on any remote branch"
  [ -f "$path/.claude/settings.json" ] && ok "$path has .claude/settings.json" || fail "$path lacks .claude/settings.json"
  [ -f "$path/.claude/hooks/no_ai_attribution.py" ] && ok "$path has the attribution hook" || fail "$path lacks the attribution hook"
done

[ "$fails" -eq 0 ] && echo "PASS" || echo "$fails check(s) FAILED"
[ "$fails" -eq 0 ]
