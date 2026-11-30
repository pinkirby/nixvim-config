{
  highlight = {
    Normal.bg = "none";
    NormalFloat.bg = "none";
  };

  autoCmd = [
    {
      event = [ "ColorScheme" ];
      pattern = [ "*" ];
      callback.__raw = ''
        function()
          vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
          vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
        end
      '';
    }
  ];
}
