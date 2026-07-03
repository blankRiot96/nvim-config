return {
  "neovim/nvim-lspconfig",
  config = function()
    -- Disable all diagnostics globally (new API)
    vim.diagnostic.enable(false)

    -- Remove UI handlers
    vim.lsp.handlers["textDocument/hover"] = function() end
    vim.lsp.handlers["textDocument/signatureHelp"] = function() end
    vim.lsp.handlers["textDocument/publishDiagnostics"] = function() end

    -- Minimal highlighting for LSP semantic tokens
    local hl = vim.api.nvim_set_hl
    hl(0, "@lsp.type.function",       { link = "Function" })
    hl(0, "@lsp.type.method",         { link = "Function" })
    hl(0, "@lsp.type.variable",       { link = "Identifier" })
    hl(0, "@lsp.type.parameter",      { link = "Identifier" })
    hl(0, "@lsp.type.property",       { link = "Identifier" })
    hl(0, "@lsp.type.namespace",      { link = "Include" })
    hl(0, "@lsp.type.macro",          { link = "Macro" })
    hl(0, "@lsp.type.enumMember",     { link = "Constant" })

    require("lspconfig").rust_analyzer.setup {
      on_attach = function(client, bufnr)
        local c = client.server_capabilities
        c.hoverProvider = false
        c.completionProvider = false
        c.definitionProvider = false
        c.referencesProvider = false
        c.renameProvider = false
        c.signatureHelpProvider = false
        c.codeActionProvider = false
        c.documentFormattingProvider = false
        c.documentRangeFormattingProvider = false

        if c.semanticTokensProvider then
          vim.lsp.semantic_tokens.start(bufnr, client.id)
        end
      end,
    }
  end,
}

