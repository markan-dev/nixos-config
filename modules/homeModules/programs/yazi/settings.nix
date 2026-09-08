{self, ...}: {
  flake.homeModules.yazi = {
    lib,
    pkgs,
    ...
  }: {
    xdg.desktopEntries.yazi = {
      name = "Yazi";
      icon = ./yazi.png;
      comment = "Blazing fast terminal file manager written in Rust, based on async I/O";
      terminal = true;
      exec = "${lib.getExe pkgs.yazi} %u";
      type = "Application";
      mimeType = ["inode/directory"];
      categories = ["FileManager"];
    };

    programs.yazi = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      enable = true;

      shellWrapperName = "y";

      extraPackages = with pkgs; [
        nushell
        ueberzugpp
      ];

      plugins = with pkgs.yaziPlugins; {
        git = {
          package = git;
          setup = true;
          settings = {
            order = 1500;
          };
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
          scrolloff = 255;
          ratio = [1 2 3];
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
