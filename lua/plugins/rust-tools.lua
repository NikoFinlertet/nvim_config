return {
  "simrat39/rust-tools.nvim",
  ft = { "rust" },
  dependencies = { "neovim/nvim-lspconfig" },
  config = function()
    local rt = require("rust-tools")

    rt.setup({
      server = {
        on_attach = function(_, bufnr)
          local opts = { buffer = bufnr, noremap = true, silent = true }
          vim.keymap.set("n", "K", rt.hover_actions.hover_actions, opts)
          vim.keymap.set("n", "<leader>ca", rt.code_action_group.code_action_group, opts)
        end,
      },
      tools = {
        inlay_hints = { auto = true },
      },
    })
  end,
}

