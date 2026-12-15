-- 빌드 환경 선택과 결과 경로 관리는 프로젝트의 deploy-kit 스크립트에 맡깁니다.
local function run(root, args, label)
  local function on_exit(result)
    local output = result.stdout .. "\n" .. result.stderr
    vim.fn.setqflist({}, " ", {
      title = label,
      lines = vim.split(output, "\n", { trimempty = true }),
    })
    if result.code == 0 and result.signal == 0 then
      vim.cmd("cclose")
      vim.notify(label .. " 작업을 완료했습니다.")
    else
      vim.cmd("copen")
      vim.notify(("%s 작업에 실패했습니다. 종료 코드 %d, 신호 %d"):format(label, result.code, result.signal), vim.log.levels.ERROR)
    end
  end

  vim.system(args, {
    cwd = root,
    env = { DK_PROJECT_ROOT = root, BUILD_ENV = "auto", CLEAN_EXTRA = "" },
    text = true,
  }, vim.schedule_wrap(on_exit))
  vim.notify(label .. " 작업을 시작했습니다.")
end

local function project_command(action)
  local root = vim.fs.root(0, "deploy.env")
  if not root or vim.fn.filereadable(root .. "/scripts/deploy-kit/lib/common.sh") == 0 then
    vim.notify("프로젝트의 deploy.env 또는 scripts/deploy-kit/lib/common.sh를 찾을 수 없습니다.", vim.log.levels.ERROR)
    return
  end
  local script = root .. "/scripts/" .. action .. ".sh"
  if vim.fn.executable(script) == 0 then
    vim.notify("스크립트를 실행할 수 없습니다. " .. script, vim.log.levels.ERROR)
    return
  end

  local clean = action == "clean"
  local task = clean and "정리" or "빌드"
  local targets = { "amd64/debug", "amd64/release", "arm64/debug", "arm64/release" }
  vim.ui.select(targets, { prompt = root .. " · " .. task .. " 대상 선택" }, function(target)
    if not target then return end
    local arch, profile = target:match("^([^/]+)/([^/]+)$")
    local args = { script }
    if not clean then table.insert(args, "build") end
    vim.list_extend(args, { profile, arch })

    if clean then
      local message = ("%s\n다음 경로와 deploy.env의 CLEAN_EXTRA 항목을 삭제하시겠습니까?\nbuild/%s\ninstall/%s\nlog/%s")
        :format(root, target, target, target)
      if vim.fn.confirm(message, "삭제(&D)\n취소(&C)", 2) ~= 1 then return end
    elseif vim.fn.filereadable(root .. "/scripts/lib/colcon.sh") == 1 then
      local pkg = vim.fn.input({
        prompt = "패키지 이름을 입력하십시오. 비워 두면 전체를 빌드합니다. ",
        cancelreturn = "<취소>",
      })
      if pkg == "<취소>" then return end
      if pkg ~= "" then
        if not pkg:match("^[%w_][%w_.-]*$") then
          vim.notify("패키지 이름이 올바르지 않습니다.", vim.log.levels.ERROR)
          return
        end
        vim.list_extend(args, { "--packages-select", pkg })
      end
    end

    run(root, args, vim.fs.basename(root) .. " " .. target .. " " .. task)
  end)
end

vim.keymap.set("n", "<leader>cb", function() project_command("build") end, { desc = "프로젝트 빌드" })
vim.keymap.set("n", "<leader>cl", function() project_command("clean") end, { desc = "빌드 결과 정리" })
