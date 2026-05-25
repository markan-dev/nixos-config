{
  flake.homeModules.helix = {
    lib,
    pkgs,
    ...
  }: {
    programs.helix.languages.language = [
      {
        name = "rust";
        auto-format = true;
        language-servers = ["scls" "rust-analyzer" "emmet-language-server"];
      }
      {
        name = "nix";
        auto-format = true;
        formatter.command = lib.getExe pkgs.alejandra;
        language-servers = ["scls" "nil" "nixd"];
      }
      {
        name = "python";
        auto-format = true;
        language-servers = ["ty" "ruff"];
      }
      {
        name = "markdown";
        auto-format = true;
        language-servers = ["marksman" "rumdl" "harper-ls"];
      }
      {
        name = "yaml";
        auto-format = true;
        language-servers = [
          "yaml-language-server"
          "docker-compose-language-service"
        ];
      }
      {
        name = "toml";
        auto-format = true;
        language-servers = ["taplo"];
      }
      {
        name = "json";
        auto-format = true;
        language-servers = [
          {
            name = "vscode-json-languageserver";
            except-features = ["format"];
          }
          "biome"
        ];
      }
      {
        name = "jsonc";
        auto-format = true;
        language-servers = [
          {
            name = "vscode-json-languageserver";
            except-features = ["format"];
          }
          "biome"
        ];
      }
      {
        name = "cpp";
        auto-format = true;
        language-servers = ["clangd"];
      }
      {
        name = "cmake";
        auto-format = true;
        formatter = {
          command = lib.getExe pkgs.gersemi;
          args = ["-"];
        };
        language-servers = ["neocmakelsp"];
      }
      {
        name = "bash";
        auto-format = true;
        formatter.command = lib.getExe pkgs.shfmt;
        language-servers = ["bash-language-server"];
      }
      {
        name = "html";
        auto-format = true;
        language-servers = [
          "superhtml"
          "emmet-language-server"
        ];
      }
      {
        name = "css";
        auto-format = true;
        language-servers = [
          {
            name = "vscode-css-languageserver";
            except-features = ["format"];
          }
          "biome"
        ];
      }
      {
        name = "javascript";
        auto-format = true;
        language-servers = [
          {
            name = "typescript-language-server";
            except-features = ["format"];
          }
          "biome"
        ];
      }
      {
        name = "jsx";
        auto-format = true;
        language-servers = [
          {
            name = "typescript-language-server";
            except-features = ["format"];
          }
          "biome"
          "emmet-language-server"
        ];
      }
      {
        name = "typescript";
        auto-format = true;
        language-servers = [
          {
            name = "typescript-language-server";
            except-features = ["format"];
          }
          "biome"
        ];
      }
      {
        name = "tsx";
        auto-format = true;
        language-servers = [
          {
            name = "typescript-language-server";
            except-features = ["format"];
          }
          "biome"
          "emmet-language-server"
        ];
      }
      {
        name = "dockerfile";
        auto-format = true;
        formatter.command = lib.getExe pkgs.dockerfmt;
        language-servers = ["dockerfile-language-server"];
      }
      {
        name = "latex";
        auto-format = true;
        formatter = {
          command = lib.getExe pkgs.tex-fmt;
          args = ["--stdin"];
        };
        language-servers = ["texlab"];
      }
    ];
  };
}
