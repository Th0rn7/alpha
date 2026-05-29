#!/usr/bin/env bash
# Публикация beta-175 в GitHub Releases (Th0rn7/alpha).
#   export GITHUB_TOKEN=ghp_...   # classic token, scope repo
set -euo pipefail

: "${GITHUB_TOKEN:?export GITHUB_TOKEN=ghp_...}"

REPO="Th0rn7/alpha"
ROOT="$(cd "$(dirname "$0")" && pwd)"
VER="beta-175"
SHA="03cdcdb6f292b9b2dc14314cfabba54c11fe38006d6fc33beb3c1465adfdbbb8"
BIN="$ROOT/alpha-miner-$VER"

[[ -f "$BIN" ]] || { echo "missing $BIN"; exit 1; }
actual=$(sha256sum "$BIN" | awk '{print $1}')
[[ "$actual" == "$SHA" ]] || { echo "SHA mismatch: $actual != $SHA"; exit 1; }

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
echo "$SHA  alpha-miner-$VER" > "$tmpdir/SHA256SUMS"
cp -a "$BIN" "$tmpdir/alpha-miner-$VER"

echo "$GITHUB_TOKEN" | gh auth login --with-token
cd "$ROOT"
git add README.md alpha-miner-beta-175 SHA256SUMS 2>/dev/null || true
git add README.md alpha-miner-beta-175 || true
if ! git diff --cached --quiet 2>/dev/null; then
  git commit -m "Add alpha-miner-beta-175 release binary and README" || true
fi
git push "https://${GITHUB_TOKEN}@github.com/Th0rn7/alpha.git" main

if gh release view "$VER" --repo "$REPO" &>/dev/null; then
  gh release upload "$VER" --repo "$REPO" --clobber \
    "$tmpdir/alpha-miner-$VER" "$tmpdir/SHA256SUMS"
else
  gh release create "$VER" --repo "$REPO" --title "alpha-miner-$VER" \
    --notes "Linux x86_64, devfee-off (je→jmp). SHA256 in SHA256SUMS." \
    "$tmpdir/alpha-miner-$VER" "$tmpdir/SHA256SUMS"
fi

gh auth logout -h github.com -y 2>/dev/null || true
echo "Done: https://github.com/Th0rn7/alpha/releases/tag/$VER"
