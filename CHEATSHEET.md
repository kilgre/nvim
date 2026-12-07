# Neovim Cheatsheet

Leader key is `<Space>`. Press `<Space>` and pause; which-key will show the rest of the `<leader>` options.

---

## Modes and quick escape

| Key | Action |
| --- | --- |
| `jk`, `jj`, `kk` (insert) | Escape to normal mode (`jj` also moves down a line, `kk` up) |
| `JK`, `JJ`, `KK` (insert) | Same as above, for capitals |
| `<C-c>` (insert) | Escape to normal mode |

---

## Movement and navigation

| Key | Action |
| --- | --- |
| `Q` | Jump to first non-blank character in the line |
| `n` / `N` | Next / previous search match, centred on screen |
| `gd` | Go to definition (LSP, via Telescope picker when available) |
| `gD` | Go to declaration (LSP) |
| `gr` | Show references (LSP, Telescope) |
| `gI` | Show implementations (LSP, Telescope) |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Move between splits / panes (herdr or tmux/zellij navigator) |

---

## Editing

| Key | Mode | Action |
| --- | --- | --- |
| `J` | visual | Move selected lines down (re-indents) |
| `K` | visual | Move selected lines up (re-indents) |
| `<leader>p` | visual | Paste without overwriting the unnamed register |
| `<leader>y` | normal / visual | Yank to system clipboard |
| `<leader>Y` | normal | Yank line to system clipboard |
| `<leader>s` | normal | Start a whole-file replace for the word under cursor (`:%s/\<word\>/word/gI`, cursor lands at the end of the replacement so you type the new word and press Enter) |
| `<leader>bg` | normal | Toggle between `catppuccin-frappe` and `catppuccin-latte` |

Standard Vim editing still applies: `ciw`, `ci"`, `dap`, `>>`, `==`, `gcc` and so on.

Indentation: 4 spaces by default. Java buffers use 2 spaces, as do TypeScript buffers (set in `ftplugin/`).

---

## Language server (LSP) and diagnostics

Active servers: `ts_ls`, `pyright`, `ruby_lsp`, `sorbet`, `jdtls` (Java, via `ftplugin/java.lua`), and `buf_ls` (protobuf).

| Key | Action |
| --- | --- |
| `K` | Hover documentation for symbol under cursor |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action (quick fixes, refactors, organize imports) |
| `<leader>D` | Go to type definition |
| `<leader>ds` | Document symbols (current file) |
| `<leader>ws` | Workspace symbols (whole project) |
| `<leader>e` | Show diagnostic float for the line under cursor |
| `<C-Space>` (insert) | Manually request completions (buf_ls buffers) |
| `]d` / `[d` | Next / previous diagnostic (Neovim default) |
| `]D` / `[D` | Last / first diagnostic in buffer (Neovim default) |
| `<C-w>d` | Diagnostic float at cursor (Neovim default) |

Neovim defaults also in place for LSP buffers: `grn` (rename), `gra` (code action), `grr` (references), `gO` (document symbols), `grt` (type definition).

Completion: `<C-n>` / `<C-p>` to move, `<C-y>` or `<CR>` to accept, `<C-l>` / `<C-h>` to jump through LuaSnip snippet placeholders.

---

## Trouble (diagnostics and lists)

| Key | Action |
| --- | --- |
| `<leader>xx` | Toggle workspace diagnostics |
| `<leader>xX` | Toggle buffer diagnostics |
| `<leader>cs` | Symbols panel (no focus) |
| `<leader>cl` | LSP definitions / references panel (right side) |
| `<leader>xL` | Location list |
| `<leader>xQ` | Quickfix list |

---

## Telescope (fuzzy finding)

| Key | Action |
| --- | --- |
| `<leader>fg` | Find file (all files) |
| `<leader>ff` | Find file in git-tracked files (faster, respects `.gitignore`) |
| `<leader>fs` | Grep: prompts for a string, searches the project |
| `<leader>fw` | Grep for the word under cursor, across the project |
| `<leader>fm` | Live grep limited to git-modified / untracked files |

