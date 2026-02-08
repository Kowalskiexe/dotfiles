vim.lsp.enable('lua_ls')
vim.lsp.enable('ts_ls')
vim.lsp.enable('tailwindcss')
vim.lsp.enable('eslint')
vim.lsp.enable('mojo')
vim.lsp.enable('bashls')
vim.lsp.enable('sqls')
vim.lsp.enable('yamlls')
vim.lsp.enable('phpactor')
vim.lsp.enable('nil_ls')
vim.lsp.enable('html')
vim.lsp.enable('csharp_ls')
vim.lsp.config['pyright'] =  {
    pyright = {
        disableOrganizeImports = false,
    },
    python = {
        analysis = {
            ignore = { "*" },
            logLevel = "Information",
            autoImportCompletions = true,
            autoSearchPaths = true,
            diagnosticMode = "off",
            typeCheckingMode = "off",
            useLibraryCodeForTypes = false,
        },
    },
};
vim.lsp.enable('pyright')
vim.lsp.config.clangd = {
    cmd = { 'clangd' },
    filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda', 'proto' },
    root_markers = { '.clangd', '.clang-tidy', '.clang-format', 'compile_commands.json', 'compile_flags.txt', '.git' },
    fallback_root = vim.fn.expand('~'), -- or use vim.uv.cwd()
}
vim.lsp.enable('clangd')
