local loaded = false

local function setup()
  if loaded then
    return
  end
  loaded = true
  vim.cmd("packadd render-markdown.nvim")
  require("render-markdown").setup({})
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = setup,
})

vim.keymap.set("n", "<leader>mt", function()
  setup()
  vim.cmd("RenderMarkdown toggle")
end, {
  silent = true,
  desc = "Markdown 렌더링 전환",
})

vim.keymap.set("n", "<leader>mp", function()
  setup()
  vim.cmd("RenderMarkdown preview")
end, {
  silent = true,
  desc = "Markdown 미리보기",
})
