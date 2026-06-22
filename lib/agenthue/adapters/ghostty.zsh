#!/usr/bin/env zsh

agenthue_ghostty_safe_bg() {
  local key="$1"
  if [[ -n "${AGENTHUE_AGENT_GHOSTTY_BG[$key]-}" ]]; then
    print -r -- "${AGENTHUE_AGENT_GHOSTTY_BG[$key]}"
    return 0
  fi

  case "$key" in
    codex*) print -r -- "#10345a" ;;
    claude*) print -r -- "#3b2614" ;;
    opencode*) print -r -- "#14382d" ;;
    hermes*) print -r -- "#2d2147" ;;
    *) print -r -- "${AGENTHUE_NORMAL_BG_HEX:-#1e1e1e}" ;;
  esac
}

agenthue_ghostty_apply() {
  local key="$1"
  local label="$2"
  local bg
  bg="$(agenthue_ghostty_safe_bg "$key")"

  printf '\033]11;%s\033\\' "$bg"
  printf '\033]0;%s\a' "$label"
}

agenthue_ghostty_restore() {
  printf '\033]11;%s\033\\' "${AGENTHUE_NORMAL_BG_HEX:-#1e1e1e}"
  printf '\033]0;%s\a' "$(basename "${SHELL:-zsh}")"
}
