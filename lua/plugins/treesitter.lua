return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  opts = {
    ensure_installed = { "rust" },
    highlight = { enable = true },
  },
  config = function(_, o)
    require("nvim-treesitter.configs").setup(o)
  end,
}

