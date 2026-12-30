 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#292614',
    base01 = '#37331b',
    base02 = '#453f21',
    base03 = '#716f61',
    base04 = '#b6b5af',
    base05 = '#f3f3f2',
    base06 = '#f3f3f2',
    base07 = '#f3f3f2',
    base08 = '#fd4663',
    base09 = '#75cf63',
    base0A = '#afd65c',
    base0B = '#e4d067',
    base0C = '#a4e996',
    base0D = '#ecde93',
    base0E = '#cee996',
    base0F = '#e2f4be',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f3f3f2',          bg = '#292614' })
  hi('TelescopeBorder',         { fg = '#716f61',             bg = '#292614' })
  hi('TelescopePromptNormal',   { fg = '#f3f3f2',          bg = '#292614' })
  hi('TelescopePromptBorder',   { fg = '#716f61',             bg = '#292614' })
  hi('TelescopePromptPrefix',   { fg = '#e4d067',             bg = '#292614' })
  hi('TelescopePromptCounter',  { fg = '#b6b5af',  bg = '#292614' })
  hi('TelescopePromptTitle',    { fg = '#292614',             bg = '#e4d067' })
  hi('TelescopePreviewTitle',   { fg = '#292614',             bg = '#afd65c' })
  hi('TelescopeResultsTitle',   { fg = '#292614',             bg = '#75cf63' })
  hi('TelescopeSelection',      { fg = '#f3f3f2',          bg = '#453f21' })
  hi('TelescopeSelectionCaret', { fg = '#e4d067',             bg = '#453f21' })
  hi('TelescopeMatching',       { fg = '#e4d067',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f3f3f2',          bg = '#292614' })
  hi('MiniPickBorder',         { fg = '#716f61',             bg = '#292614' })
  hi('MiniPickPrompt',   { fg = '#f3f3f2',          bg = '#292614' })
  hi('MiniPickPromptPrefix',   { fg = '#e4d067',             bg = '#292614' })
  hi('MiniPickBorderText',    { fg = '#292614',             bg = '#e4d067' })
  hi('MiniPickMatchCurrent',      { fg = '#f3f3f2',          bg = '#453f21' })
  hi('MiniPickPromptCaret', { fg = '#e4d067',             bg = '#453f21' })
  hi('MiniPickMatchRanges',       { fg = '#e4d067',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
