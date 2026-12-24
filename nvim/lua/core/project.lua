local configs = vim.fs.find(".nvim.lua", {
  upward = true,
  path = vim.fn.getcwd(),
  stop = vim.env.HOME,
})

if configs[1] then
  -- 처음 보거나 내용이 바뀐 파일은 신뢰 여부를 확인한 뒤 실행한다.
  local source = vim.secure.read(configs[1])
  if type(source) == "string" then
    assert(load(source, "@" .. configs[1]))()
  end
end
