vim.bo.commentstring = '//%s'

vim.lsp.config('wgsl-analyzer', {
  settings = {
    -- ['wgsl-analyzer'] = {
    inlayHints = {
      enabled = true,
      typeHints = true,
      parameterHints = true,
      structLayoutHints = true,
      typeVerbosity = true,
    },
    -- },
  },
})

return {}
-- return {
--   "neovim/nvim-lspconfig",
--   opts = {
--     servers = {
--       wgsl_analyzer = {
--         settings = {
--           ["wgsl-analyzer"] = {},
--         },
--         handlers = {
--           ["wgsl-analyzer/requestConfiguration"] = function()
--             return {
--               success = true,
--               customImports = { _dummy_ = "dummy" },
--               shaderDefs = {},
--               trace = {
--                 extension = false,
--                 server = false,
--               },
--               inlayHints = {
--                 enabled = false,
--                 typeHints = false,
--                 parameterHints = false,
--                 structLayoutHints = false,
--                 typeVerbosity = "inner",
--               },
--               diagnostics = {
--                 typeErrors = true,
--                 nagaParsingErrors = true,
--                 nagaValidationErrors = true,
--                 nagaVersion = "main",
--               },
--             }
--           end,
--         },
--       },
--     },
--   },
-- },
-- }
