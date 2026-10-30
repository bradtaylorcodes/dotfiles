return {
  'smart-splits-nvim/smart-splits.nvim',
  version = '^3.0.0',
  lazy = false,
  dependencies = {
    -- v3 moved multiplexer support out to backend plugins
    { 'adriankarlen/smart-splits-backend-herdr', main = 'smart-splits-backend-herdr', opts = {} },
  },
  config = function()
    require('smart-splits').setup {
      mux = { backend = 'smart-splits-backend-herdr' },
    }

    vim.keymap.set('n', '<C-h>', require('smart-splits').move_cursor_left)
    vim.keymap.set('n', '<C-j>', require('smart-splits').move_cursor_down)
    vim.keymap.set('n', '<C-k>', require('smart-splits').move_cursor_up)
    vim.keymap.set('n', '<C-l>', require('smart-splits').move_cursor_right)
  end,
}