---

## Harpoon (pin frequently used files)

| Key | Action |
| --- | --- |
| `<leader>li` | Add current file to Harpoon |
| `<leader>ll` | Open the Harpoon quick menu |
| `<leader>la` / `ls` / `ld` / `lf` | Jump to Harpoon slot 1 / 2 / 3 / 4 |

Note: the `<M-j>`, `<M-k>`, `<M-l>`, `<M-;>` mappings in `harpoon.lua` all currently call `select(1)`. Only `<M-j>` is intended to do that; the others need fixing if you want them to go to slots 2–4.

---

## File explorer (nvim-tree, opens on the right, 70 columns)

| Key | Action |
| --- | --- |
| `<leader>fd` | Focus the file explorer |

Once inside the tree (nvim-tree defaults):

| Key | Action |
| --- | --- |
| `<CR>` | Open file (closes the tree, since `quit_on_open` is on) |
| `a` | Create file or folder (end the name with `/` for a folder) |
| `d` / `r` / `x` / `c` / `p` | Delete / rename / cut / copy / paste |
| `y` / `Y` | Copy file name / relative path |
| `R` | Refresh |
| `g?` | Show all tree keymaps |

New files created in the tree open automatically in a buffer.

---

## Git

Fugitive (`:G` and friends):

| Command | Action |
| --- | --- |
| `:G` | Git status in a split (press `-` to stage/unstage, `s` / `u` also work) |
| `:G commit` / `:G push` / `:G pull` | Run a git command |
| `:G blame` | Blame the current file |
| `:Gdiffsplit` | Diff the current file against the index |
| `:Gclog` / `:Gclog %` | Commit history (for the repo / file) |

Gitsigns (no keymaps set; use the commands):

| Command | Action |
| --- | --- |
| `:Gitsigns preview_hunk` | Preview the change under cursor |
| `:Gitsigns stage_hunk` / `reset_hunk` | Stage or revert the hunk under cursor |
| `:Gitsigns blame_line` | Blame the current line |
| `:Gitsigns toggle_current_line_blame` | Toggle inline blame |

---

## Yank and paste feedback

Every yank shows a status-bar message with the yanked text (truncated to 50 characters) and the register it went to.

---

## Code browser (scriptdash / Amazon)

| Key | Action |
| --- | --- |
| `<leader>fc` | Build a GitHub URL for the current file (scriptdash repo) and print it in the status bar. Cmd-click it in iTerm. |
| `<leader>cv` | Open the current file in VS Code (runs `code <file>`). Warns if the buffer has unsaved changes. |

The Amazon `code.amazon.com` variant is defined in `remap.lua` but not bound to a key.

---

## Plugins and maintenance

| Command | Action |
| --- | --- |
| `:Lazy` | Plugin manager UI (update, sync, clean) |
| `:Mason` | LSP / tool installer UI |
| `:TSUpdate` | Update Treesitter parsers |
| `:checkhealth` | Diagnose the setup |
| `:Telescope` | List all Telescope pickers |

Other plugins loaded with no custom keys: `marks.nvim` (better marks), `doing.nvim` (shown in winbar), `render-markdown.nvim` (renders markdown in-buffer), `cellular-automaton.nvim` (`:CellularAutomaton make_it_rain`), `vim-smoothie` (smooth scrolling), `vim-zellij-navigator` (`<C-h/j/k/l>` when not inside herdr), `nvim-herdr-navigation` (`<C-h/j/k/l>` when inside herdr).

Themes available: `monokai-pro` (main, set in lualine), `catppuccin`, `tokyonight`, `kanagawa`, `rose-pine`, `gruvbox`. Switch with `:colorscheme <name>`.

---

## Quick references

- Commands and settings are in `lua/killian/` (`remap.lua` for general keys, `lazylazy/*.lua` for plugins, `buf.lua` for LSP attach keys, `set.lua` for options).
- Find a key you forgot: `:map <key>` or `:verbose map <key>` shows where it was defined.
