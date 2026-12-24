-- snippets/<filetype>.json은 blink.cmp 완성 목록과 <C-K> 직접 확장에서 함께 쓴다.
local cache = {}

local function bodies(filetype)
  if cache[filetype] then
    return cache[filetype]
  end
  local result = {}
  local path = vim.fn.stdpath("config") .. "/snippets/" .. filetype .. ".json"
  if vim.fn.filereadable(path) == 1 then
    for _, snippet in pairs(vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))) do
      local body = snippet.body
      result[snippet.prefix] = type(body) == "table" and table.concat(body, "\n") or body
    end
  end
  cache[filetype] = result
  return result
end

local function expand_or_jump()
  if vim.fn.mode() == "i" then
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local word = vim.api.nvim_get_current_line():sub(1, col):match("[%w_]+$")
    local body = word and bodies(vim.bo.filetype)[word]
    if body then
      vim.api.nvim_buf_set_text(0, row - 1, col - #word, row - 1, col, {})
      vim.snippet.expand(body)
      return
    end
  end
  if vim.snippet.active({ direction = 1 }) then
    vim.snippet.jump(1)
  end
end

vim.keymap.set({ "i", "s" }, "<C-K>", expand_or_jump, { silent = true, desc = "스니펫 확장 또는 다음 위치" })
vim.keymap.set({ "i", "s" }, "<C-J>", function()
  if vim.snippet.active({ direction = -1 }) then
    vim.snippet.jump(-1)
  end
end, { silent = true, desc = "스니펫 이전 위치" })
