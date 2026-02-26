{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.helix;
in {
  programs.helix.languages.language = lib.mkIf cfg.enable [
    {
      name = "rust";
      auto-format = true;
      language-servers = ["rust-analyzer" "harper-ls"];
    }
    {
      name = "nix";
      auto-format = true;
      formatter.command = lib.getExe pkgs.alejandra;
      language-servers = ["nil" "nixd" "harper-ls"];
    }
    {
      name = "python";
      auto-format = true;
      language-servers = ["ty" "ruff" "harper-ls"];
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
        "harper-ls"
      ];
    }
    {
      name = "toml";
      auto-format = true;
      language-servers = ["tombi" "harper-ls"];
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
        "harper-ls"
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
        "harper-ls"
      ];
    }
    {
      name = "cpp";
      auto-format = true;
      language-servers = ["clangd" "harper-ls"];
    }
    {
      name = "cmake";
      auto-format = true;
      formatter = {
        command = lib.getExe pkgs.gersemi;
        args = ["-"];
      };
      language-servers = ["neocmakelsp" "harper-ls"];
    }
    {
      name = "bash";
      auto-format = true;
      formatter.command = lib.getExe pkgs.shfmt;
      language-servers = ["bash-language-server" "harper-ls"];
    }
    {
      name = "html";
      auto-format = true;
      language-servers = [
        "superhtml"
        "emmet-language-server"
        "harper-ls"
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
        "harper-ls"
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
        "harper-ls"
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
        "harper-ls"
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
        "harper-ls"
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
        "harper-ls"
      ];
    }
    {
      name = "dockerfile";
      auto-format = true;
      formatter.command = lib.getExe pkgs.dockerfmt;
      language-servers = ["dockerfile-language-server"];
    }
  ];
}
