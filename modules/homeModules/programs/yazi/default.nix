{self, ...}: {
  flake.homeModules.yazi = {
    lib,
    pkgs,
    ...
  }: {
    programs.yazi = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      enable = true;
      shellWrapperName = "y";

      plugins = with pkgs.yaziPlugins; {
        git = {
          package = git;
          setup = true;
        };
        inherit
          chmod
          mount
          piper
          sudo
          ;
      };

      settings = {
        mgr = {
          scrolloff = 30;
          ratio = [1 2 2];
        };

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
          prepend_previewers = [
            {
              mime = "audio/*";
              run = ''piper -- ${lib.getExe pkgs'.mediainfo} "$1"'';
            }
          ];
        };
      };
    };
  };
}
