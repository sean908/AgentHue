# AgentHue

[简体中文](README.zh-CN.md) | English

![AgentHue terminal preview](assets/agenthue-terminal-preview.png)

AgentHue makes terminal windows easier to distinguish when running AI CLI agents such as Codex and Claude Code.

## Usage

```zsh
bin/agenthue run codex
bin/agenthue run claude
bin/agenthue doctor
```

AgentHue does not override the original agent commands. Use aliases if you want shorter commands.

## Installation

AgentHue is a small zsh project. The `bin/agenthue` entry point loads modules from `lib/agenthue`, so do not copy `bin/agenthue` by itself. Keep `bin/` and `lib/` together in the same project directory.

Recommended setup:

```zsh
git clone git@github.com:sean908/AgentHue.git ~/.local/share/agenthue
mkdir -p ~/.local/bin
ln -sf ~/.local/share/agenthue/bin/agenthue ~/.local/bin/agenthue
```

Make sure `~/.local/bin` is in your `PATH`:

```zsh
export PATH="$HOME/.local/bin:$PATH"
```

Add that `PATH` line to `~/.zshrc` if needed.

Verify the installation:

```zsh
agenthue doctor
```

Manual installs are also fine, as long as this layout is preserved:

```text
agenthue/
  bin/agenthue
  lib/agenthue/...
```

## Configuration

Create `~/.config/agenthue/config.zsh` to override defaults:

```zsh
AGENTHUE_AGENT_LABEL[codex]="Codex"
AGENTHUE_AGENT_CHROME_RGB[codex]="0 122 255"
AGENTHUE_AGENT_GHOSTTY_BG[codex]="#10345a"
AGENTHUE_AGENT_TERMINAL_PROFILE[codex]="Codex"
```

## Terminal Support

- iTerm2: changes tab/title-bar color without changing the terminal buffer background.
- Ghostty: uses `macos-titlebar-style = tabs` and OSC 11, so the terminal buffer background changes too. Prefer low-saturation `ghostty_bg` colors.
- Terminal.app: switches to a configured Profile using AppleScript.
- Unknown terminals: title-only fallback.

## Terminal Requirements

### iTerm2

AgentHue uses iTerm2's tab/title chrome color escape sequences. The terminal buffer background is not changed.

Requirements:

- iTerm2 must show a visible tab bar or window title chrome area.
- If there is only one tab, enable iTerm2's setting to show the tab bar even with one tab.

Quick check:

```zsh
printf '\033]6;1;bg;red;brightness;255\a'
printf '\033]6;1;bg;green;brightness;0\a'
printf '\033]6;1;bg;blue;brightness;0\a'
```

Restore:

```zsh
printf '\033]6;1;bg;*;default\a'
```

### Ghostty

Ghostty does not currently provide a title-bar-only color interface for this use case. AgentHue uses OSC 11 background changes, and Ghostty can make the title bar follow the terminal background.

Requirements:

- Add this to the Ghostty config:

```text
macos-titlebar-style = tabs
```

- Use low-saturation `AGENTHUE_AGENT_GHOSTTY_BG` colors to preserve text readability.

### Terminal.app

Terminal.app does not support the same escape-code based tab color control. AgentHue switches the selected tab to a configured Terminal Profile using AppleScript.

Requirements:

- Create Terminal Profiles with names matching the AgentHue config.
- Defaults are `Codex` and `ClaudeCode`.
- Set the desired background color in each Profile.
- Allow macOS Automation permission if prompted when AgentHue controls Terminal.app.

Quick check:

```zsh
osascript -e 'tell application "Terminal" to set current settings of selected tab of front window to settings set "Codex"'
```

Restore to your normal Profile, for example:

```zsh
osascript -e 'tell application "Terminal" to set current settings of selected tab of front window to settings set "Basic"'
```
