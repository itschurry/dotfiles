local map = vim.keymap.set
vim.g.mapleader = ","
vim.g.tmux_navigator_no_mappings = 1

-- 일반
map("n", "<leader><Space>", "<cmd>nohlsearch<CR>", { silent = true, desc = "검색 강조 해제" })
map("n", "<leader>N", function()
  vim.wo.number = not vim.wo.number
  vim.wo.relativenumber = vim.wo.number
end, { silent = true, desc = "Toggle line numbers" })
map("n", "<leader>u", ":redo<CR>", { silent = true, desc = "Redo" })

-- 클립보드
map({ "n", "v" }, "<leader>y", '"+y', { silent = true })
map("n", "<leader>P", '"+p', { silent = true })

local function copy_file_path(with_line)
  local path = vim.api.nvim_buf_get_name(0)
  if vim.bo.buftype ~= "" or path == "" then
    vim.notify("현재 버퍼에 복사할 파일 경로가 없습니다.", vim.log.levels.WARN)
    return
  end
  if with_line then
    path = path .. ":" .. vim.fn.line(".")
  else
    local base, prefix = vim.fn.getcwd(), ""
    local relative = vim.fs.relpath(base, path)
    while not relative do
      local parent = vim.fs.dirname(base)
      if parent == base then
        vim.notify("현재 작업 디렉터리에서 상대 경로를 구할 수 없습니다.", vim.log.levels.WARN)
        return
      end
      base, prefix = parent, prefix .. "../"
      relative = vim.fs.relpath(base, path)
    end
    path = prefix .. relative
  end
  vim.fn.setreg("+", path, "v")
end

map("n", "<leader>cp", function() copy_file_path(false) end, { desc = "현재 파일 상대 경로 복사" })
map("n", "<leader>cP", function() copy_file_path(true) end, { desc = "현재 파일 절대 경로와 줄 번호 복사" })

-- 진단 표시
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostics under cursor" })

local function show_diagnostics()
  require("plugins.navigation.telescope").diagnostics()
end

map("n", "<leader>E", show_diagnostics, {
  desc = "Show all diagnostics via Telescope",
  silent = true,
})


-- buffer 
map("n", "<leader>z",  ":BufferLineCyclePrev<CR>",  { silent = true, desc = "Previous buffer" })
map("n", "<leader>x",  ":BufferLineCycleNext<CR>",  { silent = true, desc = "Next buffer" })
map("n", "<leader>d", function() require("utils.buffers").close() end,
  { silent = true, desc = "Close buffer, keep window (confirm unsaved changes)" })
map("n", "<leader>bb",  ":BufferLinePick<CR>",       { silent = true, desc = "Pick buffer" })
map("n", "<leader>bD", ":BufferLinePickClose<CR>",  { silent = true, desc = "Pick buffer to close" })
map("n", "<leader>bo", ":BufferLineCloseOthers<CR>", { silent = true, desc = "Close other buffers" })
map("n", "<leader>bL", ":BufferLineCloseLeft<CR>",   { silent = true, desc = "Close buffers on the left" })
map("n", "<leader>bR", ":BufferLineCloseRight<CR>",  { silent = true, desc = "Close buffers on the right" })

-- tmux prefix key와 suffix를 맞춘 split/window 조작
map("n", "<leader>v", ":vsplit<CR>", { silent = true, desc = "Vertical split" })
map("n", "<leader>s", ":split<CR>", { silent = true, desc = "Horizontal split" })
map("n", "<leader>h", "<C-w>h", { silent = true, desc = "Move to left window" })
map("n", "<leader>j", "<C-w>j", { silent = true, desc = "Move to lower window" })
map("n", "<leader>k", "<C-w>k", { silent = true, desc = "Move to upper window" })
map("n", "<leader>l", "<C-w>l", { silent = true, desc = "Move to right window" })
map("n", "<leader><C-h>", ":vertical resize -5<CR>", { silent = true, desc = "Resize window left" })
map("n", "<leader><C-j>", ":resize +5<CR>", { silent = true, desc = "Resize window down" })
map("n", "<leader><C-k>", ":resize -5<CR>", { silent = true, desc = "Resize window up" })
map("n", "<leader><C-l>", ":vertical resize +5<CR>", { silent = true, desc = "Resize window right" })

