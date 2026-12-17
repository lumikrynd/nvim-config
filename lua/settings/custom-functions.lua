local function search_normal()
  local yank = vim.fn.expand("<cword>")
  local with_boundary = '\\<' .. yank .. "\\>"
  vim.fn.setreg("/", with_boundary)
  print("/" .. with_boundary)

end
vim.keymap.set("n", "<Plug>custom-search-normal", search_normal)

local function search_visual()
  local p1 = vim.fn.getpos('.')
  local p2 = vim.fn.getpos('v')
  local yank = vim.fn.getregion(p1, p2)
  local full = "\\V"
  for _, v in ipairs(yank) do  -- Table iteration.
    full = full .. v .. "\\n"
  end
  full = string.sub(full, 1, -3)
  vim.fn.setreg("/", full)
  vim.cmd('normal! ')
  print("/" .. full)
end
vim.keymap.set("v", "<Plug>custom-search-visual", search_visual)

local function old_Q()
  local reg = vim.fn.reg_recorded()
  return reg == '' and '' or ('@' .. reg)
end
vim.keymap.set("n", "<Plug>old-q", old_Q, { expr = true })

local function old_V_Q()
  if vim.fn.mode() == 'V' then
    return ':normal! @' .. vim.fn.reg_recorded() .. '<CR>'
  end
  return 'Q'
end
vim.keymap.set("x", "<Plug>old-v-q", old_V_Q, { silent = true, expr = true })

local function remove_multicursor()
  local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')
  vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
  vim.cmd("mode")
end
vim.keymap.set("n", "<Plug>multicursor-remove", remove_multicursor)
