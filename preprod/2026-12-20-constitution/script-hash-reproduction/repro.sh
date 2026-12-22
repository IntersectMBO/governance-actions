#!/usr/bin/env bash
# Reproduce the Guardrails Script hash from IntersectMBO/plutus at a fixed commit,
# following cardano-constitution/README.md ("Building the script").
set -euo pipefail
COMMIT=3aa9fa516d6a741bd9cf4eb286120101e9780160
WORK="$HOME/guardrails-repro"
mkdir -p "$WORK"
cd "$WORK"
echo "== $(date -u +%FT%TZ) start"

if [ ! -e "$HOME/.nix-profile/etc/profile.d/nix.sh" ]; then
  echo "== installing Nix (single user, no daemon)"
  curl -sSfL https://nixos.org/nix/install -o nix-install.sh
  sh nix-install.sh --no-daemon --yes
fi
. "$HOME/.nix-profile/etc/profile.d/nix.sh"
mkdir -p "$HOME/.config/nix"
cat > "$HOME/.config/nix/nix.conf" <<'EOF'
experimental-features = nix-command flakes
accept-flake-config = true
max-jobs = auto
EOF
nix --version

if [ ! -d plutus/.git ]; then
  echo "== cloning plutus"
  git init -q plutus
  git -C plutus remote add origin https://github.com/IntersectMBO/plutus.git
fi
cd plutus
git fetch -q --depth 1 origin "$COMMIT"
git checkout -q --detach FETCH_HEAD
echo "== at commit $(git rev-parse HEAD)"
test "$(git rev-parse HEAD)" = "$COMMIT"
git status --short | head

echo "== $(date -u +%FT%TZ) entering nix shell .#ghc96 and building"
nix develop .#ghc96 --command bash -c '
  set -euo pipefail
  echo "ghc: $(ghc --numeric-version)  cabal: $(cabal --numeric-version)"
  cabal update
  cabal run cardano-constitution:exe:create-json-envelope -- ../guardrails.plutus
  echo "== envelope written"
  ls -l ../guardrails.plutus
  sha256sum ../guardrails.plutus
  if command -v cardano-cli >/dev/null 2>&1; then
    echo "cardano-cli script hash: $(cardano-cli hash script --script-file ../guardrails.plutus)"
  else
    echo "cardano-cli not in the nix shell"
  fi
'
echo "== $(date -u +%FT%TZ) DONE"
