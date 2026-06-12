-- ============================================================================
--  plugins/editor.lua — editing quality-of-life
--
--  Contents:
--    * nvim-autopairs      — closes (), {}, [], "" in insert mode
--    * nvim-surround       — `ys<motion><char>`, `cs<old><new>`, `ds<char>`
--    * indent-blankline    — vertical guide for indent levels
--    * which-key           — popup help for multi-key sequences
--
--  Commenting (`gcc` / `gc<motion>` / visual `gc`) is Neovim's built-in
--  since 0.10 — Comment.nvim was removed as redundant.
-- ============================================================================

require("nvim-autopairs").setup({
  check_ts         = true,
  disable_filetype = { "TelescopePrompt" },
})

require("nvim-surround").setup()

require("ibl").setup({
  indent = { char = "▏" },
  scope  = { show_start = false, show_end = false },
})

require("which-key").setup({
  preset = "modern",
  win    = { border = "rounded" },
})

-- Register top-level group descriptions so which-key labels them correctly.
-- Without these, multi-key prefixes show as "+N keymaps" instead of a name,
-- and the wrong label can hide what's actually under the prefix (the t/x
-- swap below was the original footgun: terminal lives at <leader>t, Trouble
-- lives at <leader>x).
require("which-key").add({
  { "<leader>b", group = "Buffer",          icon = "" },
  { "<leader>c", group = "Code AI",         icon = "" },
  { "<leader>f", group = "Find (telescope)", icon = "" },
  { "<leader>g", group = "Git",             icon = "" },
  { "<leader>l", group = "LSP",             icon = "" },
  { "<leader>s", group = "Search/Replace",  icon = "" },
  { "<leader>t", desc = "Terminal (vertical)", icon = "" },
  { "<leader>x", group = "Trouble / Diagnostics", icon = "" },
})
