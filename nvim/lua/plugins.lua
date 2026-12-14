-- update and delete commands
local complete = function()
  return vim.tbl_map(function(p) return p.spec.name end, vim.pack.get())
end
vim.api.nvim_create_user_command('PackUpdate', function(o)
  vim.pack.update(#o.fargs > 0 and o.fargs or nil)
end, { nargs = '*', complete = complete })
vim.api.nvim_create_user_command('PackDelete', function(o)
  vim.pack.del(o.fargs)
end, { nargs = '+', complete = complete })

-- Plugins
vim.pack.add({
  'https://github.com/ramojus/mellifluous.nvim',
  -- https://github.com/Tetralux/odin.vim
  'https://github.com/auwsmit/odin4vim.git',
  'https://github.com/windwp/nvim-autopairs',
  'https://github.com/echasnovski/mini.nvim',
  'https://github.com/stevearc/oil.nvim',
  'https://github.com/nvim-treesitter/nvim-treesitter',
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
})

-- Colorscheme
require("mellifluous").setup({
  transparent_background = { enabled = true, floating_windows = false },
  highlight_overrides = {
    dark = function(hl, colors)
      hl.set('TelescopePreviewNormal', { link = "Normal" })
    end,
  },
  color_overrides = {
    dark = {
      colors = function(colors)
        return { comments = colors.comments:lightened(8) }
      end,
    }
  },
})
vim.cmd.colorscheme 'mellifluous'

-- Miscellaneous
require('nvim-autopairs').setup()
require('mini.ai').setup({ n_lines = 500 })
require('mini.surround').setup()
-- statusline
local statusline = require 'mini.statusline'
statusline.setup({ use_icons = vim.g.have_nerd_font })
statusline.section_location = function()
  return '%2l:%-2v'
end

-- Oil
require('oil').setup({
  skip_confirm_for_simple_edits = true,
  cleanup_delay_ms = 5000,
  view_options = { show_hidden = true },
  keymaps = {
    ['<C-r>'] = 'actions.refresh',
    ['<C-l>'] = {
      desc = 'Toggle file information',
      callback = function()
        show_detail = not show_detail
        if show_detail then
          require('oil').set_columns({ 'icon', 'permissions', 'size', 'mtime' })
        else
          require('oil').set_columns({'icon'})
        end
      end
    }
  }
})

-- Tree sitter parsers
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'html', 'python', 'javascriptreact', 'janet'},
  callback = function() pcall(vim.treesitter.start) end,
})

-- Fuzzy find
require('telescope').setup({
  defaults = { preview = { treesitter = { disable = { 'c' } } } }
})
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })
vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files' })
vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = '[ ] Find existing buffers' })
vim.keymap.set('n', '<leader>sb', function() builtin.grep_string({ grep_open_files = true }) end,
{ desc = '[S]earch word in Open [B]uffers' })
vim.keymap.set('n', '<leader>s/', function()
  builtin.live_grep({ grep_open_files = true, prompt_title = 'Live Grep in Open Files'})
end, { desc = '[S]earch [/] in Open Files' })
