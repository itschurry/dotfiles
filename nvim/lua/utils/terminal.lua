-- ~/.config/nvim/lua/utils/terminal.lua

local M = {}

local function open_popup(width_ratio, height_ratio)
  local buf = vim.api.nvim_create_buf(false, false)
  vim.api.nvim_set_option_value("bufhidden", "wipe", { buf = buf })

  local width = math.floor(vim.o.columns * width_ratio)
  local height = math.floor(vim.o.lines * height_ratio)
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    row = row,
    col = col,
    width = width,
    height = height,
    border = "rounded",
    style = "minimal",
  })

  local function close()
    if vim.api.nvim_win_is_valid(win) and vim.api.nvim_win_get_buf(win) == buf then
      vim.api.nvim_win_close(win, true)
    end
  end

  return buf, close
end

function M.run_in_popup_terminal(cmd)
  local buf, close = open_popup(0.8, 0.6)
  vim.fn.jobstart(cmd, { term = true })
  vim.cmd("startinsert")
  vim.keymap.set("t", "<Esc>", close, { buffer = buf, silent = true })
end

-- 대화형 앱에는 Esc를 그대로 전달하고, 오류가 나면 출력이 남도록 합니다.
local function run_app(app, cwd)
  if vim.fn.executable(app) ~= 1 then
    vim.notify(app .. " 실행 파일을 찾을 수 없습니다. PATH를 확인하십시오.", vim.log.levels.ERROR)
    return
  end

  local _, close = open_popup(0.9, 0.9)
  local ok, job = pcall(vim.fn.jobstart, { app }, {
    term = true,
    cwd = cwd,
    on_exit = vim.schedule_wrap(function(_, code)
      if code == 0 then close() end
      if app == "lazygit" then vim.cmd("checktime") end
    end),
  })
  if not ok or job <= 0 then
    close()
    vim.notify(("%s 실행에 실패했습니다. %s"):format(app, job), vim.log.levels.ERROR)
    return
  end
  vim.cmd("startinsert")
end

vim.api.nvim_create_user_command("LazyGit", function()
  local root = vim.fs.root(0, ".git")
  if not root then
    vim.notify("현재 위치에서 Git 저장소를 찾을 수 없습니다.", vim.log.levels.ERROR)
    return
  end
  run_app("lazygit", root)
end, { desc = "현재 저장소에서 LazyGit 열기" })

vim.api.nvim_create_user_command("LazyDocker", function()
  run_app("lazydocker", vim.fn.getcwd())
end, { desc = "현재 작업 디렉터리에서 LazyDocker 열기" })

vim.keymap.set("n", "<leader>gg", "<cmd>LazyGit<CR>", { desc = "LazyGit 열기" })
vim.keymap.set("n", "<leader>gG", "<cmd>LazyDocker<CR>", { desc = "LazyDocker 열기" })

return M
