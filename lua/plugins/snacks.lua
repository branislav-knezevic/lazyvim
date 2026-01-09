return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        enabled = true,
        sources = {
          explorer = {
            enabled = true,
            hidden = true,
            auto_close = false,
            win = {
              list = {
                wo = {
                  number = true,
                  relativenumber = true,
                },
                keys = {
                  -- override keymappis
                  ["O"] = { { "pick_win", "jump" }, mode = { "n", "i" } },
                },
              },
            },
          },
        },
      },
    },
    keys = {
      {
        "<leader>e",
        function()
          local Snacks = require("snacks")

          -- find an existing explorer window
          local explorer_win = nil
          for _, win in ipairs(vim.api.nvim_list_wins()) do
            local buf = vim.api.nvim_win_get_buf(win)
            local ft = vim.bo[buf].filetype
            if ft == "snacks_picker_list" then
              explorer_win = win
              break
            end
          end

          if vim.api.nvim_get_current_win() ~= explorer_win and explorer_win then
            -- explorer exists and we're not in it → focus it
            vim.api.nvim_set_current_win(explorer_win)
          else
            -- either:
            --  - we're already in explorer  → toggle (closes it)
            --  - no explorer exists         → open it
            Snacks.explorer()
          end
        end,
        desc = "Snacks Explorer (focus / toggle)",
      },
    },
  },
}
