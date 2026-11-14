-- core/keymaps.lua  快捷键映射
-- 作用：定义全局快捷键（leader、窗口、buffer、插件等）

vim.g.mapleader = " "

local keymap = vim.keymap

-- ---------- 视觉模式 ----------
-- 单行或多行移动
keymap.set("v", "J", ":m '>+1<CR>gv=gv")
keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- ---------- 正常模式 ----------
-- 窗口
keymap.set("n", "<leader>sv", "<C-w>v") -- 水平新增窗口
keymap.set("n", "<leader>sh", "<C-w>s") -- 垂直新增窗口

-- 切换buffer
keymap.set("n", "<C-L>", ":bnext<CR>")
keymap.set("n", "<C-H>", ":bprevious<CR>")

-- 关闭buffer（保留窗口布局；最后一个buffer则关窗口，不留 [No Name]）
keymap.set("n", "<leader>bd", function()
  local cur = vim.api.nvim_get_current_buf()

  if vim.bo[cur].modified then
    vim.notify("当前 buffer 有未保存修改，已取消关闭", vim.log.levels.WARN)
    return
  end

  local others = {}
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if b ~= cur and vim.bo[b].buflisted and vim.bo[b].buftype == "" then
      table.insert(others, b)
    end
  end

  if #others > 0 then
    vim.api.nvim_win_set_buf(0, others[#others]) -- 先切到别的文件
    vim.cmd("bdelete " .. cur)
  else
    vim.cmd("quit") -- 最后一个文件：关窗口；最后一个窗口则退出 nvim
  end
end, { desc = "关闭 buffer（最后一个则关窗口）" })

-- ---------- 插件 ----------
-- nvim-tree
keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")
keymap.set("n", "<leader>f", ":NvimTreeFocus<CR>")

-- 浮窗
vim.keymap.set("n", "<leader>t", ":ToggleTerm<CR>")

-- 函数跳转
local builtin = require("telescope.builtin")

vim.keymap.set("n", "gr", builtin.lsp_references)
vim.keymap.set("n", "gd", builtin.lsp_definitions)
vim.keymap.set("n", "gi", builtin.lsp_implementations)
vim.keymap.set("n", "<leader>ds", builtin.lsp_document_symbols)
vim.keymap.set("n", "<leader>ws", builtin.lsp_workspace_symbols)