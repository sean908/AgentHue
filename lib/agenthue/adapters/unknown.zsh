#!/usr/bin/env zsh

agenthue_unknown_apply() {
  local key="$1"
  local label="$2"
  printf '\033]0;%s\a' "$label"
}

agenthue_unknown_restore() {
  printf '\033]0;%s\a' "$(basename "${SHELL:-zsh}")"
}
