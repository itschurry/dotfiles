vim.cmd("packadd conform.nvim")

local conform = require("conform")

conform.setup({
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "ruff_format" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    cmake = { "cmake_format" },
    json = { "jq" },
    yaml = { "yamlfmt" },
  },
  format_on_save = {
    timeout_ms = 3000,
    lsp_format = "never",
  },
})

vim.keymap.set("n", "<leader>cf", function()
  conform.format({ async = true, lsp_format = "never" })
end, { silent = true, desc = "현재 버퍼 포맷" })
