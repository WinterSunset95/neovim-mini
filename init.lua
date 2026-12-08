-- Set leaders first so they apply to both environments
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- =========================================================
-- 1. VS CODE CONFIGURATION
-- =========================================================
if vim.g.vscode then
    -- Load your basic settings (tabs, scrolloff, ignorecase) - these are safe
    require("winter.set")
    
    local map = vim.keymap.set
    
    -- Safe native Neovim remaps from your winter.remaps
    map("i", "jj", "<esc>")
    map("v", "J", ":m '>+1<CR>gv=gv")
    map("v", "K", ":m '<-2<CR>gv=gv")

    -- Adapt your buffer navigation (H / L) to switch VS Code tabs instead of hidden Neovim buffers
    map("n", "H", "<Cmd>call VSCodeNotify('workbench.action.previousEditor')<CR>")
    map("n", "L", "<Cmd>call VSCodeNotify('workbench.action.nextEditor')<CR>")
    
    -- Let VS Code handle your Telescope search shortcuts
    map('n', '<leader>ff', '<Cmd>call VSCodeNotify("workbench.action.quickOpen")<CR>')
    map('n', '<leader>fg', '<Cmd>call VSCodeNotify("workbench.action.findInFiles")<CR>')
    
    -- Return early! This stops the rest of your Neovim CLI config from loading
    return
end

-- =========================================================
-- 2. CLI NEOVIM CONFIGURATION
-- =========================================================
require("config.lazy")
require("winter.remaps")
require("winter.set")
require("winter.python")
require("winter.autocmds")
