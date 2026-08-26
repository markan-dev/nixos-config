{self, ...}: {
  flake.homeModules.yazi = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

    mkOpeners = builtins.mapAttrs (
      _: {
        run,
        desc ? "",
        orphan ? true,
        block ? false,
      }: [
        {
          inherit desc orphan run block;
        }
      ]
    );

    mkOpenRules = default_rules:
      map (
        {use, ...} @ rule:
          rule // {use = use ++ default_rules;}
      );
  in {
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

    programs.yazi = {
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

        opener = let
          terminal = lib.getExe pkgs'.kitty;
          openInTerminal = cmd: lib.concatStringsSep " " [terminal "-e" cmd];
        in (
          mkOpeners {
            edit = {
              run = "${openInTerminal (lib.getExe pkgs'.helix)} %s";
              desc = "Edit";
            };
            blocking_edit = {
              run = "${lib.getExe pkgs'.helix} %s";
              block = true;
              orphan = false;
            };
            terminal = {
              run = openInTerminal "%s";
              desc = "Terminal";
            };
            git_cli = {
              run = "${openInTerminal (lib.getExe pkgs'.lazygit)} -p %s";
              desc = "Git CLI";
            };
            create_zip = {
              run = "${openInTerminal (lib.getExe pkgs'.create-zip)} %s";
              desc = "Create ZIP";
            };
            extract = {
              run = "ya pub extract --list %s";
              desc = "Extract here";
            };
            select_app = {
              run = "${lib.getExe pkgs'.xdg-open} %s";
              desc = "Select app";
            };
            play_video = {
              run = "${lib.getExe pkgs.mpv} %s";
              desc = "Play";
            };
            play_audio = {
              run = "${openInTerminal (lib.getExe pkgs.mpv)} %s";
              desc = "Play";
            };
            view_image = {
              run = "${lib.getExe pkgs'.feh} %s";
              desc = "View";
            };
            edit_image = {
              run = "${lib.getExe pkgs.gimp} %s";
              desc = "Edit";
            };
            view_document = {
              run = "${lib.getExe pkgs.zathura} %s";
              desc = "View";
            };
            web_browser = {
              run = "${lib.getExe pkgs'.librewolf} %s";
              desc = "Browser";
            };
            reveal = {
              run = ''${terminal} -d "$(dirname "%s1")"'';
              desc = "Reveal";
            };
          }
        );
        open = {
          rules = mkOpenRules ["reveal" "select_app"] [
            {
              url = "bulk-{create,rename}.txt";
              use = ["blocking_edit"];
            }
            {
              mime = "application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}";
              use = ["extract"];
            }
            {
              mime = "text/html";
              use = ["web_browser" "edit"];
            }
            {
              mime = "image/*";
              use = ["view_image" "edit_image"];
            }
            {
              mime = "application/pdf";
              use = ["view_document" "edit_image"];
            }
            {
              mime = "audio/*";
              use = ["play_audio"];
            }
            {
              mime = "video/*";
              use = ["play_video"];
            }
            {
              url = "*/";
              use = ["terminal" "git_cli" "create_zip"];
            }
            {
              mime = "text/*";
              use = ["edit" "terminal"];
            }
            {
              url = "*";
              use = [];
            }
          ];
        };
      };
    };
  };
}
