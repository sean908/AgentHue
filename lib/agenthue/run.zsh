#!/usr/bin/env zsh

agenthue_command_exists() {
  command -v "$1" >/dev/null 2>&1
}

agenthue_execute_command() {
  command "$@"
}

agenthue_apply_visual_state() {
  local terminal="$1"
  local key="$2"
  local label="$3"

  case "$terminal" in
    iterm2) agenthue_iterm2_apply "$key" "$label" ;;
    ghostty) agenthue_ghostty_apply "$key" "$label" ;;
    terminal_app) agenthue_terminal_app_apply "$key" "$label" ;;
    *) agenthue_unknown_apply "$key" "$label" ;;
  esac
}

agenthue_restore_visual_state() {
  local terminal="$1"
  local key="$2"
  local state="$3"

  case "$terminal" in
    iterm2) agenthue_iterm2_restore "$key" ;;
    ghostty) agenthue_ghostty_restore "$key" ;;
    terminal_app) agenthue_terminal_app_restore "$state" ;;
    *) agenthue_unknown_restore "$key" ;;
  esac
}

agenthue_capture_visual_state() {
  local terminal="$1"

  case "$terminal" in
    terminal_app) agenthue_terminal_app_capture_state ;;
    *) print -r -- "" ;;
  esac
}

agenthue_run() {
  local requested="${1:-}"
  if [[ -z "$requested" ]]; then
    print -u2 -r -- "agenthue: usage: agenthue run <agent> [args...]"
    return 64
  fi
  shift

  local key
  if ! key="$(agenthue_agent_resolve_key "$requested")"; then
    print -u2 -r -- "agenthue: unknown agent: $requested"
    print -u2 -r -- "agenthue: configured agents: $(agenthue_agent_keys)"
    return 2
  fi

  local profile command label terminal state restore_mode command_status
  profile="$(agenthue_agent_resolve_profile "$key" "$@")"
  command="$(agenthue_agent_command "$key")"
  label="$(agenthue_agent_label "$profile")"
  terminal="$(agenthue_terminal_kind)"
  restore_mode="$(agenthue_agent_restore_mode "$profile")"

  if ! agenthue_command_exists "$command"; then
    print -u2 -r -- "agenthue: real command not found: $command"
    return 127
  fi

  state="$(agenthue_capture_visual_state "$terminal")"

  agenthue_apply_visual_state "$terminal" "$profile" "$label"

  trap 'agenthue_restore_visual_state "$terminal" "$profile" "$state"; trap - INT TERM; return 130' INT TERM
  agenthue_execute_command "$command" "$@"
  command_status=$?
  trap - INT TERM

  if [[ "$restore_mode" == "restore" || "$restore_mode" == "title-only-reset" ]]; then
    agenthue_restore_visual_state "$terminal" "$profile" "$state"
  fi

  return "$command_status"
}
