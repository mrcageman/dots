return {
  {
    "ThePrimeagen/refactoring.nvim",
    dependencies = {
      "lewis6991/async.nvim",
    },
    lazy = false,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      setup = {
        eslint = function()
          if not (vim.g.lazyvim_eslint_auto_format == nil or vim.g.lazyvim_eslint_auto_format) then
            return
          end

          local formatter = LazyVim.lsp.formatter({
            name = 'eslint: lsp',
            primary = false,
            priority = 0,
            filter = 'eslint'
          })

          LazyVim.format.register(formatter)
        end
      },
      eslint = {
        filetypes = {
          "javascript",
          "javascriptreact",
          "javascript.jsx",
          "typescript",
          "typescriptreact",
          "typescript.tsx",
          "vue",
          "html",
          "markdown",
          "json",
          "jsonc",
          "yaml",
          "toml",
          "xml",
          "gql",
          "graphql",
          "astro",
          "svelte",
          "css",
          "less",
          "scss",
          "pcss",
          "postcss"
        },
        settings = {
          -- Silent the stylistic rules in your IDE, but still auto fix them
          ruleCustomizations = {
            { rule = 'style/*',   severity = 'off', fixable = true },
            { rule = 'format/*',  severity = 'off', fixable = true },
            { rule = '*-indent',  severity = 'off', fixable = true },
            { rule = '*-spacing', severity = 'off', fixable = true },
            { rule = '*-spaces',  severity = 'off', fixable = true },
            { rule = '*-order',   severity = 'off', fixable = true },
            { rule = '*-dangle',  severity = 'off', fixable = true },
            { rule = '*-newline', severity = 'off', fixable = true },
            { rule = '*quotes',   severity = 'off', fixable = true },
            { rule = '*semi',     severity = 'off', fixable = true },
          },
        }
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
      }

      opts.formatters_by_ft = {}

      for _, ft in ipairs(supported) do
        opts.formatters_by_ft[ft] = { "prettier" }
      end
    end,
  },
}
