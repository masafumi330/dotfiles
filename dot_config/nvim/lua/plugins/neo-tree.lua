return {
  "nvim-neo-tree/neo-tree.nvim",
  keys = {
    -- LazyVim デフォルトの <leader>e は LazyVim.root() (git ルート等の自動検出) で開くため、
    -- `nvim ~/nippo/daily` のようにサブディレクトリを指定して起動しても
    -- 再トグル時に git ルート側で開いてしまう。cwd 基準に変更する。
    {
      "<leader>e",
      function()
        require("neo-tree.command").execute({ toggle = true, dir = vim.uv.cwd() })
      end,
      desc = "Explorer NeoTree (cwd)",
    },
  },
}
