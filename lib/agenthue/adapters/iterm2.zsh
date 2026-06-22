#!/usr/bin/env zsh

agenthue_iterm2_apply() {
  local key="$1"
  local label="$2"
  local rgb=(${=AGENTHUE_AGENT_CHROME_RGB[$key]})
  local r="${rgb[1]:-0}" g="${rgb[2]:-122}" b="${rgb[3]:-255}"

  printf '\033]6;1;bg;red;brightness;%d\a' "$r"
  printf '\033]6;1;bg;green;brightness;%d\a' "$g"
  printf '\033]6;1;bg;blue;brightness;%d\a' "$b"
  printf '\033]0;%s\a' "$label"
}

agenthue_iterm2_restore() {
  printf '\033]6;1;bg;*;default\a'
  printf '\033]0;%s\a' "$(basename "${SHELL:-zsh}")"
}
