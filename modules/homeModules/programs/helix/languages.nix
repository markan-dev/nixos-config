{
  flake.homeModules.helix = {
    lib,
    pkgs,
    ...
  }: let
    mkLanguages = lib.mapAttrsToList (
      name: config:
        config
        // {
          inherit name;
          auto-format = config.auto-format or true;
        }
    );
  in {
    programs.helix.languages.language = mkLanguages {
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
          "nixd"
          "hx-lsp"
        ];
      };
      lua = {
        formatter = {
          command = lib.getExe pkgs.stylua;
          args = ["-"];
        };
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
      php = {
        language-servers = [
          "phpantom-lsp"
          "emmet-language-server"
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
      nu = {
        formatter = {
          command = lib.getExe pkgs.nufmt;
          args = ["--stdin"];
        };
        language-servers = [
          "nu-lint"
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
      c = {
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
}
