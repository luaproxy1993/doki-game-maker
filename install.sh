#!/usr/bin/env bash
# Install doki-game-maker and the bundled pipeline skills beside it.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
FORCE=0
ALL=0
DEST=""
CHILDREN=(world-bible world-bible-pack rpg-campaign-maker mesh-rpg-craft world-ship-qa)

usage() {
  cat <<'EOF'
Usage: install.sh [OPTIONS]

Options:
  --dir PATH      Install the umbrella here
                  (default: ~/.grok/skills/doki-game-maker)
  --all-agents    Also install umbrella + children under
                  ~/.claude/skills, ~/.cursor/skills,
                  ~/.codex/skills, ~/.agents/skills
  --force         Overwrite existing targets
  -h, --help

Each child in skills/<name>/ is also installed at
$(dirname DEST)/<name>. Existing targets are skipped
unless --force is set.

  npx skills add luaproxy1993/doki-game-maker -y
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --dir) DEST="${2:?}"; shift 2 ;;
    --all-agents) ALL=1; shift ;;
    --force) FORCE=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

expand_tilde() {
  local target="$1"
  case "$target" in
    "~/"*) target="$HOME/${target#~/}" ;;
  esac
  printf '%s' "$target"
}

install_tree() {
  local src="$1"
  local target="$2"
  target="$(expand_tilde "$target")"
  mkdir -p "$(dirname "$target")"
  if [ -e "$target" ] && [ "$FORCE" -ne 1 ]; then
    echo "skip existing $target  use --force to overwrite"
    return 0
  fi
  rm -rf "$target"
  mkdir -p "$target"
  rsync -a \
    --exclude dist \
    --exclude .git \
    --exclude .DS_Store \
    --exclude '.staging-*' \
    --exclude __pycache__ \
    --exclude .env \
    --exclude director.env \
    "$src/" "$target/"
  if [ -f "$target/install.sh" ]; then
    chmod +x "$target/install.sh"
  fi
  if [ -d "$target/scripts" ]; then
    chmod +x "$target/scripts/"*.sh 2>/dev/null || true
  fi
  echo "installed -> $target"
}

install_bundle() {
  local dest="$1"
  local parent name
  dest="$(expand_tilde "$dest")"
  parent="$(dirname "$dest")"
  install_tree "$SCRIPT_DIR" "$dest"
  for name in "${CHILDREN[@]}"; do
    if [ ! -f "$SCRIPT_DIR/skills/$name/SKILL.md" ]; then
      echo "missing bundled skill: skills/$name" >&2
      exit 1
    fi
    install_tree "$SCRIPT_DIR/skills/$name" "$parent/$name"
  done
}

if [ -n "$DEST" ]; then
  install_bundle "$DEST"
else
  install_bundle "$HOME/.grok/skills/doki-game-maker"
fi

if [ "$ALL" -eq 1 ]; then
  install_bundle "$HOME/.claude/skills/doki-game-maker"
  install_bundle "$HOME/.cursor/skills/doki-game-maker"
  install_bundle "$HOME/.codex/skills/doki-game-maker"
  install_bundle "$HOME/.agents/skills/doki-game-maker"
fi

VERSION="$(tr -d '[:space:]' < "$SCRIPT_DIR/VERSION" 2>/dev/null || echo unknown)"
echo ""
echo "doki-game-maker v${VERSION}"
echo "Slash:"
echo "  /world-bible          (same skill: /core-rule-book)"
echo "  /world-bible-pack"
echo "  /rpg-campaign-maker"
echo "  /mesh-rpg-craft"
echo "  /doki-game-maker"
echo "  /world-ship-qa"
echo "Offline copies: <umbrella>/skills/<name>/SKILL.md"
