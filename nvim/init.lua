if vim.g.vscode then
    -- VSCode extension
    require("core.keymaps")
else
    -- ordinary Neovim
    local function is_empty_start()
      return vim.fn.argc() == 0 and vim.fn.expand("%") == ""
    end

    local function setup_theme()
      vim.cmd.colorscheme("graphite")
      -- require("theme.catppuccin")
      -- require("theme.tokyonight")
      -- require("theme.github")
      -- require("theme.nightfox")
    end

    local function setup_editing_plugins()
      require("plugins.completion.blink")
      require("plugins.language.lsp")
      require("plugins.editor.markdown")
      require("plugins.editor.rest")
      if vim.fn.executable("flutter") == 1 then
        require("plugins.language.flutter")
      end
    end

    local function setup_deferred_plugins()
      require("plugins.editor.format")
      require("plugins.editor.folding")
      require("plugins.navigation.telescope")
      require("plugins.editor.treesitter")
      require("plugins.ui")

      -- 유틸 (rsync 단축키 등)
      require("utils.build_tools")
      require("utils.rsync")
      require("utils.terminal")
    end

    -- Step 1. 기본 설정
    require("core.options")
    require("core.keymaps")
    require("core.comments").setup()
    require("core.autocommands")
    require("core.project")

    -- Step 2. 플러그인 설치
    local plugins = require("plugins")
    if plugins.installed_any then
      print("새 플러그인 설치 완료. Neovim 재시작해.")
      return
    end

    -- Step 3. mason이 설치됐는지 확인 후 플러그인 설정 실행
    local plugin_site = vim.fn.stdpath("data") .. "/site/pack/plugins"
    local mason_start_path = plugin_site .. "/start/mason.nvim"
    local mason_opt_path = plugin_site .. "/opt/mason.nvim"
    if vim.fn.isdirectory(mason_start_path) ~= 0 or vim.fn.isdirectory(mason_opt_path) ~= 0 then
      setup_theme()
      if is_empty_start() then
        require("plugins.ui.alpha").setup()

        vim.defer_fn(function()
          setup_editing_plugins()
          setup_deferred_plugins()
        end, 100)
      else
        setup_editing_plugins()
        vim.schedule(function()
          setup_deferred_plugins()
        end)
      end
    else
      print("⚠️ mason.nvim 아직 설치되지 않았습니다. Neovim 재시작 후 다시 시도하세요.")
    end
end
