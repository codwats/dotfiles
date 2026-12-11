return {
  "stevearc/conform.nvim",
  enabled = true,
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>lf",
      function()
        require("conform").format({ async = true, lsp_format = "fallback" })
      end,
      mode = "",
      desc = "[L]SP [F]ormat file",
    },
  },
  opts = function(_, opts)
    opts.notify_on_error = true
    opts.formatters_by_ft = {
      lua = { "stylua" },
      javascript = { "biome" },
      typescript = { "biome" },
      javascriptreact = { "biome" },
      typescriptreact = { "biome" },
      css = { "biome" },
      html = { "biome" },
      sh = { "shfmt" },
      markdown = { "prettier" },
    }
    opts.formatters = opts.formatters or {}
    opts.formatters.biome = {
      command = "biome",
      args = { "format", "--stdin-file-path", "$FILENAME", "--formatter-enabled=true" },
      stdin = true,
      condition = function()
        return true
      end,
    }
    return opts
  end,
}
