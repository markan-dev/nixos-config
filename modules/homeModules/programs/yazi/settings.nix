{self, ...}: {
  flake.homeModules.yazi = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    programs.yazi = {
      enable = true;
      initLua = ./init.lua;
      shellWrapperName = "y";

      package = pkgs'.yazi;

      plugins = with pkgs.yaziPlugins; {
        inherit
          chmod
          git
          mount
          sudo
          ;
      };

      settings = {
        plugin = {
          prepend_fetchers = [
            {
              url = "*";
              run = "git";
              group = "git";
            }
            {
              url = "*/";
              run = "git";
              group = "git";
            }
          ];
        };

        mgr = {
          scrolloff = 255;
          ratio = [1 2 3];
        };
      };
    };
  };
}
