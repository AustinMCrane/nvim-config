return {
  'olimorris/codecompanion.nvim',
  opts = {
    -- TODO: for some reason i can not get custom prompts to show up on the action panel
    strategies = {
      chat = {
        -- dont fold the tool context into the main context
        -- that way i can see errors
        fold_context = false,
        adapter = 'copilot',
        tools = {
          opts = {
            system_prompt = {
              enabled = true, -- Enable the tools system prompt?
              replace_main_system_prompt = false, -- Replace the main system prompt with the tools system prompt?

              ---The tool system prompt
              ---@param args { tools: string[]} The tools available
              ---@return string
              prompt = function(args)
                return 'When looking at files with a .js extension you will also need to start by looking for the .ts files as the files referenced with .js are actually found with a .js import in our project for example when constants.js is referenced look for constants.ts'
              end,
            },
          },
        },
      },
    },
    adapters = {
      http = {
        copilot = function()
          return require('codecompanion.adapters').extend('copilot', {
            schema = {
              model = {
                default = 'gpt-5',
              },
            },
          })
        end,
      },
    },
  },
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-treesitter/nvim-treesitter',
    'ravitemer/mcphub.nvim',
  },
}
