-- mason은 서버 설치에만 쓴다. 시작할 때는 PATH만 추가하고 본체는 필요할 때 로드한다.
local M = {}

local root = vim.fn.stdpath("data") .. "/mason"
vim.env.PATH = root .. "/bin:" .. vim.env.PATH

local commands = { "Mason", "MasonInstall", "MasonUninstall", "MasonUninstallAll", "MasonUpdate", "MasonLog" }
local loaded = false

local function load()
  if loaded then
    return
  end
  loaded = true
  for _, name in ipairs(commands) do
    pcall(vim.api.nvim_del_user_command, name)
  end
  vim.cmd("packadd mason.nvim")
  require("mason").setup({ PATH = "skip" })
end

for _, name in ipairs(commands) do
  vim.api.nvim_create_user_command(name, function(opts)
    load()
    vim.cmd({ cmd = name, args = opts.fargs, bang = opts.bang })
  end, {
    nargs = "*",
    bang = true,
    complete = function(_, line)
      load()
      return vim.fn.getcompletion(line, "cmdline")
    end,
    desc = "mason.nvim 로드 후 실행",
  })
end

-- servers: { LSP 서버 이름 = mason 패키지 이름 }. 빠진 패키지가 있을 때만 mason을 로드한다.
function M.ensure_installed(servers)
  local missing = {}
  for server, package in pairs(servers) do
    if vim.fn.isdirectory(root .. "/packages/" .. package) == 0 then
      missing[server] = package
    end
  end
  if next(missing) == nil or #vim.api.nvim_list_uis() == 0 then
    return
  end

  load()
  local registry = require("mason-registry")
  registry.refresh(vim.schedule_wrap(function()
    for server, name in pairs(missing) do
      local ok, package = pcall(registry.get_package, name)
      if not ok then
        vim.notify("Mason 패키지를 찾을 수 없습니다. " .. name, vim.log.levels.WARN)
      elseif not package:is_installed() and not package:is_installing() then
        vim.notify(name .. " 설치를 시작했습니다.")
        package:install({}, vim.schedule_wrap(function(success)
          if success then
            vim.notify(name .. " 설치를 완료했습니다.")
            -- 이미 열린 버퍼에도 새로 설치한 서버를 연결한다.
            vim.lsp.enable(server)
          else
            vim.notify(name .. " 설치에 실패했습니다. :MasonLog를 확인하십시오.", vim.log.levels.ERROR)
          end
        end))
      end
    end
  end))
end

return M
