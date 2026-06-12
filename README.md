# DreamNvim → vim.pack port

A modernization of [dreamsofcode-io/DreamNvim](https://github.com/dreamsofcode-io/DreamNvim) for Neovim 0.12+ using the native `vim.pack` plugin manager instead of lazy.nvim.

## What's different from upstream

| Upstream (DreamNvim)                 | This port                                                    |
| ------------------------------------ | ------------------------------------------------------------ |
| lazy.nvim                            | `vim.pack` (built-in to Neovim 0.12)                         |
| `nvim-cmp` stack (cmp, cmp-nvim-lsp, cmp-buffer, cmp-path, lspkind, …) | `blink.cmp` (single plugin, batteries included)              |
| `mason-lspconfig`                    | Dropped. Uses `vim.lsp.config` + `vim.lsp.enable` directly.  |
| Servers enabled unconditionally      | Enabled only if their binary is on `$PATH` (no warnings)     |
| Single `lua/plugins/*.lua` per plugin with lazy specs | Still modular, but each file is its own `setup()` called in order |

Core identity preserved: **Catppuccin Mocha**, **space leader**, **telescope**, **.templ filetype**, Mason binary installer, conform for format-on-save.

## Install

```bash
# Back up any existing config first
mv ~/.config/nvim              ~/.config/nvim.bak   2>/dev/null
mv ~/.local/share/nvim         ~/.local/share/nvim.bak 2>/dev/null
mv ~/.local/state/nvim         ~/.local/state/nvim.bak 2>/dev/null
mv ~/.cache/nvim               ~/.cache/nvim.bak    2>/dev/null

# Drop this folder in place
cp -r ./nvim ~/.config/nvim

# Prereqs (macOS)
brew install neovim tree-sitter ripgrep fd git
```

## First run

```
nvim
```

On first launch:

1. `vim.pack` clones every plugin into `~/.local/share/nvim/site/pack/core/opt/`. You'll see clone output stream by — this only happens once.
2. Neovim will then `require` each plugin module. If anything errors, a notification appears; the editor still works.
3. Open Mason with `:Mason` to install LSP servers. The LSP module only enables servers whose binary is already on `$PATH`, so start with e.g. `lua-language-server`, `typescript-language-server`, etc.
4. Install treesitter parsers: `:TSInstall lua vim bash python javascript typescript tsx html css json yaml markdown rust go svelte templ` (the `main` branch doesn't auto-install on first use).

## Updating

```
:lua vim.pack.update()      " update every plugin
:TSUpdate                   " rebuild treesitter parsers
:Mason                      " update LSP servers via the UI
```

## Layout

```
init.lua                       entry point
lua/
├── config/
│   ├── options.lua            vim options (o.number, o.tabstop, …)
│   ├── pack.lua               vim.pack.add() + load plugin modules in order
│   ├── keymaps.lua            non-plugin keymaps
│   └── autocmds.lua           non-plugin autocmds
└── plugins/
    ├── colorscheme.lua        catppuccin
    ├── treesitter.lua         nvim-treesitter + nvim-ts-autotag
    ├── telescope.lua          telescope + fzf-native
    ├── completion.lua         blink.cmp + luasnip
    ├── lsp.lua                mason + vim.lsp.config/enable
    ├── tree.lua               nvim-tree (file explorer)
    ├── git.lua                gitsigns + fugitive
    ├── editor.lua             Comment, autopairs, surround, ibl, which-key
    ├── ui.lua                 lualine, todo-comments, trouble
    ├── bufferline.lua         bufferline.nvim (buffer tabs along the top)
    └── misc.lua               undotree, tmux-navigator, conform
```

## Keymap cheat sheet

Leader is `<space>`. Keymaps live in the plugin file they belong to — e.g. telescope bindings are in `lua/plugins/telescope.lua`, LSP bindings in `lua/plugins/lsp.lua`, and non-plugin bindings in `lua/config/keymaps.lua`.

### Telescope — `<leader>f*` (Find)

| Keys         | Action                                  | Source                   |
| ------------ | --------------------------------------- | ------------------------ |
| `<leader>ff` | Find files                              | `plugins/telescope.lua`  |
| `<leader>fg` | Live grep                               | `plugins/telescope.lua`  |
| `<leader>fb` | Buffers                                 | `plugins/telescope.lua`  |
| `<leader>fh` | Help tags                               | `plugins/telescope.lua`  |
| `<leader>fk` | Keymaps                                 | `plugins/telescope.lua`  |
| `<leader>fr` | Recent files (oldfiles)                 | `plugins/telescope.lua`  |
| `<leader>fd` | Diagnostics                             | `plugins/telescope.lua`  |
| `<leader>fs` | LSP document symbols                    | `plugins/telescope.lua`  |
| `<leader>fc` | Colorscheme picker                      | `plugins/telescope.lua`  |
| `<leader>/`  | Fuzzy-find in current buffer            | `plugins/telescope.lua`  |

Inside a telescope prompt (insert mode): `<Esc>` closes, `<C-j>`/`<C-k>` move selection.

### File explorer — nvim-tree

| Keys         | Action                                   | Source              |
| ------------ | ---------------------------------------- | ------------------- |
| `<leader>e`  | Toggle file explorer                     | `plugins/tree.lua`  |
| `<leader>E`  | Focus file explorer                      | `plugins/tree.lua`  |
| `<leader>fe` | Reveal current file in explorer          | `plugins/tree.lua`  |

Inside the tree: `?` opens the full keymap help. Common defaults — `<CR>` open, `o` open, `a` create, `d` delete, `r` rename, `x` cut, `c` copy, `p` paste, `R` refresh, `H` toggle hidden files.

### Buffer tabs — bufferline.nvim

| Keys         | Action                                   | Source                    |
| ------------ | ---------------------------------------- | ------------------------- |
| `<S-l>`      | Next buffer                              | `config/keymaps.lua`      |
| `<S-h>`      | Previous buffer                          | `config/keymaps.lua`      |
| `<leader>bd` | Delete current buffer                    | `config/keymaps.lua`      |
| `<leader>bp` | Toggle pin on current buffer             | `plugins/bufferline.lua`  |
| `<leader>bc` | Close all other buffers                  | `plugins/bufferline.lua`  |
| `<leader>bh` | Close buffers to the left                | `plugins/bufferline.lua`  |
| `<leader>bl` | Close buffers to the right               | `plugins/bufferline.lua`  |
| `<leader>bP` | Pick a buffer by letter                  | `plugins/bufferline.lua`  |

### Git — `<leader>g*`

| Keys         | Action                                   | Source             |
| ------------ | ---------------------------------------- | ------------------ |
| `]c`         | Next git hunk                            | `plugins/git.lua`  |
| `[c`         | Previous git hunk                        | `plugins/git.lua`  |
| `<leader>gs` | Stage hunk                               | `plugins/git.lua`  |
| `<leader>gr` | Reset hunk                               | `plugins/git.lua`  |
| `<leader>gp` | Preview hunk                             | `plugins/git.lua`  |
| `<leader>gb` | Blame line                               | `plugins/git.lua`  |
| `<leader>gd` | Diff buffer                              | `plugins/git.lua`  |
| `<leader>gg` | Fugitive status window                   | `plugins/git.lua`  |

### LSP (active only when a server is attached)

| Keys       | Action                                         | Source             |
| ---------- | ---------------------------------------------- | ------------------ |
| `gd`       | Goto definition                                | `plugins/lsp.lua`  |
| `gD`       | Goto declaration                               | `plugins/lsp.lua`  |
| `K`        | Hover docs                                     | `plugins/lsp.lua`  |
| `gl`       | Line diagnostics (float)                       | `plugins/lsp.lua`  |
| `[d` `]d`  | Previous / next diagnostic                     | `plugins/lsp.lua`  |
| `gra`      | Code action                                    | Neovim 0.12 native |
| `grn`      | Rename                                         | Neovim 0.12 native |
| `grr`      | References                                     | Neovim 0.12 native |
| `gri`      | Implementation                                 | Neovim 0.12 native |
| `grt`      | Type definition                                | Neovim 0.12 native |

### Diagnostics / Trouble — `<leader>x*`

| Keys         | Action                                   | Source            |
| ------------ | ---------------------------------------- | ----------------- |
| `<leader>xx` | All diagnostics (Trouble)                | `plugins/ui.lua`  |
| `<leader>xb` | Buffer diagnostics                       | `plugins/ui.lua`  |
| `<leader>xq` | Quickfix list                            | `plugins/ui.lua`  |
| `<leader>xl` | Location list                            | `plugins/ui.lua`  |

### Completion — blink.cmp (insert-mode only)

| Keys         | Action                                             | Source                  |
| ------------ | -------------------------------------------------- | ----------------------- |
| `<Tab>`      | Next suggestion (menu), or jump snippet forward    | `plugins/completion.lua` |
| `<S-Tab>`    | Previous suggestion (menu), or jump snippet back   | `plugins/completion.lua` |
| `<CR>`       | Accept highlighted suggestion                      | blink.cmp `enter` preset |
| `<C-space>`  | Show menu / show documentation                     | blink.cmp `enter` preset |
| `<Up>` `<Down>` | Select prev / next in menu                      | blink.cmp `enter` preset |
| `<C-n>` `<C-p>` | Select next / prev (fallback to mappings)       | blink.cmp `enter` preset |
| `<C-e>`      | Cancel / hide menu                                 | blink.cmp `enter` preset |
| `<C-b>` `<C-f>` | Scroll docs up / down                           | blink.cmp `enter` preset |
| `<C-k>`      | Toggle signature help                              | blink.cmp `enter` preset |

`<Tab>` / `<S-Tab>` fall through: menu selection if the menu is open, snippet jump if inside a snippet, else a literal Tab character.

### Format / misc

| Keys          | Action                                   | Source             |
| ------------- | ---------------------------------------- | ------------------ |
| `<leader>lf`  | Format buffer/selection (conform)        | `plugins/misc.lua` |
| `<leader>u`   | Toggle Undotree                          | `plugins/misc.lua` |
| `:FormatDisable[!]` | Disable autoformat globally (`!` = buffer-local) | `plugins/misc.lua` |
| `:FormatEnable`     | Re-enable autoformat                       | `plugins/misc.lua` |

### Editing / movement (non-plugin)

| Keys          | Action                                   | Source                |
| ------------- | ---------------------------------------- | --------------------- |
| `<Esc>`       | Clear search highlight                   | `config/keymaps.lua`  |
| `<C-Up/Down>` | Resize window vertically                 | `config/keymaps.lua`  |
| `<C-Left/Right>` | Resize window horizontally            | `config/keymaps.lua`  |
| `<S-h>` `<S-l>`  | Previous / next buffer                | `config/keymaps.lua`  |
| `<leader>bd`  | Delete buffer                            | `config/keymaps.lua`  |
| `<leader>w`   | Write                                    | `config/keymaps.lua`  |
| `<leader>q`   | Quit (confirm)                           | `config/keymaps.lua`  |
| `J`           | Join lines without moving cursor         | `config/keymaps.lua`  |
| `n` / `N`     | Next / previous match, centered          | `config/keymaps.lua`  |
| `<C-d>` `<C-u>` | Half-page scroll, centered             | `config/keymaps.lua`  |
| `<` `>` (visual) | Indent/outdent, keep selection        | `config/keymaps.lua`  |
| `J` `K` (visual) | Move selection down / up              | `config/keymaps.lua`  |
| `<leader>p` (visual) | Paste over selection, keep register | `config/keymaps.lua`  |
| `<leader>y`   | Yank to system clipboard                 | `config/keymaps.lua`  |
| `<leader>Y`   | Yank line to system clipboard            | `config/keymaps.lua`  |
| `q` (in help/qf/man/lspinfo/fugitive)   | Close buffer   | `config/autocmds.lua` |

