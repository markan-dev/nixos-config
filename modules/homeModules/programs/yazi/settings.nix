{self, ...}: {
  flake.homeModules.yazi = {
    lib,
    pkgs,
    config,
    ...
  }: {
    options.prefs.yazi = {
      audioPlayer = lib.mkOption {};
      documentViewer = lib.mkOption {};
      editor = lib.mkOption {};
      gitCli = lib.mkOption {};
      imageEditor = lib.mkOption {};
      imageViewer = lib.mkOption {};
      terminal = lib.mkOption {};
      terminalEditor = lib.mkOption {};
      videoPlayer = lib.mkOption {};
      webBrowser = lib.mkOption {};
    };

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
      cfg = config.prefs.yazi;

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

      programs.nushell.enable = true;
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

          opener = (
            mkOpeners {
              edit = {
                run = "${cfg.editor} %s";
                desc = "Edit";
              };
              blocking_edit = {
                run = "${cfg.terminalEditor} %s";
                block = true;
                orphan = false;
              };
              terminal = {
                run = "${cfg.terminal} %s";
                desc = "Terminal";
              };
              git_cli = {
                run = "${cfg.gitCli} %s";
                desc = "Git CLI";
              };
              create_zip = {
                run = "${cfg.terminal} -e ${lib.getExe pkgs'.create-zip} %s";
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
                run = "${cfg.videoPlayer} %s";
                desc = "Play";
              };
              play_audio = {
                run = "${cfg.audioPlayer} %s";
                desc = "Play";
              };
              view_image = {
                run = "${cfg.imageViewer} %s";
                desc = "View";
              };
              edit_image = {
                run = "${cfg.imageEditor} %s";
                desc = "Edit";
              };
              view_document = {
                run = "${cfg.documentViewer} %s";
                desc = "View";
              };
              web_browser = {
                run = "${cfg.webBrowser} %s";
                desc = "Browser";
              };
              reveal = {
                run = ''${cfg.terminal} -d "$(dirname "%s1")"'';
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
  };
}
