{self, ...}: {
  flake.homeModules.helix = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    mkLanguages = lib.mapAttrsToList (
      name: config:
        config
        // {
          inherit name;
          auto-format = config.auto-format or true;
        }
    );
  in {
    xdg.configFile."helix/snippets".source = ./snippets;

    programs.helix = {
      enable = true;
      package = pkgs'.helix;

      settings = {
        theme = "onedark";

        editor = {
          auto-pairs = {
            "(" = ")";
            "{" = "}";
            "[" = "]";
            "\"" = "\"";
            "`" = "`";
            "<" = ">";
          };

          color-modes = true;
          completion-timeout = 5;
          completion-trigger-len = 1;
          cursorline = true;
          end-of-line-diagnostics = "warning";
          indent-guides.render = true;
          inline-diagnostics.cursor-line = "hint";
          line-number = "relative";
          lsp.display-progress-messages = true;
          rulers = [80];
          scrolloff = 30;

          soft-wrap = {
            enable = true;
            wrap-at-text-width = true;
          };

          statusline = {
            left = [
              "mode"
              "spacer"
              "diagnostics"
              "file-name"
              "file-modification-indicator"
              "spinner"
            ];
            right = [
              "workspace-diagnostics"
              "selections"
              "register"
              "position"
            ];
          };

          trim-final-newlines = true;
          trim-trailing-whitespace = true;
        };
        keys = let
          keymaps = {
            space = {
              e = [
                '':sh rm -f /tmp/unique-file1''
                '':insert-output ${lib.getExe pkgs.yazi} "%{buffer_name}" --chooser-file=/tmp/unique-file1''
                '':sh printf "\x1b[?1049h\x1b[?2004h" > /dev/tty''
                '':open %sh{cat /tmp/unique-file1}''
                '':redraw''
                '':reload-all''
                '':set mouse false''
                '':set mouse true''
              ];
              E = [
                '':sh rm -f /tmp/unique-file2''
                '':insert-output ${lib.getExe pkgs.yazi} --chooser-file=/tmp/unique-file2''
                '':sh printf "\x1b[?1049h\x1b[?2004h" > /dev/tty''
                '':open %sh{cat /tmp/unique-file2}''
                '':redraw''
                '':reload-all''
                '':set mouse false''
                '':set mouse true''
              ];
              u = ":reset-diff-change";
              q = ":buffer-close";
              Q = ":buffer-close-others";
              o = [
                "split_selection_on_newline"
                ":sort"
                "merge_selections"
              ];
            };
            C-r = [
              '':write-all''
              '':insert-output ${lib.getExe pkgs'.find-and-replace} "%{selection}" >/dev/tty''
              '':redraw''
              '':reload-all''
            ];
          };
        in {
          normal = keymaps;
          select = keymaps;
        };
      };
      languages = {
        language-server = {
          bash-language-server = {
            command = lib.getExe pkgs.bash-language-server;
          };
          biome = {
            command = lib.getExe pkgs.biome;
            args = ["lsp-proxy"];
          };
          clangd = {
            command = lib.getExe' pkgs.clang-tools "clangd";
            args = ["-background-index" "-compile-commands-dir=build"];
          };
          docker-compose-language-service = {
            command = lib.getExe pkgs.docker-compose-language-service;
          };
          dockerfile-language-server = {
            command = lib.getExe pkgs.dockerfile-language-server;
            args = ["--stdio"];
          };
          emmet-language-server = {
            command = lib.getExe pkgs.emmet-language-server;
            args = ["--stdio"];
          };
          hx-lsp = {
            command = lib.getExe pkgs.hx-lsp;
          };
          marksman = {
            command = lib.getExe pkgs.marksman;
          };
          mpls = {
            command = lib.getExe pkgs.mpls;
            args = ["--theme" "dark"];
          };
          neocmakelsp = {
            command = lib.getExe pkgs.neocmakelsp;
            args = ["stdio"];
          };
          nil = {
            command = lib.getExe pkgs.nil;
          };
          nixd = {
            command = lib.getExe pkgs.nixd;
          };
          ruff = {
            command = lib.getExe pkgs.ruff;
            args = ["server"];
          };
          rumdl = {
            command = lib.getExe pkgs.rumdl;
            args = ["server"];
          };
          rust-analyzer = {
            command = lib.getExe pkgs.rust-analyzer;
            config = {check.command = "clippy";};
          };
          superhtml = {
            command = lib.getExe pkgs.superhtml;
          };
          tombi = {
            command = lib.getExe pkgs.tombi;
          };
          texlab = {
            command = lib.getExe pkgs.texlab;
            config.texlab = {
              chktex = {
                onOpenAndSave = true;
                onEdit = true;
              };
              forwardSearch = {
                executable = lib.getExe pkgs.zathura;
                args = ["--synctex-forward" "%l:%c:%f" "%p"];
              };
              build = {
                auxDirectory = "build";
                logDirectory = "build";
                pdfDirectory = "build";
                forwardSearchAfter = true;
                onSave = true;
                executable = lib.getExe' pkgs.miktex "xelatex";
                args = ["--output-directory=build" "%f"];
              };
            };
          };
          ty = {
            command = lib.getExe pkgs.ty;
            args = ["server"];
            config = {
              experimental.rename = true;
              experimental.autoImport = true;
            };
          };
          lua-language-server = {
            command = lib.getExe pkgs.lua-language-server;
          };
          typescript-language-server = {
            command = lib.getExe pkgs.typescript-language-server;
          };
          vscode-css-languageserver = {
            command = lib.getExe pkgs.vscode-css-languageserver;
            args = ["--stdio"];
          };
          vscode-json-languageserver = {
            command = lib.getExe pkgs.vscode-json-languageserver;
            args = ["--stdio"];
            config = {
              json = {
                validate.enable = true;
                format.enable = true;
              };
              jsonc = {
                validate.enable = true;
                format.enable = true;
              };
              provideFormatter = true;
            };
          };
          yaml-language-server = {
            command = lib.getExe pkgs.yaml-language-server;
            config = {
              yaml = {
                format.enable = true;
                validation = true;
              };
            };
          };
        };
        language = mkLanguages {
          rust = {
            language-servers = [
              "rust-analyzer"
              "emmet-language-server"
              "hx-lsp"
            ];
          };
          text = {
            file-types = [
              "txt"
              {glob = "yazi-1000/*";}
            ];
            scope = "source.plain-text";
            language-servers = [
              "hx-lsp"
            ];
          };
          nix = {
            formatter.command = lib.getExe pkgs.alejandra;
            language-servers = [
              "nil"
              "nixd"
              "hx-lsp"
            ];
          };
          lua = {
            formatter={
              command = lib.getExe pkgs.stylua;args= ["-"];};
            language-servers = [
              "lua-language-server"
              "hx-lsp"
            ];
          };
          python = {
            language-servers = [
              "ty"
              "ruff"
              "hx-lsp"
            ];
          };
          markdown = {
            language-servers = [
              "marksman"
              "rumdl"
              "mpls"
              "hx-lsp"
            ];
          };
          yaml = {
            language-servers = [
              "yaml-language-server"
              "docker-compose-language-service"
              "hx-lsp"
            ];
          };
          toml = {
            language-servers = [
              "tombi"
              "hx-lsp"
            ];
          };
          json = {
            language-servers = [
              {
                name = "vscode-json-languageserver";
                except-features = ["format"];
              }
              "biome"
              "hx-lsp"
            ];
          };
          jsonc = {
            language-servers = [
              {
                name = "vscode-json-languageserver";
                except-features = ["format"];
              }
              "biome"
              "hx-lsp"
            ];
          };
          cpp = {
            language-servers = [
              "clangd"
              "hx-lsp"
            ];
          };
          cmake = {
            formatter = {
              command = lib.getExe pkgs.gersemi;
              args = ["-"];
            };
            language-servers = [
              "neocmakelsp"
              "hx-lsp"
            ];
          };
          bash = {
            formatter.command = lib.getExe pkgs.shfmt;
            language-servers = [
              "bash-language-server"
              "hx-lsp"
            ];
          };
          html = {
            language-servers = [
              "superhtml"
              "emmet-language-server"
              "hx-lsp"
            ];
          };
          css = {
            language-servers = [
              {
                name = "vscode-css-languageserver";
                except-features = ["format"];
              }
              "biome"
              "hx-lsp"
            ];
          };
          javascript = {
            language-servers = [
              {
                name = "typescript-language-server";
                except-features = ["format"];
              }
              "biome"
              "hx-lsp"
            ];
          };
          jsx = {
            language-servers = [
              {
                name = "typescript-language-server";
                except-features = ["format"];
              }
              "biome"
              "emmet-language-server"
              "hx-lsp"
            ];
          };
          typescript = {
            language-servers = [
              {
                name = "typescript-language-server";
                except-features = ["format"];
              }
              "biome"
              "hx-lsp"
            ];
          };
          tsx = {
            language-servers = [
              {
                name = "typescript-language-server";
                except-features = ["format"];
              }
              "biome"
              "emmet-language-server"
              "hx-lsp"
            ];
          };
          dockerfile = {
            formatter.command = lib.getExe pkgs.dockerfmt;
            language-servers = ["dockerfile-language-server"];
          };
          latex = {
            formatter = {
              command = lib.getExe pkgs.tex-fmt;
              args = ["--stdin"];
            };
            language-servers = [
              "texlab"
              "hx-lsp"
            ];
          };
        };
      };
    };
  };
}
