#!/usr/bin/env zsh

agenthue_agent_keys() {
  print -r -- "${(k)AGENTHUE_AGENT_LABEL}"
}

agenthue_agent_resolve_key() {
  local requested="$1"
  local key alias

  if [[ -n "${AGENTHUE_AGENT_LABEL[$requested]-}" ]]; then
    print -r -- "$requested"
    return 0
  fi

  for key in ${(k)AGENTHUE_AGENT_ALIASES}; do
    for alias in ${(z)AGENTHUE_AGENT_ALIASES[$key]}; do
      if [[ "$alias" == "$requested" ]]; then
        print -r -- "$key"
        return 0
      fi
    done
  done

  return 1
}

agenthue_agent_resolve_profile() {
  local key="$1"
  shift
  local fn="agenthue_profile_for_${key}"
  local profile=""

  if (( $+functions[$fn] )); then
    profile="$($fn "$@")"
    if [[ -n "$profile" && -n "${AGENTHUE_AGENT_LABEL[$profile]-}" ]]; then
      print -r -- "$profile"
      return 0
    fi
  fi

  print -r -- "$key"
}

agenthue_agent_command() {
  local key="$1"
  print -r -- "${AGENTHUE_AGENT_COMMAND[$key]:-$key}"
}

agenthue_agent_label() {
  local key="$1"
  print -r -- "${AGENTHUE_AGENT_LABEL[$key]:-$key}"
}

agenthue_agent_restore_mode() {
  local key="$1"
  print -r -- "${AGENTHUE_AGENT_RESTORE_MODE[$key]:-$AGENTHUE_DEFAULT_RESTORE_MODE}"
}
