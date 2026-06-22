#!/usr/bin/env zsh

agenthue_osascript() {
  osascript "$@"
}

agenthue_terminal_app_capture_state() {
  agenthue_osascript -e 'tell application "Terminal" to get name of current settings of selected tab of front window' 2>/dev/null
}

agenthue_terminal_app_apply() {
  local key="$1"
  local label="$2"
  local profile="${AGENTHUE_AGENT_TERMINAL_PROFILE[$key]:-$label}"
  local error_output

  if ! error_output="$(agenthue_osascript -e "tell application \"Terminal\" to set current settings of selected tab of front window to settings set \"${profile}\"" 2>&1 >/dev/null)"; then
    print -u2 -r -- "agenthue: Terminal.app profile switch failed for ${profile}"
    if [[ -n "$error_output" ]]; then
      print -u2 -r -- "$error_output"
    fi
  fi
  printf '\033]0;%s\a' "$label"
}

agenthue_terminal_app_restore() {
  local original_settings="$1"
  local error_output
  if [[ -n "$original_settings" ]]; then
    if ! error_output="$(agenthue_osascript -e "tell application \"Terminal\" to set current settings of selected tab of front window to settings set \"${original_settings}\"" 2>&1 >/dev/null)"; then
      print -u2 -r -- "agenthue: Terminal.app profile restore failed for ${original_settings}"
      if [[ -n "$error_output" ]]; then
        print -u2 -r -- "$error_output"
      fi
    fi
  fi
  printf '\033]0;%s\a' "$(basename "${SHELL:-zsh}")"
}
