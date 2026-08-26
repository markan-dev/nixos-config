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

    mkBinds = creator: binds: lib.mapAttrsToList creator binds;

    mkNormalBinds = mkBinds (
      on: {
        run,
        desc,
      }: {
        inherit on run desc;
      }
    );

    mkGoToBinds = mkBinds (
      key: {
        dir,
        desc ? dir,
      }: {
        on = ["g" key];
        run = "cd ${dir}";
        desc = "Go ${desc}";
      }
    );

    mkSudoBinds = mkBinds (
      key: {
        cmd,
        desc ? cmd,
      }: {
        on = ["R" key];
        run = "plugin sudo -- ${cmd}";
        desc = "sudo ${desc}";
      }
    );

    mkPluginBinds = mkBinds (
      key: name: {
        on = key;
        run = "plugin ${name}";
        desc = "Open ${name} plugin";
      }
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

      plugins = let
        git = {
          package = pkgs.yaziPlugins.git;
          setup = true;
          settings = {
            order = 1500;
          };
        };
      in
        with pkgs.yaziPlugins; {
          inherit
            chmod
            git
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
              run = lib.concatStringsSep " " [
                "piper"
                "--"
                (lib.getExe pkgs.exiftool)
                "-q"
                "-S"
                "-Title"
                "-Artist"
                "-Album"
                "-Genre"
                "-Track"
                "-Year"
                ''"$1"''
              ];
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

      keymap.mgr.prepend_keymap = lib.concatLists [
        (mkNormalBinds {})
        (mkPluginBinds {
          "C" = "chmod";
          "M" = "mount";
        })
        (mkGoToBinds {
          "m" = {
            dir = "/run/media/$USER";
            desc = "Media";
          };
          "t" = {
            dir = "~/.local/share/Trash/files";
            desc = "Trash";
          };
          "f" = {
            dir = "$NH_OS_FLAKE";
            desc = "Flake";
          };
          "p".dir = "~/Pictures";
          "s".dir = "~/Shortcuts";
          "w".dir = "~/Work";
        })
        (mkSudoBinds {
          "p" = {
            cmd = "paste";
          };
          "P" = {
            cmd = "paste --force";
            desc = "force paste";
          };
          "r" = {
            cmd = "rename";
          };
          "-" = {
            cmd = "link";
          };
          "_" = {
            cmd = "link --relative";
            desc = "relative link";
          };
          "<C-->" = {
            cmd = "hardlink";
          };
          "a" = {
            cmd = "mk";
          };
          "d" = {
            cmd = "remove";
            desc = "trash";
          };
          "D" = {
            cmd = "remove --permanently";
            desc = "delete";
          };
        })
      ];

      theme = {
        mgr = {
          cwd.fg = "cyan";
          find_keyword = {
            fg = "yellow";
            bold = true;
            italic = true;
            underline = true;
          };
          find_position = {
            fg = "magenta";
            bg = "reset";
            bold = true;
            italic = true;
          };
          marker_copied = {
            fg = "green";
            bg = "green";
          };
          marker_cut = {
            fg = "red";
            bg = "red";
          };
          marker_marked = {
            fg = "cyan";
            bg = "cyan";
          };
          marker_selected = {
            fg = "yellow";
            bg = "yellow";
          };
          count_copied = {
            fg = "black";
            bg = "green";
          };
          count_cut = {
            fg = "black";
            bg = "red";
          };
          count_selected = {
            fg = "black";
            bg = "yellow";
          };
          border_symbol = "│";
          border_style.fg = "gray";
        };

        tabs = {
          active = {
            fg = "black";
            bg = "blue";
            bold = true;
          };
          inactive = {
            fg = "blue";
            bg = "darkgray";
          };
        };

        mode = {
          normal_main = {
            fg = "black";
            bg = "blue";
            bold = true;
          };
          normal_alt = {
            fg = "blue";
            bg = "darkgray";
          };

          select_main = {
            fg = "black";
            bg = "cyan";
            bold = true;
          };
          select_alt = {
            fg = "cyan";
            bg = "darkgray";
          };

          unset_main = {
            fg = "black";
            bg = "lightmagenta";
            bold = true;
          };
          unset_alt = {
            fg = "lightmagenta";
            bg = "darkgray";
          };
        };

        status = {
          perm_sep.fg = "gray";
          perm_type.fg = "blue";
          perm_read.fg = "yellow";
          perm_write.fg = "red";
          perm_exec.fg = "green";

          progress_label = {
            fg = "white";
            bold = true;
          };
          progress_normal = {
            fg = "green";
            bg = "darkgray";
          };
          progress_error = {
            fg = "yellow";
            bg = "red";
          };
        };

        pick = {
          border.fg = "blue";
          active = {
            fg = "magenta";
            bold = true;
          };
          inactive = {};
        };
        input = {
          border.fg = "blue";
          title = {};
          value = {};
          selected.reversed = true;
        };

        cmp = {
          border.fg = "blue";
        };

        tasks = {
          border.fg = "blue";
          title = {};
          hovered = {
            fg = "magenta";
            bold = true;
          };
        };

        which = {
          mask.bg = "black";
          cand.fg = "cyan";
          rest.fg = "darkgray";
          desc.fg = "magenta";
          separator = " -> ";
          separator_style.fg = "gray";
        };

        help = {
          on.fg = "cyan";
          run.fg = "magenta";
          hovered = {
            reversed = true;
            bold = true;
          };
          footer = {
            fg = "darkgray";
            bg = "white";
          };
        };

        spot = {
          border.fg = "blue";
          title.fg = "blue";
          tbl_col.fg = "cyan";
          tbl_cell = {
            fg = "magenta";
            bg = "darkgray";
          };
        };

        notify = {
          title_info.fg = "green";
          title_warn.fg = "yellow";
          title_error.fg = "red";
        };

        filetype = {
          rules = [
            {
              mime = "image/*";
              fg = "cyan";
            }
            {
              mime = "{audio;video}/*";
              fg = "yellow";
            }
            {
              mime = "application/{zip;rar;7z*;tar;gzip;xz;zstd;bzip*;lzma;compress;archive;cpio;arj;xar;ms-cab*}";
              fg = "magenta";
            }
            {
              mime = "application/{pdf;doc;rtf}";
              fg = "green";
            }
            {
              mime = "vfs/{absent;stale}";
              fg = "gray";
            }
            {
              url = "*";
              fg = "white";
            }
            {
              url = "*/";
              fg = "blue";
            }
          ];
        };
      };
    };
  };
}
