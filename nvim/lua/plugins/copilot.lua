return {
    {
        "github/copilot.vim",
        init = function()
            -- copilot.vim (<= 1.59.0) still calls vim.lsp.stop_client(), deprecated in
            -- Neovim 0.12 and removed in 0.13. Same behavior via Client:stop(), no warning.
            -- Remove once copilot.vim stops using it.
            vim.lsp.stop_client = function(client_id, force)
                local ids = type(client_id) == "table" and client_id or { client_id }
                for _, id in ipairs(ids) do
                    local client = type(id) == "table" and id or vim.lsp.get_client_by_id(id)
                    if client and client.stop then
                        client:stop(force)
                    end
                end
            end
        end,
        config = function()
        end
    }
}
