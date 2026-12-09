-- Plugin instalation

local plugins = {
    { src = "https://github.com/ellisonleao/gruvbox.nvim" },
    { src = "https://github.com/tomasr/molokai" },
    { src = "https://github.com/folke/which-key.nvim" },
    { src = "https://github.com/folke/snacks.nvim" },
    -- lsp
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/mason-org/mason.nvim" },
    { src = "https://github.com/mason-org/mason-lspconfig.nvim" },
    { src = "https://github.com/folke/lazydev.nvim" },
}

vim.pack.add(plugins)

require("pellissari.colors")

require("lazydev").setup()

local wk = require("which-key")

wk.add({
    { "<leader>y", group = "yank" },
    { "<leader>q", group = "quit" },
    { "<leader>t", group = "toggle" },
})

require("snacks").setup({
    toggle = { enabled = true },
    explorer = {
        enabled = true,
    },
    picker = {
        enabled = true,
        sources = {
            explorer = {
                auto_close = true,
            },
        },
    },
})

vim.keymap.set("n", "<leader>e", function()
    Snacks.explorer()
end, { desc = "File Explorer" })

-- 3. Initialize Mason & Configure Automatic Installations
require("mason").setup()
require("mason-lspconfig").setup({
    -- Add any language servers you want automatically downloaded here
    ensure_installed = {
        "lua_ls",
        "stylua",
        "ts_ls",
    },
})

-- LSP
vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace = {
                library = { vim.env.VIMRUNTIME },
            },
        },
    },
})

local function define_lsp_keymaps(buf_id)
    local picker = Snacks.picker

    local map = function(keys, action, desc)
        vim.keymap.set("n", keys, action, { 
            buffer = buf_id,
            desc = "LSP: " .. desc })
    end

    map("gd", picker.lsp_definitions, "Goto Definition")
    map("gD", picker.lsp_declarations, "Goto Declaration")
    map("gr", picker.lsp_references, "References")
    map("gI", picker.lsp_implementations, "Goto Implementation")
    map("gy", picker.lsp_type_definitions, "Goto Type Definition")
    map("gai", picker.lsp_incoming_calls, "Incoming Calls")
    map("gao", picker.lsp_outgoing_calls, "Outgoing Calls")
end

-- 5. Enable Native LSP Autocompletion on LspAttach
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client_id = args.data.client_id
        if client_id then
            vim.lsp.completion.enable(true, client_id, args.buf, { autotrigger = true })
        end
        define_lsp_keymaps(args.buf)
    end,
})

vim.keymap.set("n", "<leader>f", function()
    local opts = { async = true }

    if vim.bo.filetype == "lua" then
        opts.name = "stylua"
    end

    vim.lsp.buf.format(opts)
end, { desc = "LSP: [F]ormat current buffer" })

-- treesitter
vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})
