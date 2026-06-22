# AgentHue

简体中文 | [English](README.md)

![AgentHue 终端预览图](assets/agenthue-terminal-preview.png)

AgentHue 用于在运行 Codex、Claude Code 等 AI CLI Agent 时，让终端窗口更容易区分。

## 使用方式

```zsh
bin/agenthue run codex
bin/agenthue run claude
bin/agenthue doctor
```

AgentHue 不会覆盖原始 agent 命令。如果需要更短的命令，可以自行配置 alias。

## 安装

AgentHue 是一个小型 zsh 项目。`bin/agenthue` 入口会加载 `lib/agenthue` 里的模块，所以不要只复制 `bin/agenthue` 这一个文件。需要让 `bin/` 和 `lib/` 保持在同一个项目目录下。

推荐安装方式：

```zsh
git clone git@github.com:sean908/AgentHue.git ~/.local/share/agenthue
mkdir -p ~/.local/bin
ln -sf ~/.local/share/agenthue/bin/agenthue ~/.local/bin/agenthue
```

确认 `~/.local/bin` 在你的 `PATH` 中：

```zsh
export PATH="$HOME/.local/bin:$PATH"
```

如果需要，把这行 `PATH` 配置加入 `~/.zshrc`。

验证安装：

```zsh
agenthue doctor
```

也可以手动放置文件，只要保留下面的目录结构：

```text
agenthue/
  bin/agenthue
  lib/agenthue/...
```

## 配置

创建 `~/.config/agenthue/config.zsh` 来覆盖默认配置：

```zsh
AGENTHUE_AGENT_LABEL[codex]="Codex"
AGENTHUE_AGENT_CHROME_RGB[codex]="0 122 255"
AGENTHUE_AGENT_GHOSTTY_BG[codex]="#10345a"
AGENTHUE_AGENT_TERMINAL_PROFILE[codex]="Codex"
```

## 终端支持情况

- iTerm2：修改 tab / 标题栏颜色，不修改终端正文背景。
- Ghostty：使用 `macos-titlebar-style = tabs` 和 OSC 11，因此终端正文背景也会一起改变。建议使用低饱和度的 `ghostty_bg` 颜色。
- Terminal.app：通过 AppleScript 切换到已配置的 Profile。
- 未识别终端：只修改窗口标题。

## 终端工作前提

### iTerm2

AgentHue 使用 iTerm2 的 tab / 标题栏颜色 escape sequence。终端正文背景不会被改变。

要求：

- iTerm2 必须显示可见的 tab bar 或窗口标题栏区域。
- 如果只有一个 tab，需要在 iTerm2 设置中启用“只有一个 tab 时也显示 tab bar”相关选项。

快速验证：

```zsh
printf '\033]6;1;bg;red;brightness;255\a'
printf '\033]6;1;bg;green;brightness;0\a'
printf '\033]6;1;bg;blue;brightness;0\a'
```

恢复：

```zsh
printf '\033]6;1;bg;*;default\a'
```

### Ghostty

Ghostty 目前不提供适合此用途的“只修改标题栏颜色”接口。AgentHue 使用 OSC 11 修改背景色，并让 Ghostty 的标题栏跟随终端背景。

要求：

- 在 Ghostty 配置中加入：

```text
macos-titlebar-style = tabs
```

- 使用低饱和度的 `AGENTHUE_AGENT_GHOSTTY_BG` 颜色，以保持文字可读性。

### Terminal.app

Terminal.app 不支持和 iTerm2 相同的基于 escape code 的 tab 颜色控制。AgentHue 会使用 AppleScript，把当前选中的 tab 切换到指定的 Terminal Profile。

要求：

- 创建和 AgentHue 配置名称匹配的 Terminal Profile。
- 默认 Profile 名称是 `Codex` 和 `ClaudeCode`。
- 在每个 Profile 中设置想要的背景色。
- 如果 macOS 弹出 Automation 权限请求，需要允许 AgentHue 控制 Terminal.app。

快速验证：

```zsh
osascript -e 'tell application "Terminal" to set current settings of selected tab of front window to settings set "Codex"'
```

恢复到你的常用 Profile，例如：

```zsh
osascript -e 'tell application "Terminal" to set current settings of selected tab of front window to settings set "Basic"'
```
