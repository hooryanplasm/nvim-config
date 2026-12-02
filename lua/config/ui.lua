vim.opt.background = "dark"
-- vim.opt.background = "light"
-- vim.cmd.colorscheme("kanagawa-dragon")
vim.cmd.colorscheme("gruvbox-material")

if vim.uri == nil and vim.uri_to_fname ~= nil then
  vim.uri = { to_fname = vim.uri_to_fname, from_fname = vim.uri_from_fname }
end

require("mini.files").setup({
  options = {
    permanent_delete = false,
    use_as_default_explorer = true,
  },
  windows = { preview = true },
})
require("snacks").setup({
  indent = { enabled = true },
  dashboard = {
    enabled = true,
    sections = {
      { section = "header" },
      { section = "keys", gap = 1, padding = 1 },
      { section = "recent_files", limit = 5, padding = 1 },
    },
  },
  notifier = { enabled = true, timeout = 3000 },
  scroll = { enabled = true },
  words = { enabled = true },
})

require("todo-comments").setup()
require("mini.pairs").setup()
require("nvim-web-devicons").setup()
require("which-key").setup({
  delay = 0,
  icons = { mappings = true },
  spec = {
    { "<leader>f", group = "[F]ile", mode = { "n", "v" } },
    { "<leader>fs", group = "[F]ile [S]ave", mode = { "n", "v" } },
    { "<leader>s", group = "[S]earch", mode = { "n", "v" } },
    { "<leader>t", group = "[T]oggle" },
    { "gr", group = "LSP Actions", mode = { "n" } },
  },
})

require("gitsigns").setup({
  signs = {
    add = { text = "+" },
    change = { text = "~" },
    delete = { text = "_" },
    topdelete = { text = "‾" },
    changedelete = { text = "~" },
  },
})

require("lualine").setup({
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "diff", "diagnostics" },
    lualine_c = { "lsp_status", "filename", "searchcount" },
    lualine_x = { "encoding", "fileformat", "filetype" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = { "filename" },
    lualine_x = { "location" },
    lualine_y = {},
    lualine_z = {},
  },
  extensions = { "fzf" },
})
