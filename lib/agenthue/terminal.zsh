#!/usr/bin/env zsh

agenthue_terminal_kind() {
  case "${TERM_PROGRAM:-}" in
    iTerm.app) print -r -- "iterm2" ;;
    ghostty) print -r -- "ghostty" ;;
    Apple_Terminal) print -r -- "terminal_app" ;;
    *) print -r -- "unknown" ;;
  esac
}
