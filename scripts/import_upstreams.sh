#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"
[[ -z "$(git status --porcelain)" ]] || { echo "Worktree must be clean before import." >&2; exit 2; }
command -v curl >/dev/null
command -v tar >/dev/null

download_snapshot() {
  local owner="$1" repo="$2" commit="$3" destination="$4"
  if git ls-tree HEAD "$destination" | grep -q .; then
    echo "[skip] $destination is already tracked"
    return
  fi
  mkdir -p "$destination"
  local archive
  archive="$(mktemp)"
  echo "Downloading $owner/$repo at $commit"
  curl --location --fail --retry 4 --retry-delay 3     "https://github.com/$owner/$repo/archive/$commit.tar.gz"     --output "$archive"
  tar -xzf "$archive" --strip-components=1 -C "$destination"
  rm -f "$archive"
  test -n "$(find "$destination" -mindepth 1 -maxdepth 1 -print -quit)"
  git add "$destination"
}

download_snapshot immich-app immich b6b4b80df113656bfa4872cab31c7319e89438a9 upstream/immich
download_snapshot AppFlowy-IO AppFlowy 8fcee27d9bd93aad4ee0191d5d8d915d6a9a4e93 upstream/appflowy
download_snapshot makeplane plane cefbcbce836f3b7519d09dd147baa125647d9a86 upstream/plane

TWENTY_SHA=b2276f12b68a44cb4a2d326549bc32cd0988bc36
if ! git ls-tree HEAD upstream/twenty | grep -q "$TWENTY_SHA"; then
  if [[ -e upstream/twenty ]]; then
    echo "upstream/twenty exists but is not the expected gitlink." >&2
    exit 2
  fi
  mkdir -p upstream
  if ! grep -q 'submodule "upstream/twenty"' .gitmodules 2>/dev/null; then
    cat >> .gitmodules <<'EOF'

[submodule "upstream/twenty"]
	path = upstream/twenty
	url = https://github.com/twentyhq/twenty.git
EOF
    git add .gitmodules
  fi
  git update-index --add --cacheinfo 160000,"$TWENTY_SHA",upstream/twenty
fi

if git diff --cached --quiet; then
  echo "All pinned upstreams are already present; no changes to commit."
  exit 0
fi
git commit -m "chore(upstream): import pinned source snapshots and pin Twenty"
echo "Source snapshots and the Twenty gitlink are committed."
