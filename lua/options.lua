local opt = vim.opt
local g = vim.g

-- Visual 
opt.number=true
opt.relativenumber=true
opt.signcolumn="yes" -- Column sign
opt.cursorline=true

-- Tabs & indent
opt.tabstop=4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- Search
opt.ignorecase=true
opt.smartcase=true
opt.hlsearch=true
opt.incsearch=true

-- Another
opt.termguicolors=true
opt.mouse="a"
opt.clipboard="unnamedplus"
opt.swapfile=false
opt.backup=false
opt.undofile=true

-- Mapping
g.mapleader=' '
g.maplocalleader='\\'

-- Filetype
vim.filetype.add({
    pattern = {
        [".*/waybar/config"] = "jsonc",
        [".*/kitty/*.conf"] = "bash",
        [".*/hypr/.*%.conf"] = "hyprlang",
    },
})

