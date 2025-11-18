{
  programs.nixvim.plugins.lualine = {
    enable = true;
    settings = {
      sections = {
        lualine_c = [
          {
            __unkeyed = "filename";
            newfile_status = true;
            path = 2;
          }
        ];
      };
      options.disabled_filetypes = {
        statusline = [
          "dashboard"
        ];
      };
    };
  };
}
