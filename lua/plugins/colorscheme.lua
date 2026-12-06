local ok, onedark = pcall(require, "onedark")
if ok then
  onedark.setup({
    style = "warm",        -- dark / darker / cool / deep / warm / warmer
    transparent = true,    -- 透出 Ghostty 背景色
    term_colors = true,
    ending_tildes = false,
    cmp_itemkind_reverse = false,
  })
  onedark.load()
else
  vim.notify("onedark.nvim not installed yet; run :Lazy sync", vim.log.levels.WARN)
  pcall(vim.cmd.colorscheme, "catppuccin")
end