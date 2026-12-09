# Neovim keymaps

The leader key is **Space**. Press the keys in a sequence one after another. For example, `<leader>ff` is Space, then `f`, then `f`. Angle brackets denote special keys or chords such as `<C-j>` (Ctrl+J).

Mode legend — `n` Normal, `i` Insert, `v` Visual and Select, `x` Visual, `s` Select, `o` Operator-pending, `t` Terminal.

## Editing and navigation

| Mode | Key | Action |
| --- | --- | --- |
| `n` | `<leader>cd` | Open the directory explorer with `:Ex`. |
| `n` | `J` | Join lines and restore the cursor position. |
| `v` | `J` / `K` | Move selected lines down / up, reindent them, and restore the selection. |
| `n` | `<C-d>` / `<C-u>` | Scroll half a page down / up and center the cursor line. |
| `n` | `n` / `N` | Repeat the search in the same / opposite direction, center the match, and open any fold hiding it. |
| `n` | `<leader>fo` | Jump to an older position in the jump list, like `<C-o>`. |
| `n` | `Q` | Disabled. |
| `i` | `<C-c>` | Leave Insert mode using `<Esc>`. |
| `x` | `<leader>p` | Replace the selection with a paste while preserving the unnamed register. |
| `n`, `v` | `<leader>d` | Delete into the black-hole register. In Normal mode, follow it with a motion or text object. |
| `n` | `<leader>y` | Yank a motion or text object to the terminal's clipboard via OSC 52. |
| `v` | `<leader>y` | Yank the selection to the terminal's clipboard via OSC 52. |
| `n` | `<leader>s` | Prefill a case-sensitive substitution for all whole-word matches of the word under the cursor on the current line. Enter the replacement and press Enter. |
| `n` | `<leader>u` | Toggle Undotree. |
| `x`, `o` | `af` / `if` | Select or operate on the whole function / its inner range, where Tree-sitter provides the corresponding captures. |
| `n` | `<leader>th` / `<leader>tu` | Hide / show the Tree-sitter context header. |

## Quickfix and location lists

| Mode | Key | Action |
| --- | --- | --- |
| `n` | `<leader>co` | Open the quickfix window. |
| `n` | `<C-j>` / `<leader>cn` | Jump to the next quickfix entry and center it. |
| `n` | `<C-k>` / `<leader>cp` | Jump to the previous quickfix entry and center it. |
| `n` | `<leader>k` / `<leader>j` | Jump to the next / previous location-list entry and center it. |

## Files, search, and Harpoon

| Mode | Key | Action |
| --- | --- | --- |
| `n` | `<leader>tj` | Toggle the NvimTree file explorer. |
| `n` | `<leader>ff` | Find files with Telescope. |
| `n` | `<leader>fq` | Browse quickfix entries in Telescope. |
| `n` | `<leader>fh` | Find Neovim help tags. |
| `n` | `<leader>fm` | Find man pages across all sections. |
| `n` | `<leader>fb` | Find open buffers. |
| `n` | `<leader>fg` | Prompt for a string and grep for it. |
| `n` | `<leader>fc` | Grep for the current filename without its extension. |
| `n` | `<leader>fs` | Grep for the word under the cursor. |
| `n` | `<leader>fi` | Find files under `~/.config/nvim/`. |
| `n` | `<leader>a` | Add the current file to Harpoon. |
| `n` | `<C-e>` | Toggle the Harpoon quick menu. |
| `n` | `<C-p>` / `<C-n>` | Jump to the previous / next Harpoon entry. |
| `n` | `<leader>fl` | Open the Harpoon working list in Telescope. |
| `i` | `<C-k>` / `<C-j>` | Move to the previous / next result in a Telescope prompt. |
| `i` | `<C-q>` | Send selected Telescope results (or all results if none are selected) to quickfix and open the quickfix window. |

## Git and Diffview

| Mode | Key | Action |
| --- | --- | --- |
| `n` | `<leader>gv` | Open the working-tree diff or close the active Diffview. |
| `n` | `<leader>gh` | Open the current file's Git history or close the active Diffview. |
| `n` | `<leader>gb` | Open the branch diff against the merge base with `origin/HEAD`, showing local files on the right, or close the active Diffview. |

## Terminals and Codex

