return {
  {
    "folke/which-key.nvim",
    opts = function(_, opts)
      opts.spec = opts.spec or {}

      table.insert(opts.spec, {
        "<leader>j",
        group = "my-custom",
        mode = { "n", "v" },
      })

      return opts
    end,
  },
}
