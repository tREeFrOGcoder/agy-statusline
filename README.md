# agy-statusline

A zero-dependency status line HUD for **Google Antigravity CLI (`agy`)** on macOS and Linux that displays **Context Window usage**, **5-Hour rolling quota + reset timer**, and **Weekly rolling quota + reset timer** side-by-side.

## Preview

**Standard terminal (2-line HUD):**
```text
[Gemini Carbon (High)] │ my-project git:(main*) │ mode:plan
Ctx ███░░░░░ 42% (423k/1.0M) │ 5h ███████░ 82% left (2h12m) │ Weekly █████░░░ 65% left (4d2h)
```

**Third-party model (auto-switches to `3p-*` quota pool):**
```text
[Claude Opus 4.6 (xhigh)] │ my-project
Ctx ███████░ 88% (175k/200k) │ 5h(3P) █░░░░░░░ 14% left (1h30m) │ Weekly(3P) ████░░░░ 48% left (2d7h)
```

**Narrow split pane / OpenCove / tmux tile (`width <= 65`):**
```text
[Gemini Carbon (High)] │ my-project git:(feature/long-branch...
Ctx █░░░░ 18% │ 5h ████░ 82% (2h12m) │ Wk ███░░ 65% (4d2h)
```

## Features

- **Context + 5h + Weekly all at once**: Antigravity CLI's built-in status line only displays one tightest quota bucket; `agy-statusline` always renders **Context %**, **5h limit**, and **Weekly limit** with reset countdowns.
- **Model-aware quota switching**: Automatically picks `gemini-5h` / `gemini-weekly` for Gemini models and `3p-5h` / `3p-weekly` for third-party models (Claude, GPT, etc.).
- **Adaptive terminal width**: Dynamically compacts progress bars and labels based on `terminal_width` so split panes (OpenCove, tmux, iTerm2) never clip `5h` or `Weekly`.
- **Anti-flicker quota cache**: Caches the latest non-empty quota payload locally for 10 minutes in `/tmp` so brand-new sessions render immediately without flashing `--`.
- **Cross-platform macOS & Linux**: Zero npm dependencies; portable `/bin/sh` + Node launcher automatically discovers `$HOME/.local/bin/node`, `/opt/homebrew/bin/node`, `/usr/local/bin/node`, or `/usr/bin/node` even inside non-login `sh -c` environments (Node 12+).

## Quick Install

### One-liner (`curl`)
```sh
mkdir -p ~/.local/bin && \
  curl -fsSL https://raw.githubusercontent.com/tREeFrOGcoder/agy-statusline/main/agy-statusline -o ~/.local/bin/agy-statusline && \
  chmod 755 ~/.local/bin/agy-statusline
```

Or run the installer script:
```sh
curl -fsSL https://raw.githubusercontent.com/tREeFrOGcoder/agy-statusline/main/install.sh | sh
```

### From Git
```sh
git clone https://github.com/tREeFrOGcoder/agy-statusline.git
cd agy-statusline
./install.sh
```

## Activation in Antigravity CLI (`agy`)

Run once inside any `agy` prompt to register globally in `~/.gemini/antigravity-cli/settings.json`:

```text
/statusline ~/.local/bin/agy-statusline
```

### Layout Modes

- **Default (2-line HUD)**: Model, directory, VCS branch/dirty flag, cycle mode on Line 1; Context, 5h, Weekly on Line 2.
- **Metrics only (1 line)**: Pair with `"stack_with_default": true` in `~/.gemini/antigravity-cli/settings.json` to stack below `agy`'s built-in status line:
  ```text
  /statusline ~/.local/bin/agy-statusline --metrics-only
  ```
- **Single line (auto-wraps to 2 lines if narrow)**:
  ```text
  /statusline ~/.local/bin/agy-statusline --single-line
  ```

### Revert to Default
```text
/statusline delete
```

---

## 中文快速上手

1. **安装脚本**（macOS / Linux 通用，零依赖）：
   ```sh
   mkdir -p ~/.local/bin && \
     curl -fsSL https://raw.githubusercontent.com/tREeFrOGcoder/agy-statusline/main/agy-statusline -o ~/.local/bin/agy-statusline && \
     chmod 755 ~/.local/bin/agy-statusline
   ```
2. **在任意 `agy` 会话输入框中执行一次即可全局生效**：
   ```text
   /statusline ~/.local/bin/agy-statusline
   ```
3. 如需恢复默认状态栏，执行 `/statusline delete`。

## License

MIT