| Mode | Key | Action |
| --- | --- | --- |
| `n` | `<leader>tt` | Open a terminal in the current window. |
| `n` | `<leader>tv` | Open a terminal in a vertical split. |
| `n` | `<leader>ft` | Toggle the floating terminal. |
| `t` | `<Esc><Esc>` | Leave Terminal mode and enter Normal mode. |
| `n`, `t` | `<leader>cl` | Toggle the Codex window. |
| `n`, `t` | `<C-q>` | Close Codex from its own buffer. |

Two Normal-mode assignments are overwritten during startup. Telescope assigns `<leader>fo` to recent files before remapping it to jump back. The base config assigns `<leader>cl` to `:cclose` before the Codex plugin takes over the key. The quickfix window can still be closed with `:cclose`.

## Completion

These mappings apply to the nvim-cmp completion menu or its documentation window.

| Mode | Key | Action |
| --- | --- | --- |
| `i` | `<CR>` / `<C-y>` | Confirm the selected completion item. |
| `i` | `<C-e>` | Abort completion. |
| `i` | `<C-Space>` | Trigger completion. |
| `i` | `<C-n>` / `<Down>` | Select the next completion item. |
| `i` | `<C-p>` / `<Up>` | Select the previous completion item. |
| `i` | `<C-f>` / `<C-u>` | Scroll completion documentation down / up four lines. |
| `i`, `s` | `<Tab>` | Select the next item when the menu is visible. Otherwise, pass Tab through. |
| `i`, `s` | `<S-Tab>` | Select the previous item when the menu is visible. |

## LSP

These buffer-local maps are installed when a language server attaches.

| Mode | Key | Action |
| --- | --- | --- |
| `n` | `K` | Show hover information. |
| `n` | `gd` | Go to definition. |
| `n` | `gD` | Go to declaration. |
| `n` | `gi` | Go to implementation. |
| `n` | `go` | Go to type definition. |
| `n` | `gr` | Show references. |
| `n` | `gs` | Show signature help. |
| `n` | `gl` | Show diagnostics in a floating window. |
| `n` | `<F2>` | Rename the symbol. |
| `n`, `x` | `<F3>` | Format asynchronously via LSP. |
| `n` | `<F4>` | Show code actions. |

The global Normal-mode mapping `<leader>li` runs `:checkhealth vim.lsp`.

## Formatting, build, and configuration

| Mode | Key | Action |
| --- | --- | --- |
| `n` | `<leader>cc` | Run `php-cs-fixer fix` on the current file with its cache disabled. |
| `n` | `<leader>qq` | Split comma-separated content in the first parenthesis pair on the current line onto separate lines. |
| `n` | `<leader>dg` | Generate a documentation comment above the declaration under the cursor for C, C++, headers, Go, Rust, or Python. |
| `n` | `<leader>mm` | Run `:make` in the current working directory. |
| `n` | `<leader>x` | Make the current file executable with `chmod +x`. |
| `n` | `<leader>rl` | Source `~/.config/nvim/init.lua`. |
| `n` | `<leader><leader>` | Source the current file with `:so`. |

## Inspecting active maps

This reference covers the mappings configured here and the keys inherited from the nvim-cmp insert preset. Neovim and plugins also supply defaults. Open the relevant buffer to inspect those mappings. Use `:verbose map <buffer>` for buffer-local Normal, Visual, Select, and Operator-pending maps, `:verbose imap <buffer>` for Insert maps, and `:verbose tmap <buffer>` for Terminal maps. Drop `<buffer>` to include global maps. In NvimTree, press `g?` for its keymap help.

# LSP servers:

I am migrating my lsp config to /lua/plugins/lsp.lua because nvim v0.11 allows a very minimal debloated way to setup language server protocols. 

Below is a running list of what and how to install the lsp's that are going to be configured in this build. I will avoid mason for now because I think its better to have full control over your system, and not outsource it to mason. Just uncommonet `return {` in /plugins/lsp.lua from the original lspconfig if you want to go that route.

1. { lua-language-server } 
  - refer to distro ( pacman -Ss lua-language-server )
2. { css-language-server --studio, html-language-server }
  - npm install -g vscode-langservers-extracted
3. { intelephense }
  - npm install -g intelephense
4. { typescript-language-server }
  - npm install -g typescript-language-server typescript

# kim-nvim
# kim-nvim
