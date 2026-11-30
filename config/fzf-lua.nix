{ pkgs, ... }:
{
  extraPackages = with pkgs; [
    ripgrep
    fd
    fzf
  ];

  plugins.fzf-lua = {
    enable = true;
    profile = "telescope"; # familiar keybind/UI feel if coming from Telescope
    settings = {
      files = {
        prompt = "Files> ";
      };
      grep = {
        prompt = "Rg> ";
        rg_glob = true; # lets you pass globs like `search_term -- *.nix`
      };
    };
  };

  keymaps = [
    {
      mode = "n";
      key = "<leader>ff";
      action = "<cmd>FzfLua files<cr>";
      options.desc = "Fuzzy find files";
    }
    {
      mode = "n";
      key = "<leader>fg";
      action = "<cmd>FzfLua live_grep<cr>";
      options.desc = "Fuzzy ripgrep in files";
    }
    {
      mode = "n";
      key = "<leader>fb";
      action = "<cmd>FzfLua buffers<cr>";
      options.desc = "Fuzzy find open buffers";
    }
  ];
}
