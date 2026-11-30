{
  keymaps = [
    {
      mode = "n";
      key = "<leader>w";
      action = ":w<CR>";
      options = {
        desc = "Save file";
        silent = true;
      };
    }
    {
      mode = "n";
      key = "<leader>n";
      action = ":bn<CR>";
      options = {
        desc = "Next buffer";
        silent = true;
      };
    }
    {
      mode = "n";
      key = "<leader>p";
      action = ":bp<CR>";
      options = {
        desc = "Previous buffer";
        silent = true;
      };
    }
    {
      mode = "n";
      key = "<leader>e";
      action = ":Ex<CR>";
      options = {
        desc = "Open file explorer";
        silent = true;
      };
    }
    {
      mode = "n";
      key = "<leader>h";
      action = ":nohlsearch<CR>";
      options = {
        desc = "Clear search highlights";
        silent = true;
      };
    }
  ];
}
