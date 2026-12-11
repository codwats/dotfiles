return {
  {
    "obsidian-nvim/obsidian.nvim",
    version = "*", -- latest release instead of latest commit
    opts = {
      legacy_commands = false, -- use `:Obsidian <subcommand>`
      workspaces = {
        { name = "burrow", path = "~/burrow" },
      },
      new_notes_location = "current_dir",
      completion = { min_chars = 2 }, -- served over LSP, so blink.cmp picks it up
      picker = { name = "snacks.picker" },
      ui = { enabled = false }, -- render-markdown.nvim already does the rendering
      frontmatter = {
        func = function(note)
          local defaults = { area = "", project = "" }
          return vim.tbl_extend("force", defaults, require("obsidian.builtin").frontmatter(note))
        end,
      },
      templates = {
        folder = "08_TEMPLATES",
        date_format = "%Y-%m-%d-%a",
        time_format = "%H:%M",
      },
      callbacks = {
        enter_note = function()
          local actions = require("obsidian.actions")
          vim.keymap.set("n", "<leader>uf", function()
            actions.follow_link()
          end, { buffer = true, desc = "Obsidian follow link" })
          vim.keymap.set("n", "<leader>ud", function()
            actions.toggle_checkbox()
          end, { buffer = true, desc = "Obsidian toggle checkbox" })
        end,
      },
    },
  },
}
