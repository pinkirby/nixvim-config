{ pkgs, ... }:
{
  extraPackages = with pkgs; [
    lazygit
  ];

  # Optional: if you use the lazygit.nvim plugin in Nixvim
  # plugins.lazygit.enable = true;

  keymaps = [
    {
      mode = "n";
      key = "<leader>gg";
      action = "<cmd>!lazygit<cr>";
      options.desc = "Open lazygit";
    }
  ];
}
