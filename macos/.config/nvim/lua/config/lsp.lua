vim.lsp.config["ruff"] = {
    settings = {
        configuration = "~/.config/nvim/ruff.toml",
    },
};
vim.lsp.config["jdtls"] = {
    settings = {
        java = {
            implementationsCodeLens = { enabled = true },
            imports = {
                gradle = {
                    wrapper = {
                        checksums = {
                            {
                                -- stock store
                                sha256 = "7d3a4ac4de1c32b59bc6a4eb8ecb8e612ccd0cf1ae1e99f66902da64df296172",

                                allowed = true,
                            },
                            -- you can add other trusted checksums here
                        }
                    }
                }
            }
        }
    }
};
local venv = os.getenv("VIRTUAL_ENV")
if venv then
    vim.lsp.config["pyright"] = {
        settings = {
            python = { pythonPath = venv .. "/bin/python" },
        },
    }
end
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
    "jdtls",
    "ts_ls",
    "helm_ls",
});

-- disable
vim.lsp.enable({
    "pyrefly",
    "ty",
    "vtsls",
    "tailwindcss",
}, false);
