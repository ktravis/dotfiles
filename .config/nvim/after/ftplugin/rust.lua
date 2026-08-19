local status_ok, which_key = pcall(require, 'which-key')
if not status_ok then
  return
end

local bufnr = vim.api.nvim_get_current_buf()

which_key.add({
  { 'J', '<cmd>RustLsp joinLines<cr>', desc = 'Join lines' },

  { '<leader>R', group = '+[R]ust' },
  { '<leader>Rg', '<cmd>RustLsp crateGraph<cr>', desc = 'Show crate [g]raph' },
  { '<leader>Rm', '<cmd>RustLsp expandMacro<cr>', desc = 'Expand [m]acro' },
  { '<leader>RK', '<cmd>RustLsp externalDocs<cr>', desc = 'Open external docs' },
  { '<leader>Rr', '<cmd>RustLsp runnables<cr>', desc = '[r]unnables' },
  { '<leader>RR', '<cmd>RustLsp! runnables<cr>', desc = 'Last [R]unnable' },
  { '<leader>Rd', '<cmd>RustLsp debuggables<cr>', desc = '[d]ebuggables' },
  { '<leader>RW', '<cmd>RustLsp reloadWorkspace<cr>', desc = 'Reload [W]orkspace' },
  { '<leader>RC', '<cmd>RustLsp openCargo<cr>', desc = 'Open [C]argo.toml' },
  -- { '<leader>RL', require('rustowl').rustowl_cursor, group = '[L]ifetime view' },

  { '<leader>C', group = '+Rust [C]rates' },
  { '<leader>Cp', "<cmd>lua require('crates').show_popup()<CR>", desc = 'Show [p]opup' },
  { '<leader>Cr', "<cmd>lua require('crates').reload()<CR>", desc = '[r]eload' },
  { '<leader>Cv', "<cmd>lua require('crates').show_versions_popup()<CR>", desc = 'Show [v]ersions' },
  { '<leader>Cf', "<cmd>lua require('crates').show_features_popup()<CR>", desc = 'Show [f]eatures' },
  { '<leader>Cd', "<cmd>lua require('crates').show_dependencies_popup()<CR>", desc = 'Show [d]ependencies Popup' },
  { '<leader>Cu', "<cmd>lua require('crates').update_crate()<CR>", desc = '[u]pdate Crate' },
  { '<leader>Ca', "<cmd>lua require('crates').update_all_crates()<CR>", desc = 'Update [a]ll Crates' },
  { '<leader>CU', "<cmd>lua require('crates').upgrade_crate<CR>", desc = '[U]pgrade Crate' },
  { '<leader>CA', "<cmd>lua require('crates').upgrade_all_crates(true)<CR>", desc = 'Upgrade [A]ll Crates' },
  { '<leader>CH', "<cmd>lua require('crates').open_homepage()<CR>", desc = 'Open [H]omepage' },
  { '<leader>CR', "<cmd>lua require('crates').open_repository()<CR>", desc = 'Open [R]epository' },
  { '<leader>CD', "<cmd>lua require('crates').open_documentation()<CR>", desc = 'Open [D]ocumentation' },
  { '<leader>CC', "<cmd>lua require('crates').open_crates_io()<CR>", desc = 'Open [C]rates.io' },
}, {
  mode = 'n',
  buffer = bufnr,
  silent = true,
  remap = false,
  nowait = true,
})

local build_and_run = function()
  require('rustaceanvim.cached_commands').execute_last_runnable()
end
vim.keymap.set('n', '<F5>', build_and_run, { nowait = true })

-- for whatever reason, custom highlighting queries of string literals are getting overwritten
vim.api.nvim_set_hl(0, '@lsp.type.string.rust', {})

-- vim: ts=2 sts=2 sw=2 et
