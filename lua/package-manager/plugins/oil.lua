vim.pack.add({
  "https://github.com/echasnovski/mini.icons",
  "https://github.com/stevearc/oil.nvim",
})

require('mini.icons').setup()

local opts = {
  default_file_explorer = true, --it's here if I need to turn it off

  keymaps = {
    ["<C-h>"] = false,
    ["<C-l>"] = false,
    ["g?"] = { "actions.show_help", mode = "n" },
    ["<CR>"] = "actions.select",
    ["%"] = { "actions.select", opts = { vertical = true } },
    ['"'] = { "actions.select", opts = { horizontal = true } },
    ["<C-t>"] = { "actions.select", opts = { tab = true } },
    ["c"] = { "actions.select", opts = { tab = true } },
    ["<C-p>"] = "actions.preview",
    ["<C-c>"] = { "actions.close", mode = "n" },
    ["<C-r>"] = "actions.refresh",
    ["-"] = { "actions.parent", mode = "n" },
    ["_"] = { "actions.open_cwd", mode = "n" },
    ["`"] = { "actions.cd", mode = "n" },
    ["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
    ["gs"] = { "actions.change_sort", mode = "n" },
    ["gx"] = "actions.open_external",
    ["g."] = { "actions.toggle_hidden", mode = "n" },
    ["g\\"] = { "actions.toggle_trash", mode = "n" },
  },

  git = {
    -- Return true to automatically git add/mv/rm files
    mv = function(src_path, dest_path) return true end,
  },
}

require("oil").setup(opts)
