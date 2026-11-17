-- [nfnl] fnl/plugins/treesitter.fnl
local function _1_()
  local treesitter = require("nvim-treesitter")
  treesitter.setup()
  treesitter.install({"bash", "clojure", "commonlisp", "dockerfile", "earthfile", "fennel", "gleam", "html", "janet_simple", "java", "javascript", "json", "lua", "markdown", "python", "racket", "ruby", "yaml"})
  local function _2_()
    return vim.treesitter.start()
  end
  return vim.api.nvim_create_autocmd("FileType", {pattern = {"Earthfile"}, callback = _2_})
end
return {{"nvim-treesitter/nvim-treesitter", branch = "main", build = ":TSUpdate", auto_install = true, indent = {enable = true}, highlight = {enable = true}, config = _1_, lazy = false}}
