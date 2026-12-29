local file_info = require("my.utils.file_info")
if not file_info.root_has_file("build.gradle", "build.gradle.kts", "settings.gradle", "gradlew") then
  return
end

require("intellij-lsp").setup({
  keymaps = { prefix = "<leader>j" }, -- keep the existing Neotest <leader>ts mapping
})

local code = require("my.code")

code.treesitter("java")
code.treesitter("groovy") -- build.gradle files
