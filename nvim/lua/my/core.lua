local keymap = require("my.keymap")

local function buffer_parent_dir()
  local path = vim.api.nvim_buf_get_name(0)
  if path == "" then
    return nil
  end
  local parent = vim.fs.dirname(path) -- full parent path
  return parent and vim.fs.basename(parent) or nil -- just the last part
end

require("catppuccin").setup({
  custom_highlights = function(colors)
    return {
      Normal = { bg = colors.mantle },
      NormalNC = { bg = colors.mantle },
      MsgArea = { bg = colors.mantle },
      StatusLine = { bg = colors.base },
      StatusLineNC = { bg = colors.base },
      TabLineFill = { bg = colors.base },
    }
  end,
  integrations = {
    lualine = {
      all = function(colors)
        return {
          normal = { c = { bg = colors.base } },
          insert = { c = { bg = colors.base } },
          terminal = { c = { bg = colors.base } },
          command = { c = { bg = colors.base } },
          visual = { c = { bg = colors.base } },
          replace = { c = { bg = colors.base } },
          inactive = { c = { bg = colors.base } },
        }
      end,
    },
  },
})
vim.cmd.colorscheme("catppuccin-mocha")

require("lualine").setup({
  options = {
    theme = "catppuccin-nvim",
    disabled_filetypes = {
      statusline = {
        "dapui_scopes",
        "dapui_watches",
        "dapui_stacks",
        "dapui_breakpoints",
        "dapui_console",
        "dap-repl",
      },
    },
  },
  sections = {
    -- replace branch with parent dir
    lualine_b = {
      {
        function()
          return buffer_parent_dir() or ""
        end,
        icon = "",
      },
    },
  },
})

require("which-key").setup({
  preset = "helix",
  show_help = false,
  delay = 1000,
})

-- LSP progress indicator
require("fidget").setup()

require("mini.ai").setup({
  n_lines = 500,
  mappings = keymap.mini_ai_mappings(),
  custom_textobjects = keymap.mini_ai_textobjects(),
})

require("mini.surround").setup({
  mappings = keymap.mini_surround_mappings(),
  custom_surroundings = keymap.mini_surround_custom_surroundings(),
})

require("mini.files").setup({
  mappings = {
    close = "<esc>",
    go_in_plus = "<cr>",
  },
})
keymap.mini_files_bindings()

-- require("rainbow-delimiters.setup").setup()

require("flash").setup({})
keymap.flash_bindings()

require("gitsigns").setup({
  on_attach = function(buffer)
    local gs = package.loaded.gitsigns

    local function map(mode, l, r, desc)
      vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc })
    end

    keymap.git_signs_bindings(map, gs)
  end,
})

local snacks = require("snacks")
snacks.setup({
  picker = {}, -- enable picker
  explorer = {}, -- enable explorer
  indent = {},
  input = {}, -- for openassitant.nvim
})
require("snacks-call-hierarchy").setup({
  max_depth = 30,
  max_open_requests = 160,
  win = {
    input = { keys = keymap.call_hierarchy_keys() },
    list = { keys = keymap.call_hierarchy_keys() },
  },
  lsp_transform = function(item, lsp_item, client)
    if client.name == "jdtls" and lsp_item.detail then
      local class_name = lsp_item.detail:match("([^.]+)$")
      if class_name then
        item.name = class_name .. "." .. lsp_item.name
      end
      item.display_path = item.detail
    end
  end,
})

keymap.picker_bindings()
