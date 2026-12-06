return {
  "saghen/blink.cmp",
  version = "1.*",
  dependencies = { "rafamadriz/friendly-snippets", "artumont/autodocs.nvim" },
  opts = {
    enabled = function() return not vim.tbl_contains({ "neo-tree", "neo-tree-popup", "toggleterm" }, vim.bo.filetype) end,
    sources = {
      default = { "lsp", "path", "snippets", "buffer", "autodocs" },
      providers = {
        autodocs = {
          name = "autodocs",
          module = "autodocs.blink",
          score_offset = 100,
        },
      },
    },
    completion = {
      menu = {
        auto_show = true,
      },
      list = {
        selection = {
          preselect = false,
          auto_insert = false,
        },
      },
    },
    cmdline = {
      enabled = true,
      completion = {
        menu = { auto_show = true },
      },
      keymap = {
        preset = "super-tab",
        ["<C-y>"] = {},
      },
    },
    keymap = {
      preset = "super-tab",
      ["<C-y>"] = {},
      ["<Up>"] = {
        function(cmp)
          if cmp.is_menu_visible() and cmp.get_selected_item() ~= nil then return cmp.select_prev() end
          return false
        end,
        "fallback",
      },
      ["<Down>"] = {
        function(cmp)
          if cmp.is_menu_visible() and cmp.get_selected_item() ~= nil then return cmp.select_next() end
          return false
        end,
        "fallback",
      },
      ["<Tab>"] = {
        function(cmp)
          if not cmp.is_menu_visible() then return false end
          if cmp.get_selected_item() == nil then
            cmp.select_next()
            return true
          else
            return cmp.accept()
          end
        end,
        "fallback",
      },
      ["<CR>"] = {
        function(cmp)
          if cmp.is_menu_visible() and cmp.get_selected_item() ~= nil then return cmp.accept() end
          return false
        end,
        "fallback",
      },
    },
  },
}
