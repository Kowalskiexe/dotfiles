return {
    "lervag/vimtex",
    lazy = true,
    ft = "tex",
    config = function()
        vim.g.vimtex_view_method = "zathura"
    end
}
