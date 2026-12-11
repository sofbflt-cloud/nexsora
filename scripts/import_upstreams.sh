#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"
[[ -z "$(git status --porcelain)" ]] || { echo "Worktree must be clean" >&2; exit 2; }
git subtree -h >/dev/null 2>&1 || { echo "Install git-subtree first" >&2; exit 2; }
add_subtree() {
  local url="$1" tag="$2" prefix="$3"
  if git ls-tree HEAD "$prefix" | grep -q .; then echo "[skip] $prefix"; return; fi
  git subtree add --prefix="$prefix" "$url" "$tag" --squash
}
add_subtree https://github.com/immich-app/immich.git v3.4.2 upstream/immich
add_subtree https://github.com/AppFlowy-IO/AppFlowy.git 0.15.3 upstream/appflowy
add_subtree https://github.com/makeplane/plane.git v1.5.1 upstream/plane
TWENTY_SHA=b2276f12b68a44cb4a2d326549bc32cd0988bc36
if ! git ls-tree HEAD upstream/twenty | grep -q "$TWENTY_SHA"; then
  [[ ! -e upstream/twenty ]] || { echo "Unexpected upstream/twenty path" >&2; exit 2; }
  if ! grep -q 'submodule "upstream/twenty"' .gitmodules 2>/dev/null; then
    cat >> .gitmodules <<'EOF'

[submodule "upstream/twenty"]
	path = upstream/twenty
	url = https://github.com/twentyhq/twenty.git
EOF
    git add .gitmodules
  fi
  git update-index --add --cacheinfo 160000,"$TWENTY_SHA",upstream/twenty
  git commit -m "chore(upstream): pin Twenty v2.70.0"
fi
