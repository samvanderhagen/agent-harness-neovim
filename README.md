# agent-harness-neovim

A [Claude Code](https://docs.claude.com/en/docs/claude-code) harness for Neovim, built on
[coder/claudecode.nvim](https://github.com/coder/claudecode.nvim).

Claude runs in a split next to your code and connects to Neovim as its IDE:

- it sees the file you have open and your current visual selection;
- you can push files, selections and explorer entries into its context;
- every edit it proposes opens as a native Neovim diff that you accept or reject.

## Requirements

- Neovim 0.10+ (tested on 0.12)
- [lazy.nvim](https://github.com/folke/lazy.nvim) and [snacks.nvim](https://github.com/folke/snacks.nvim)
- The `claude` CLI on your `PATH`

## Install

Copy `lua/plugins/claude.lua` into your config's `lua/plugins/` folder (any folder lazy.nvim imports).

With **LazyVim** you can instead enable the `ai.claudecode` extra and keep this file as an
override; the spec is the same and the settings merge.

Restart Neovim and run `:Lazy sync`.

## Keys

| Key | Action |
|---|---|
| `<leader>ac` | Toggle Claude |
| `<leader>af` / `<C-,>` | Focus Claude (`<C-,>` also works from inside the terminal) |
| `<leader>ar` / `<leader>aC` | Resume / continue a session |
| `<leader>ab` | Add current buffer to context |
| `<leader>as` | Visual: send selection · in snacks explorer / oil / neo-tree / nvim-tree / mini.files: add file |
| `<leader>aa` / `<leader>ad` | Accept / deny diff (or `:w` / `:q` in the diff) |
| `<leader>aq` | Close all diffs |
| `<leader>am` | Select model |
| `<leader>aS` | Connection status |

Running `claude` in another terminal? Type `/ide` there to attach it to the open Neovim.

`<C-,>` needs a terminal with the kitty keyboard protocol (kitty, WezTerm, Ghostty, foot);
use `<leader>af` elsewhere.

## Settings

| Option | Value | Why |
|---|---|---|
| `git_repo_cwd` | `true` | Claude starts at the repo root, not the buffer's folder |
| `terminal.split_width_percentage` | `0.40` | Room to read Claude's output |
| `diff_opts.layout` | `vertical` | Side-by-side review |
| `diff_opts.keep_terminal_focus` | `false` | Focus jumps to the diff to review it |

See the [claudecode.nvim README](https://github.com/coder/claudecode.nvim) for every option.

## License

MIT
