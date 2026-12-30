return {
    "nanozuki/tabby.nvim",
    -- event = "VeryLazy",
    lazy = false,
    config = function()
        local api = require("tabby.module.api")

        -- Verifica se algum buffer pertencente à tab foi modificado.
        local function tab_is_modified(tabid)
            for _, winid in ipairs(api.get_tab_wins(tabid)) do
                local bufnr = vim.api.nvim_win_get_buf(winid)

                if vim.bo[bufnr].modified then
                    return true
                end
            end

            return false
        end

        require("tabby").setup({
            line = function(line)
                return {
                    -- Tabs
                    line.tabs().foreach(function(tab)
                        local current = tab.is_current()
                        local modified = tab_is_modified(tab.id)

                        local hl = current
                            and "TabLineSel"
                            or "TabLine"

                        return {
                            " ",
                            tab.number(),
                            ": ",
                            tab.name(),
                            " ",

                            {
                                modified and "●" or "○",
                                hl = modified
                                    and "DiagnosticWarn"
                                    or "Comment",
                            },

                            " ",
                            hl = hl,
                            margin = " ",
                        }
                    end),

                    line.spacer(),

                    hl = "TabLineFill",
                }
            end,
        })

        vim.o.showtabline = 2
    end,
}
