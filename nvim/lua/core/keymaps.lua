local map = vim.keymap.set
vim.g.mapleader = ","
vim.g.tmux_navigator_no_mappings = 1

-- 일반
map("n", "<leader><Space>", "<cmd>nohlsearch<CR>", { silent = true, desc = "검색 강조 해제" })
map("n", "<leader>N", function()
  vim.wo.number = not vim.wo.number
  vim.opt_local.relativenumber = vim.wo.number and vim.bo.filetype ~= "markdown"
end, { silent = true, desc = "줄 번호 전환" })
map("n", "<leader>W", "<cmd>setlocal wrap!<CR>", { silent = true, desc = "자동 줄바꿈 전환" })
map("n", "<leader>u", ":redo<CR>", { silent = true, desc = "다시 실행" })

-- 클립보드
map({ "n", "v" }, "<leader>y", '"+y', { silent = true, desc = "시스템 클립보드에 복사" })
map("n", "<leader>P", '"+p', { silent = true, desc = "시스템 클립보드에서 붙여넣기" })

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

map("n", "<leader>bp", function() copy_file_path(false) end, { desc = "현재 파일 상대 경로 복사" })
map("n", "<leader>bP", function() copy_file_path(true) end, { desc = "현재 파일 절대 경로와 줄 번호 복사" })

-- 진단 표시
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "현재 줄 진단 보기" })

local function show_diagnostics()
  require("plugins.navigation.telescope").diagnostics()
end

map("n", "<leader>E", show_diagnostics, {
  desc = "전체 진단 검색",
  silent = true,
})

-- 버퍼
map("n", "<leader>z",  ":BufferLineCyclePrev<CR>",  { silent = true, desc = "이전 버퍼" })
map("n", "<leader>x",  ":BufferLineCycleNext<CR>",  { silent = true, desc = "다음 버퍼" })
local function close_buffer()
  require("utils.buffers").close()
end
map("n", "<leader>d", close_buffer, { silent = true, desc = "현재 버퍼 닫기" })
map("n", "<leader>bd", close_buffer, { silent = true, desc = "현재 버퍼 닫기" })
map("n", "<leader>bb",  ":BufferLinePick<CR>",       { silent = true, desc = "문자로 버퍼 선택" })
map("n", "<leader>bD", ":BufferLinePickClose<CR>",  { silent = true, desc = "닫을 버퍼 선택" })
map("n", "<leader>bo", ":BufferLineCloseOthers<CR>", { silent = true, desc = "다른 버퍼 모두 닫기" })
map("n", "<leader>bL", ":BufferLineCloseLeft<CR>",   { silent = true, desc = "왼쪽 버퍼 모두 닫기" })
map("n", "<leader>bR", ":BufferLineCloseRight<CR>",  { silent = true, desc = "오른쪽 버퍼 모두 닫기" })

-- tmux prefix key와 suffix를 맞춘 split/window 조작
map("n", "<leader>v", ":vsplit<CR>", { silent = true, desc = "좌우 분할" })
map("n", "<leader>s", ":split<CR>", { silent = true, desc = "상하 분할" })
map("n", "<leader>h", "<C-w>h", { silent = true, desc = "왼쪽 창으로 이동" })
map("n", "<leader>j", "<C-w>j", { silent = true, desc = "아래 창으로 이동" })
map("n", "<leader>k", "<C-w>k", { silent = true, desc = "위 창으로 이동" })
map("n", "<leader>l", "<C-w>l", { silent = true, desc = "오른쪽 창으로 이동" })
map("n", "<leader><C-h>", ":vertical resize -5<CR>", { silent = true, desc = "창 너비 줄이기" })
map("n", "<leader><C-j>", ":resize +5<CR>", { silent = true, desc = "창 높이 늘리기" })
map("n", "<leader><C-k>", ":resize -5<CR>", { silent = true, desc = "창 높이 줄이기" })
map("n", "<leader><C-l>", ":vertical resize +5<CR>", { silent = true, desc = "창 너비 늘리기" })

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
map("n", "<leader>H", function() move_buf_to_split("h") end, { desc = "버퍼를 왼쪽 창으로 이동", silent = true })
map("n", "<leader>J", function() move_buf_to_split("j") end, { desc = "버퍼를 아래 창으로 이동", silent = true })
map("n", "<leader>K", function() move_buf_to_split("k") end, { desc = "버퍼를 위 창으로 이동", silent = true })
map("n", "<leader>L", function() move_buf_to_split("l") end, { desc = "버퍼를 오른쪽 창으로 이동", silent = true })

-- tmux pane / Neovim split 이동
map("n", "<M-h>", "<cmd>TmuxNavigateLeft<CR>", { silent = true, desc = "왼쪽 창 또는 pane으로 이동" })
map("n", "<M-j>", "<cmd>TmuxNavigateDown<CR>", { silent = true, desc = "아래 창 또는 pane으로 이동" })
map("n", "<M-k>", "<cmd>TmuxNavigateUp<CR>", { silent = true, desc = "위 창 또는 pane으로 이동" })
map("n", "<M-l>", "<cmd>TmuxNavigateRight<CR>", { silent = true, desc = "오른쪽 창 또는 pane으로 이동" })

-- 자주 쓰는 작업과 설정 안내
map("n", "<leader>w", "<cmd>update<CR>", { desc = "현재 파일 저장", silent = true })
if not vim.g.vscode then
  map({ "n", "i" }, "<C-s>", "<cmd>update<CR>", { desc = "현재 파일 저장", silent = true })
  map("v", "<C-s>", "<Esc><cmd>update<CR>", { desc = "현재 파일 저장", silent = true })
  map("n", "<C-p>", function()
    require("plugins.navigation.telescope").find_files()
  end, { desc = "파일 검색", silent = true })
end
map("v", "<", "<gv", { desc = "선택 영역 내어쓰기", silent = true })
map("v", ">", ">gv", { desc = "선택 영역 들여쓰기", silent = true })
map("n", "<leader>q", "<cmd>confirm quit<CR>", { desc = "현재 창 닫기", silent = true })
map("n", "<leader>gf", "gf", { desc = "커서 아래 파일로 이동" })

local function open_guide(filename)
  vim.cmd("view " .. vim.fn.fnameescape(vim.fn.stdpath("config") .. "/" .. filename))
  map("n", "q", close_buffer, { buffer = true, silent = true, desc = "안내 닫기" })
end
map("n", "<leader>?", function() open_guide("KEYMAP.md") end, { desc = "단축키 안내 열기" })
map("n", "<leader>gR", function() open_guide("README.md") end, { desc = "Neovim 설정 안내 열기" })
