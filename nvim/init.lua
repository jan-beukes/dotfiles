--[[ Options ]]
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.opt.textwidth = 120
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
-- C indent is so fucking cooked man :(
vim.opt.cinoptions = 'L0,l1,b1,(s,m1,j1,J1,+0'

vim.opt.timeout = false
vim.opt.autochdir = true
vim.opt.scrolloff = 3
vim.opt.number = true
vim.opt.relativenumber = true

vim.syntax = true
vim.opt.guicursor=''
vim.opt.signcolumn = 'no'
vim.opt.termguicolors = true
vim.opt.mouse = 'a'
vim.opt.clipboard = 'unnamedplus'

vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.list = true
vim.opt.listchars = { tab = '| ', trail = ' ', nbsp = '~' }

vim.g.c_syntax_for_h = true -- This is blasphemy
vim.filetype.add({
  extension = {
    ["vs"]  = "glsl",
    ["fs"]  = "glsl",
    ["asm"] = "nasm",
  }
})

--[[ Search Path ]]
vim.opt.path:append('/usr/include')
vim.opt.path:append('/usr/local/include')
vim.opt.path:append('/usr/lib/gcc/x86_64-pc-linux-gnu/*/include')
vim.opt.path:append('/home/jan/Projects/libs/**')
vim.opt.path:append(vim.fn.system 'odin root' .. '**')

--[[ Keymaps ]]
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>')
vim.keymap.set('n', '<C-h>', '<C-w><C-h>')
vim.keymap.set('n', '<C-l>', '<C-w><C-l>')
vim.keymap.set('n', '<C-j>', '<C-w><C-j>')
vim.keymap.set('n', '<C-k>', '<C-w><C-k>')
-- Clear highlights on search when pressing <Esc> in normal mode
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('i', '<C-f>', '<C-x><C-f>') -- File completion
vim.keymap.set('n', '<leader>o', ':edit .<CR>',{ desc = 'Open directory' })
vim.keymap.set('n', '<Leader>yd', ':let @+ = expand(\'%:p:h\')<CR>',
  { silent = true, desc = 'Yank directory path' })
vim.keymap.set('n', '<Leader>yf', ':let @+ = expand(\'%:p\')<CR>',
  { silent = true, desc = 'Yank file path' })

--[[ Commands/Autocommands ]]
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- Custom Tree sitter commands
local treesitter_enabled = { 'html', 'javascript', 'css', 'javascriptreact' }

vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    local ft = vim.bo[args.buf].filetype
    if vim.tbl_contains(treesitter_enabled, ft) then
      local ok = pcall(vim.treesitter.start)
      if not ok then
        print("Could not start parser for '" .. ft .. "'")
      end
    end
  end,
})

-- Enable or disable treesitter for thie language of the current buffer
vim.api.nvim_create_user_command('TSEnable', function()
  local ft = vim.bo.filetype
  if not vim.tbl_contains(treesitter_enabled, ft) then
    table.insert(treesitter_enabled, ft)
  end
  local ok = pcall(vim.treesitter.start)
  if not ok then
    print("Could not enable parser for '" .. ft .. "'")
  end
end, {})

vim.api.nvim_create_user_command('TSDisable', function()
  local ft = vim.bo.filetype
  for i, v in ipairs(treesitter_enabled) do
    if v == ft then
      table.remove(treesitter_enabled, i)
      break
    end
  end
  pcall(vim.treesitter.stop)
  if not ok then
    print("Could not disable parser for '" .. ft .. "'")
  end
end, {})

-- remove auto comment inserts
-- vim.api.nvim_create_autocmd('BufWinEnter', {
--   command = 'set formatoptions-=ro | set formatoptions+=t',
-- })

-- Create new split for terminal commands
vim.api.nvim_create_user_command('T', function(opts)
  vim.cmd('horizontal terminal ' .. opts.args)
end, {
    nargs = '*',
    complete = 'shellcmd'
})

-- Plugins
require 'plugins'
