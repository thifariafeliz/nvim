-- Configuração do Lazy.nvim no Windows
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)


require("lazy").setup({
  require("plugins.autopairs"),
  require("plugins.barbar"),
  require("plugins.blink"),
  require("plugins.ccc"),
  require("plugins.comment"),
  require("plugins.dap"),
  require("plugins.julia"),
  require("plugins.livepreview"),
  require("plugins.lsp"),
  require("plugins.lspconfig"),
  require("plugins.lualine"),
  require("plugins.mason"),
  require("plugins.neotree"),
  require("plugins.nvimsurround"),
  require("plugins.nvimtsautotag"),
  -- require("plugins.nvimufo"),
  require("plugins.outline"),
  require("plugins.markview"),
  require("plugins.rustacean"),
  -- require("plugins.smart_splits"),
  require("plugins.snacks"),
  require("plugins.telescope"),
  require("plugins.themery"),
  require("plugins.themes"),
  require("plugins.treesitter"),
  require("plugins.trouble"),
  require("plugins.tscomments"),
  require("plugins.whichkey"),
  require("plugins.yuck"),
  require("plugins.codediff"),
  -- require("plugins.obsidian"),
  -- require("plugins.tabby"),


  { "xiyaowong/transparent.nvim", lazy = false },
  { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {}, event = "BufReadPost" },
  { "tjdevries/colorbuddy.nvim" }
}, {
        defaults = { lazy = true },
})

-- Força o barbar.nvim a atualizar as cores quando o tema mudar
-- Garante que os destaques do barbar.nvim sejam atualizados após a troca de tema
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    -- Agenda a execução para depois que todos os outros handlers de ColorScheme rodarem
    vim.schedule(function()
      -- Opção 1: Tentar forçar o barbar.nvim a recalcular seus destaques
      local ok, highlight_module = pcall(require, "barbar.highlight")
      if ok and highlight_module.resetup then
        highlight_module.resetup()
      end

      -- Opção 2: Mapeamento manual e explícito para os grupos de destaque mais comuns
      -- Use as cores do seu tema Noctalia (que é baseado no tokyonight)
      -- Exemplo: mapeando para grupos de destaque do tokyonight
      local hl_map = {
        BufferCurrent = "TabLineSel",
        BufferVisible = "TabLine",
        BufferInactive = "TabLine",
        BufferAlternate = "TabLine",
        BufferTabpageFill = "TabLineFill",
      }

      for barbar_group, theme_group in pairs(hl_map) do
        local theme_hl = vim.api.nvim_get_hl(0, { name = theme_group, link = false })
        if next(theme_hl) then -- Garante que o grupo do tema existe e tem definições
          vim.api.nvim_set_hl(0, barbar_group, theme_hl)
        end
      end
    end)
  end,
})
