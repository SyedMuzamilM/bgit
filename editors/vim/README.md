# Blood for Vim & Neovim

Official regex syntax highlighting, filetype detection, ftplugin defaults, and the `#dc1f3a` **blood** dark colorscheme (matching `blood-lang.org`).

## Included Files

- `ftdetect/blood.vim` — detects `*.blood` files as `filetype=blood`.
- `ftplugin/blood.vim` — sets `commentstring=//\ %s`, 4-space indentation, and `comments=:///\ ,://`.
- `syntax/blood.vim` — full Blood 0.0.19 syntax highlighting derived from `blood/editors/textmate/blood.tmLanguage.json` (shebangs, `///` doc comments, `//` line comments, `@attributes`, raw/block/byte/C/interpolated strings with `$$` & `${expr}`, chars, raw identifiers `r#fn`, storage/modifiers, control & contextual concurrency keywords, effects/contracts, literals, typed numbers, scalar/CamelCase types, `.Variant` shorthand, and function calls).
- `colors/blood.vim` — dark truecolor + 256-color colorscheme named `blood` built on `#0a0a0a` ground and `#dc1f3a` Blood red, including Neovim Treesitter (`@*`) and LSP Diagnostic groups.

## Install

### Vim

```sh
mkdir -p ~/.vim/{ftdetect,ftplugin,syntax,colors}
cp -r ftdetect ftplugin syntax colors ~/.vim/
```

### Neovim

```sh
mkdir -p ~/.config/nvim/{ftdetect,ftplugin,syntax,colors}
cp -r ftdetect ftplugin syntax colors ~/.config/nvim/
```

### Plugin Managers (`lazy.nvim` / `vim-plug`)

```lua
-- lazy.nvim
{ dir = "/path/to/bloodgit/editors/vim", name = "blood.vim" }
```

## Activate

Add to `~/.vimrc` or `~/.config/nvim/init.lua`:

```vim
syntax on
set termguicolors
colorscheme blood
```

Or in Lua:

```lua
vim.opt.termguicolors = true
vim.cmd.colorscheme("blood")
```
