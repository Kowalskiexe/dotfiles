vim.lsp.config.clangd = {
    cmd = { 'clangd' },
    filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda', 'proto' },
    root_markers = { '.clangd', '.clang-tidy', '.clang-format', 'compile_commands.json', 'compile_flags.txt', '.git' },
    fallback_root = vim.fn.expand('~'), -- or use vim.uv.cwd()
}
vim.lsp.enable('clangd')

vim.lsp.config["ruff"] = {
    settings = {
        configuration = "~/.config/nvim/ruff.toml",
    },
};
vim.lsp.enable({
    "pyright",
    "ruff",
    -- "vscode-java-dependency",
    -- "vscode-spring-boot-tools",
    "vue_ls",
    "mojo",
    "kotlin_lsp",
    "bashls",
    "sqls",
    "yamlls",
    "phpactor",
    "lua_ls",
    "nil_ls",
    "html",
    "clangd",
    "rust_analyzer",
    "tailwindcss",
    "jdtls",
});

-- disable
vim.lsp.enable({
    "pyrefly",
    "ty",
    "vtsls",
    "ts_ls",
}, false);
