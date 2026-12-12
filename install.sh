#!/usr/bin/env bash

set -euo pipefail

REPO_RAW_URL="https://raw.githubusercontent.com/karailker/llm-coding-guardrails/main"

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[0;33m'
RED='\033[0;31m'
NC='\033[0m'

INSTALL_SCOPE="local"
BRIDGE_CLAUDE=0
BRIDGE_CODEX=0
yes_mode=0
interactive_mode=1

show_banner() {
  echo -e "${BLUE}🛡️ LLM Coding Guardrails Installer${NC}"
  echo -e "Single canonical AGENTS.md — caution, security, and simplicity.\n"
}

show_help() {
  show_banner
  echo "Usage: ./install.sh [OPTIONS]"
  echo ""
  echo "Options:"
  echo "  --local       Install AGENTS.md in current directory (default)"
  echo "  --global      Install AGENTS.md in home directory (~/AGENTS.md)"
  echo "  --claude      Also install as CLAUDE.md (or ~/.claude/CLAUDE.md with --global)"
  echo "  --codex       Also install to ~/.codex/AGENTS.md (with --global)"
  echo "  -y, --yes     Non-interactive mode using selected/default options"
  echo "  -h, --help    Show this help message"
}

detect_downloader() {
  if command -v curl >/dev/null 2>&1; then
    echo "curl"
  elif command -v wget >/dev/null 2>&1; then
    echo "wget"
  else
    echo -e "${RED}Error: Neither curl nor wget is installed.${NC}" >&2
    exit 1
  fi
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --local)
      INSTALL_SCOPE="local"
      shift
      ;;
    --global)
      INSTALL_SCOPE="global"
      shift
      ;;
    --claude)
      BRIDGE_CLAUDE=1
      shift
      ;;
    --codex)
      BRIDGE_CODEX=1
      shift
      ;;
    -y|--yes)
      yes_mode=1
      interactive_mode=0
      shift
      ;;
    -h|--help)
      show_help
      exit 0
      ;;
    *)
      echo -e "${RED}Unknown argument: $1${NC}" >&2
      exit 1
      ;;
  esac
done

if [ ! -t 0 ]; then
  yes_mode=1
  interactive_mode=0
fi

interactive_selection() {
  clear
  show_banner
  echo -e "${YELLOW}=== Step 1: Installation Scope ===${NC}"
  echo "  1) Local  (./AGENTS.md — current project, default)"
  echo "  2) Global (~/AGENTS.md — user-wide)"
  echo ""
  while true; do
    read -r -p "Select scope [1 or 2, default 1]: " scope_choice
    scope_choice="${scope_choice:-1}"
    case "$scope_choice" in
      1) INSTALL_SCOPE="local"; break ;;
      2) INSTALL_SCOPE="global"; break ;;
      *) echo -e "${RED}Invalid choice. Enter 1 or 2.${NC}" ;;
    esac
  done

  echo ""
  echo -e "${YELLOW}=== Step 2: Optional Tool Bridges ===${NC}"
  echo "Modern tools (Cursor, Copilot, Codex, Windsurf, Claude Code) read AGENTS.md natively."
  read -r -p "Also write CLAUDE.md bridge? [y/N]: " claude_ans
  [[ "$claude_ans" =~ ^[yY]$ ]] && BRIDGE_CLAUDE=1

  if [ "$INSTALL_SCOPE" = "global" ]; then
    read -r -p "Also write ~/.codex/AGENTS.md? [y/N]: " codex_ans
    [[ "$codex_ans" =~ ^[yY]$ ]] && BRIDGE_CODEX=1
  fi
}

if [ "$interactive_mode" -eq 1 ]; then
  interactive_selection
fi

DOWNLOADER=$(detect_downloader)
TMP_FILE=$(mktemp)
trap 'rm -f "$TMP_FILE"' EXIT

echo -e "\n${BLUE}⏳ Fetching AGENTS.md [${INSTALL_SCOPE^^}]...${NC}"
if [ "$DOWNLOADER" = "curl" ]; then
  curl -fsSL "$REPO_RAW_URL/AGENTS.md" -o "$TMP_FILE"
else
  wget -qO "$TMP_FILE" "$REPO_RAW_URL/AGENTS.md"
fi

install_target() {
  local dest="$1"
  mkdir -p "$(dirname "$dest")"
  cp "$TMP_FILE" "$dest"
  echo -e "  📥 Installed: ${GREEN}$dest${NC}"
}

if [ "$INSTALL_SCOPE" = "global" ]; then
  install_target "$HOME/AGENTS.md"
  [ $BRIDGE_CLAUDE -eq 1 ] && install_target "$HOME/.claude/CLAUDE.md"
  [ $BRIDGE_CODEX -eq 1 ] && install_target "$HOME/.codex/AGENTS.md"
else
  install_target "./AGENTS.md"
  [ $BRIDGE_CLAUDE -eq 1 ] && install_target "./CLAUDE.md"
fi

echo -e "\n${GREEN}✨ LLM Coding Guardrails installed!${NC}"
if [ "$INSTALL_SCOPE" = "local" ]; then
  echo -e "Most AI coding tools (Claude Code, Cursor, Copilot, Codex, Windsurf) auto-load ./AGENTS.md."
else
  echo -e "Global AGENTS.md placed at ~/AGENTS.md."
fi