local function move_buf_to_split(dir)
  local bufnr = vim.api.nvim_get_current_buf()
  local cur_win = vim.api.nvim_get_current_win()

  -- 시도: 해당 방향으로 이동
  vim.cmd("wincmd " .. dir)
  local moved_win = vim.api.nvim_get_current_win()

  -- 이동 실패했으면 split 강제 생성 + 이동
  if moved_win == cur_win then
    if dir == "h" then
      vim.cmd("leftabove vsplit")
    elseif dir == "l" then
      vim.cmd("rightbelow vsplit")
    elseif dir == "j" then
      vim.cmd("belowright split")
    elseif dir == "k" then
      vim.cmd("aboveleft split")
    end
    vim.cmd("wincmd " .. dir)  -- 생성 후 다시 이동
    moved_win = vim.api.nvim_get_current_win()
  end

  -- 현재 창에 버퍼를 띄우고
  vim.cmd("buffer " .. bufnr)
  vim.fn.win_gotoid(cur_win)
  local altbuf = vim.fn.bufnr('#')  -- "이전" 버퍼
  if altbuf == -1 or altbuf == bufnr then
    vim.cmd('enew')                -- 대체 버퍼 없으면 빈 버퍼
  else
    vim.cmd('buffer ' .. altbuf)   -- 다른 버퍼 보여주기
  end

end
-- 키맵 등록
map("n", "<leader>H", function() move_buf_to_split("h") end, { desc = "Move buffer left", silent = true })
map("n", "<leader>J", function() move_buf_to_split("j") end, { desc = "Move buffer down", silent = true })
map("n", "<leader>K", function() move_buf_to_split("k") end, { desc = "Move buffer up", silent = true })
map("n", "<leader>L", function() move_buf_to_split("l") end, { desc = "Move buffer right", silent = true })

-- tmux pane / Neovim split 이동
map("n", "<M-h>", "<cmd>TmuxNavigateLeft<CR>", { silent = true, desc = "Move to left pane" })
map("n", "<M-j>", "<cmd>TmuxNavigateDown<CR>", { silent = true, desc = "Move to lower pane" })
map("n", "<M-k>", "<cmd>TmuxNavigateUp<CR>", { silent = true, desc = "Move to upper pane" })
map("n", "<M-l>", "<cmd>TmuxNavigateRight<CR>", { silent = true, desc = "Move to right pane" })

-- 자주 쓰는 작업과 설정 안내
map("n", "<leader>w", "<cmd>update<CR>", { desc = "Save current file", silent = true })
if not vim.g.vscode then
  map({ "n", "i" }, "<C-s>", "<cmd>update<CR>", { desc = "Save current file", silent = true })
  map("v", "<C-s>", "<Esc><cmd>update<CR>", { desc = "Save current file", silent = true })
  map("n", "<C-p>", function()
    require("plugins.navigation.telescope").find_files()
  end, { desc = "Quick open file", silent = true })
end
map("v", "<", "<gv", { desc = "Indent left and keep selection", silent = true })
map("v", ">", ">gv", { desc = "Indent right and keep selection", silent = true })
map("n", "<leader>q", "<cmd>confirm quit<CR>", { desc = "Quit window (confirm unsaved changes)", silent = true })
map("n", "<leader>?", function()
  vim.cmd("view " .. vim.fn.fnameescape(vim.fn.stdpath("config") .. "/README.md"))
  map("n", "q", function() require("utils.buffers").close() end,
    { buffer = true, silent = true, desc = "Close personal guide" })
end, { desc = "Open personal Neovim guide", silent = true })
