return {
  'ravitemer/mcphub.nvim',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'olimorris/codecompanion.nvim',
  },
  build = 'npm install -g mcp-hub@latest', -- Installs `mcp-hub` node binary globally
  config = function()
    require('mcphub').setup {
      extensions = {
        copilotchat = {
          enabled = true,
          convert_tools_to_functions = true, -- Convert MCP tools to CopilotChat functions
          convert_resources_to_functions = true, -- Convert MCP resources to CopilotChat functions
          add_mcp_prefix = false, -- Add "mcp_" prefix to function names
        },
      },
      auto_approve = function(params)
        local approved_servers = { 'github', 'neovim', 'microsoft_docs_search' }

        for _, server in ipairs(approved_servers) do
          if params.server_name == server then
            return true -- Auto-approve for approved servers
          end
        end

        -- Check if tool is configured for auto-approval in servers.json
        if params.is_auto_approved_in_server then
          return true -- Respect servers.json configuration
        end

        return false -- Show confirmation prompt
      end,
    }
  end,
}
