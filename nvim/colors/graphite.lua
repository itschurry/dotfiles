-- CodeReader의 ReaderTheme.swift에 정의된 '먹색과 옥빛' 팔레트입니다.
local c = {
  bg = "#1B1D1D",
  surface = "#232726",
  fg = "#E6E4DC",
  jade = "#8ED0C0", -- 강조색, 함수
  gold = "#E6BE84", -- 검색, 숫자
  keyword = "#E2AF87",
  string = "#B2CE93",
  comment = "#9DAAA3",
  type = "#B2C9DA",
  operator = "#C0C6C3",
  -- Neovim의 선택 영역, 구분선, 오류 표시에만 쓰는 보조색입니다.
  selection = "#354D48",
  border = "#43504C",
  error = "#F19A92",
}

vim.o.background = "dark"
vim.cmd("highlight clear")
vim.g.colors_name = "graphite"

local function highlight(groups, style)
  for group in groups:gmatch("%S+") do
    vim.api.nvim_set_hl(0, group, style)
  end
end

-- 편집 영역과 탐색기
highlight("Normal NormalNC", { fg = c.fg, bg = c.bg })
highlight("NormalFloat Pmenu StatusLine NvimTreeNormal NvimTreeNormalNC", { fg = c.fg, bg = c.surface })
highlight("FloatBorder", { fg = c.comment, bg = c.surface })
highlight("StatusLineNC TabLine TabLineFill", { fg = c.comment, bg = c.surface })
highlight("TabLineSel Title Directory NvimTreeRootFolder", { fg = c.jade, bold = true })
highlight("NvimTreeFolderName NvimTreeOpenedFolderName NvimTreeFolderIcon", { fg = c.jade })
highlight("WinSeparator NvimTreeWinSeparator IblIndent NonText Whitespace", { fg = c.border })
highlight("IblScope LineNr FoldColumn SignColumn", { fg = c.comment })
highlight("CursorLineNr", { fg = c.jade, bold = true })
highlight("CursorLine ColorColumn RenderMarkdownCode", { bg = c.surface })
highlight("Visual NvimTreeCursorLine", { bg = c.selection })
highlight("PmenuSel IncSearch CurSearch", { fg = c.bg, bg = c.jade, bold = true })
highlight("Search", { fg = c.bg, bg = c.gold })
highlight("MatchParen", { fg = c.jade, bg = c.selection, bold = true })
highlight("Folded", { fg = c.comment, bg = c.surface })

-- 구문과 Tree-sitter
highlight("Identifier @variable @variable.parameter @property @variable.member", { fg = c.fg })
highlight("Comment @comment", { fg = c.comment })
highlight("Statement Keyword PreProc @keyword", { fg = c.keyword })
highlight("Function @function @function.builtin @constructor", { fg = c.jade })
highlight("String Character @string", { fg = c.string })
highlight("Constant Number Float Boolean @number @boolean", { fg = c.gold })
highlight("Type Structure @type @type.builtin @module", { fg = c.type })
highlight("Operator Delimiter @operator @keyword.operator @punctuation", { fg = c.operator })
highlight("Special SpecialChar", { fg = c.jade })

-- 진단과 변경 표시
highlight("Error ErrorMsg DiagnosticError", { fg = c.error })
highlight("WarningMsg DiagnosticWarn", { fg = c.gold })
highlight("DiagnosticInfo", { fg = c.type })
highlight("DiagnosticHint", { fg = c.jade })
highlight("DiagnosticOk", { fg = c.string })

-- Markdown 원문과 렌더링 결과에 같은 색상을 사용합니다.
highlight("@markup.heading", { link = "Title" })
for level = 1, 6 do
  highlight("@markup.heading." .. level .. ".markdown", { link = "Title" })
end
highlight("@markup.raw.markdown_inline RenderMarkdownCodeInline", { fg = c.jade })
highlight("@markup.link @markup.link.label RenderMarkdownLink", { fg = c.jade, underline = true })
highlight("@markup.link.url", { fg = c.type, underline = true })
highlight("@markup.list RenderMarkdownBullet", { fg = c.comment })
