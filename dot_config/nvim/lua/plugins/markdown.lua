-- Global markdownlint defaults; a project's own .markdownlint* file still applies on top.
return {
  "mfussenegger/nvim-lint",
  opts = {
    linters = {
      ["markdownlint-cli2"] = {
        args = { "--config", vim.fn.stdpath("config") .. "/.markdownlint-cli2.yaml", "-" },
      },
    },
  },
}
