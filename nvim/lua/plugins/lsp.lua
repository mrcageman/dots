return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      eslint = {
        filetypes = {
          "astro",
          "jsx",
          "javascript",
          "javascriptreact",
          "tsx",
          "typescript",
          "typescriptreact",
          "vue",
          "json",
          "css",
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    ---@param opts ConformOpts
    opts = function(_, opts)
      -- We only want to support these filetypes for prettier
      -- all others are handled by eslint
      local supported = {
        "css",
        "json",
        "jsonc",
        "markdown",
        "yaml",
        "typescript",
        "vue",
        "javascript"
      }

      opts.formatters_by_ft = {}

      for _, ft in ipairs(supported) do
        opts.formatters_by_ft[ft] = { "prettier" }
      end
    end,
  },
}
