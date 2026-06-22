#!/usr/bin/env zsh

agenthue_doctor() {
  local terminal
  terminal="$(agenthue_terminal_kind)"

  print -r -- "AgentHue doctor"
  print -r -- "terminal: $terminal"

  case "$terminal" in
    iterm2)
      print -r -- "capability: chrome-only"
      print -r -- "status: iTerm2 tab/title color escape sequences are supported"
      print -r -- "hint: the color is visible in iTerm2 chrome, so use a visible tab bar or window title area"
      ;;
    ghostty)
      print -r -- "capability: background-tint"
      print -r -- "required: macos-titlebar-style = tabs"
      print -r -- "warning: Ghostty title bar follows terminal background; use low-saturation ghostty_bg values"
      ;;
    terminal_app)
      print -r -- "capability: profile-switch"
      print -r -- "required: create Terminal.app Profiles named by AGENTHUE_AGENT_TERMINAL_PROFILE"
      ;;
    *)
      print -r -- "capability: title-only"
      print -r -- "warning: terminal-specific coloring is not configured for this terminal"
      ;;
  esac
}
