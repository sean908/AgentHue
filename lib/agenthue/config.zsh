#!/usr/bin/env zsh

agenthue_config_defaults() {
  typeset -gA AGENTHUE_AGENT_LABEL
  typeset -gA AGENTHUE_AGENT_COMMAND
  typeset -gA AGENTHUE_AGENT_ALIASES
  typeset -gA AGENTHUE_AGENT_CHROME_RGB
  typeset -gA AGENTHUE_AGENT_GHOSTTY_BG
  typeset -gA AGENTHUE_AGENT_TERMINAL_PROFILE
  typeset -gA AGENTHUE_AGENT_RESTORE_MODE

  typeset -g AGENTHUE_NORMAL_BG_HEX="#1e1e1e"
  typeset -g AGENTHUE_DEFAULT_RESTORE_MODE="restore"

  AGENTHUE_AGENT_LABEL[codex]="Codex"
  AGENTHUE_AGENT_COMMAND[codex]="codex"
  AGENTHUE_AGENT_ALIASES[codex]="codex codex-nightly"
  AGENTHUE_AGENT_CHROME_RGB[codex]="0 122 255"
  AGENTHUE_AGENT_GHOSTTY_BG[codex]="#10345a"
  AGENTHUE_AGENT_TERMINAL_PROFILE[codex]="Codex"
  AGENTHUE_AGENT_RESTORE_MODE[codex]="restore"

  AGENTHUE_AGENT_LABEL[claude]="Claude Code"
  AGENTHUE_AGENT_COMMAND[claude]="claude"
  AGENTHUE_AGENT_ALIASES[claude]="claude claude-code"
  AGENTHUE_AGENT_CHROME_RGB[claude]="230 110 0"
  AGENTHUE_AGENT_GHOSTTY_BG[claude]="#3b2614"
  AGENTHUE_AGENT_TERMINAL_PROFILE[claude]="ClaudeCode"
  AGENTHUE_AGENT_RESTORE_MODE[claude]="restore"

  AGENTHUE_AGENT_LABEL[opencode]="OpenCode"
  AGENTHUE_AGENT_COMMAND[opencode]="opencode"
  AGENTHUE_AGENT_ALIASES[opencode]="opencode"
  AGENTHUE_AGENT_CHROME_RGB[opencode]="30 180 120"
  AGENTHUE_AGENT_GHOSTTY_BG[opencode]="#14382d"
  AGENTHUE_AGENT_TERMINAL_PROFILE[opencode]="OpenCode"
  AGENTHUE_AGENT_RESTORE_MODE[opencode]="restore"

  AGENTHUE_AGENT_LABEL[hermes]="Hermes"
  AGENTHUE_AGENT_COMMAND[hermes]="hermes"
  AGENTHUE_AGENT_ALIASES[hermes]="hermes"
  AGENTHUE_AGENT_CHROME_RGB[hermes]="170 95 255"
  AGENTHUE_AGENT_GHOSTTY_BG[hermes]="#2d2147"
  AGENTHUE_AGENT_TERMINAL_PROFILE[hermes]="Hermes"
  AGENTHUE_AGENT_RESTORE_MODE[hermes]="restore"
}

agenthue_config_load() {
  agenthue_config_defaults

  local config_path="${AGENTHUE_CONFIG:-$HOME/.config/agenthue/config.zsh}"
  if [[ -f "$config_path" ]]; then
    source "$config_path"
  fi
}
