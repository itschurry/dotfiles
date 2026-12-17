vim.cmd("packadd flutter-tools.nvim")

require("flutter-tools").setup({
  ui = {
    border = "rounded",
    notification_style = "native",
  },
  decorations = {
    statusline = {
      app_version = true,
      device = true,
      project_config = true,
    },
  },
  debugger = {
    enabled = false,
  },
  root_patterns = { ".git", "pubspec.yaml" },
  widget_guides = {
    enabled = true,
  },
  closing_tags = {
    enabled = true,
    highlight = "Comment",
    prefix = "> ",
  },
  dev_log = {
    enabled = true,
    open_cmd = "15split",
    focus_on_open = false,
  },
  dev_tools = {
    autostart = false,
    auto_open_browser = false,
  },
  outline = {
    open_cmd = "30vnew",
    auto_open = false,
  },
  lsp = {
    capabilities = require("blink.cmp").get_lsp_capabilities(),
    settings = {
      showTodos = true,
      completeFunctionCalls = true,
      renameFilesWithClasses = "prompt",
      enableSnippets = true,
      updateImportsOnRename = true,
    },
  },
})

local map = vim.keymap.set

map("n", "<leader>Fl", "<cmd>FlutterLogToggle<CR>", { silent = true, desc = "Flutter 로그 전환" })
map("n", "<leader>Fo", "<cmd>FlutterOutlineToggle<CR>", { silent = true, desc = "Flutter 위젯 구조 전환" })
map("n", "<leader>Fp", "<cmd>FlutterPubGet<CR>", { silent = true, desc = "Flutter 패키지 가져오기" })
map("n", "<leader>Fq", "<cmd>FlutterQuit<CR>", { silent = true, desc = "Flutter 앱 종료" })
map("n", "<leader>Fr", "<cmd>FlutterRun<CR>", { silent = true, desc = "Flutter 앱 실행" })
map("n", "<leader>FR", "<cmd>FlutterReload<CR>", { silent = true, desc = "Flutter Hot Reload" })
map("n", "<leader>FS", "<cmd>FlutterRestart<CR>", { silent = true, desc = "Flutter Hot Restart" })
map("n", "<leader>Fd", "<cmd>FlutterDevices<CR>", { silent = true, desc = "Flutter 기기 목록" })
map("n", "<leader>Fe", "<cmd>FlutterEmulators<CR>", { silent = true, desc = "Flutter 에뮬레이터 목록" })
