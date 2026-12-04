return {
    "stevearc/conform.nvim",
    config = function()
        local conform = require("conform")
        conform.setup({
            formatters = {
                shfmt = {
                    -- We pass the current shiftwidth setting for indentation
                    prepend_args = { "-i", tostring(vim.bo.shiftwidth) }
                },
                prettier = {
                    prepend_args = { "--prose-wrap", "always" }
                },
                ["tex-fmt"] = {
                    prepend_args = { "--quiet", }
                },
            },
            formatters_by_ft = {
                sh = { "shfmt" },
                yaml = { "prettier" },
                markdown = { "prettier" },
                tex = { "tex-fmt" },
            },
            -- We generally prioritize the lsp formatter and use these as fallbacks
            default_format_opts = { lsp_format = "prefer" },
            format_on_save = function()
                if vim.fs.root(0, ".obsidian") and vim.fs.root(0, "fis3-fomase") then
                    return nil -- disable on-save formatting when in FoMaSE obsidian vaults
                else
                    return {}
                end
            end,
        })
        -- formatexpr is used when typing "gq" and now triggers conform
        vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
    end,
}
