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

  autoCmd = [
    {
      event = [ "VimEnter" ];
      callback.__raw = ''
        function()
          local arg = vim.fn.argv(0)
          if arg ~= "" and vim.fn.isdirectory(arg) == 1 then
            vim.schedule(function()
              require("fzf-lua").files({ cwd = arg })
            end)
          end
        end
      '';
    }
  ];

  keymaps = [
    {
      mode = "n";
      key = "<leader>ff";
      action = "<cmd>FzfLua files<cr>";
      options.desc = "Fuzzy find files";
    }
    {
      mode = "n";
      key = "<leader>e";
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
