local M = {}
local loaded = false

function M.setup()
  if loaded then
    return
  end
  loaded = true
  vim.cmd("packadd telescope.nvim")

  local telescope = require("telescope")
  local actions = require("telescope.actions")
  local quickfix = actions.smart_send_to_qflist + actions.open_qflist
  -- 파일·본문 검색에서만 제외하고 버퍼, LSP, Git 목록은 그대로 표시합니다.
  local exclude = "!**/{.git,node_modules,build,install,log,.venv}/**"

  telescope.setup({
    defaults = {
      sorting_strategy = "ascending",
      layout_strategy = "flex",
      layout_config = {
        width = 0.9,
        height = 0.85,
        prompt_position = "top",
        horizontal = { preview_width = 0.55 },
        vertical = { preview_height = 0.45 },
      },
      path_display = { "smart" },
      border = true,
      mappings = {
        i = {
          ["<C-n>"] = actions.move_selection_next,
          ["<C-p>"] = actions.move_selection_previous,
          ["<Esc>"] = actions.close,
          ["<C-q>"] = quickfix,
          ["<M-q>"] = false,
        },
        n = {
          ["<C-q>"] = quickfix,
          ["<M-q>"] = false,
        },
      },
    },
    pickers = {
      find_files = { find_command = { "rg", "--files", "--color", "never", "--hidden", "--glob", exclude } },
      live_grep = { additional_args = { "--hidden", "--glob", exclude } },
      grep_string = { additional_args = { "--hidden", "--glob", exclude } },
      buffers = { sort_mru = true },
      git_status = {
        attach_mappings = function(_, map)
          -- Git 목록에서도 Tab은 다른 목록과 같이 선택만 변경합니다.
          map({ "i", "n" }, "<Tab>", actions.toggle_selection + actions.move_selection_worse)
          map({ "i", "n" }, "<C-g>", actions.git_staging_toggle)
          return true
        end,
      },
    },
  })
end

local function builtin(name, opts)
  M.setup()
  require("telescope.builtin")[name](opts or {})
end

-- Telescope 명령어에 키맵 연결
local map = vim.keymap.set
map("n", "<leader>ff", function() builtin("find_files") end, { silent = true, desc = "파일 검색" })
map("n", "<leader>fF", function() builtin("git_files") end, { silent = true, desc = "Git 추적 파일 검색" })
map("n", "<leader>fg", function() builtin("live_grep") end, { silent = true, desc = "프로젝트 문자열 검색" })
map("n", "<leader>fw", function() builtin("grep_string") end, { silent = true, desc = "커서 아래 단어 검색" })
map("n", "<leader>bw", function() builtin("buffers") end, { silent = true, desc = "열린 버퍼 검색" })
map("n", "<leader>fh", function() builtin("help_tags") end, { silent = true, desc = "Neovim 도움말 검색" })
map("n", "<leader>fo", function() builtin("oldfiles") end, { silent = true, desc = "최근 파일 검색" })
map("n", "<leader>fs", function() builtin("lsp_document_symbols") end, { silent = true, desc = "문서 심볼 검색" })
map("n", "<leader>fS", function() builtin("lsp_dynamic_workspace_symbols") end, { silent = true, desc = "작업 공간 심볼 검색" })
map("n", "<leader>fR", function() builtin("resume") end, { silent = true, desc = "직전 검색 다시 열기" })
map("n", "<leader>Gs", function() builtin("git_status") end, { silent = true, desc = "Git 변경 파일 목록" })
map("n", "<leader>fk", function() builtin("keymaps") end, { desc = "등록된 단축키 검색", silent = true })
map("n", "<leader>f/", function() builtin("current_buffer_fuzzy_find") end, { desc = "현재 버퍼 본문 검색", silent = true })

-- 두 버퍼를 선택해 비교합니다.
function M.diff_buffers()
    M.setup()
    require('telescope.builtin').buffers {
        attach_mappings = function(_, map)
            local actions = require('telescope.actions')
            local state = require('telescope.actions.state')

            local buffer_seclection = {}

            map('i', '<CR>', function(prompt_bufnr)
                local selection = state.get_selected_entry()
                table.insert(buffer_seclection, selection.bufnr)

                if #buffer_seclection == 2 then
                    actions.close(prompt_bufnr)
                    vim.cmd('vsplit')
                    vim.cmd('buffer ' .. buffer_seclection[1])
                    vim.cmd('diffthis')
                    vim.cmd('wincmd w')
                    vim.cmd('buffer ' .. buffer_seclection[2])
                    vim.cmd('diffthis')
                else
                    actions.move_selection_next(prompt_bufnr)
                end
            end)
            return true
        end
    }
end
vim.keymap.set("n", "<leader>bc", M.diff_buffers, { silent = true, desc = "버퍼 두 개 비교" })

function M.find_files()
  builtin("find_files")
end

function M.git_files()
  builtin("git_files")
end

function M.live_grep()
  builtin("live_grep")
end

function M.oldfiles()
  builtin("oldfiles")
end

function M.launch_files()
  builtin("find_files", { search_dirs = { "src" }, prompt_title = "launch" })
end

function M.diagnostics()
  builtin("diagnostics")
end

function M.references()
  builtin("lsp_references")
end

return M
