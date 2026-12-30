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
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    -- Lista de todos os grupos de destaque que controlam o fundo das abas
    local highlight_groups = {
      "BufferCurrent",
      "BufferVisible",
      "BufferInactive",
      "BufferAlternate",
      "BufferTabpageFill",
    }

    -- Itera sobre a lista e define o fundo como transparente ('none') para cada um
    for _, group in ipairs(highlight_groups) do
      vim.api.nvim_set_hl(0, group, { bg = "none" })
    end
  end,
})


