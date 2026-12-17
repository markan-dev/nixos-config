{
  flake.homeModules.mitos = {
    lib,
    pkgs,
    ...
  }: let
    mkLanguages = lib.mapAttrsToList (
      name: {auto-format ? true, ...} @ config:
        config // {inherit name auto-format;}
    );
  in {
    prefs.mitos.languages.language = mkLanguages {
      rust = {
        language-servers = [
          "rust-analyzer"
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
      html = {
        formatter = {
          command = lib.getExe pkgs.djlint;
          args = ["--reformat" "-"];
        };
        language-servers = [
          "djlint"
          "tailwindcss-language-server"
          "emmet-language-server"
          "hx-lsp"
        ];
        auto-pairs = {
          "<" = ">";
        };
      };
      css = {
        language-servers = [
          {
            name = "vscode-css-languageserver";
            except-features = ["format"];
          }
          "biome"
          "tailwindcss-language-server"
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
      yaml = {
        language-servers = [
          "yaml-language-server"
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
