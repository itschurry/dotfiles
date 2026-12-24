local loaded = false

local function setup()
  if loaded then
    return
  end
  loaded = true
  vim.cmd("packadd render-markdown.nvim")
  require("render-markdown").setup({
    heading = { sign = false, icons = {}, backgrounds = {} },
    bullet = { icons = { "•" } },
  })
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function(event)
    setup()
    vim.opt_local.relativenumber = false
    vim.keymap.set("n", "<leader>mr", function()
      require("plugins.ui").zen()
      require("zen-mode").toggle({
        window = {
          width = 120,
          options = {
            signcolumn = "no",
            foldcolumn = "0",
            cursorline = false,
            wrap = true,
            linebreak = true,
            breakindent = true,
          },
        },
        plugins = { twilight = { enabled = false } },
      })
    end, { buffer = event.buf, silent = true, desc = "Markdown 읽기 모드 전환" })
  end,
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
