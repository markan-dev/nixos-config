{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.lualine = lib.mkIf cfg.enable {
    enable = true;
    settings = {
      sections = {
        lualine_c = [
          {
            __unkeyed = "filename";
            newfile_status = true;
            path = 1;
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
