
vim.keymap.set("n", "<F5>", "<cmd>:botright vsplit<CR><cmd>terminal node %<CR>", {
  buffer = true,
  desc = "Run current JS file"
});

