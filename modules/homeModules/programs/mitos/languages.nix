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
        language-servers = ["rust-analyzer"];
      };
      nix = {
        formatter.command = lib.getExe pkgs.alejandra;
        language-servers = ["nixd"];
      };
      python = {
        language-servers = ["ty" "ruff"];
      };
      markdown = {
        language-servers = ["marksman" "rumdl" "mpls"];
      };
      html = {
        formatter = {
          command = lib.getExe pkgs.djlint;
          args = ["--reformat" "-"];
        };
        language-servers = ["djlint" "tailwindcss-ls" "emmet-ls"];
        auto-pairs = {
          "<" = ">";
        };
      };
      css = {
        language-servers = ["vsc-css-ls" "tailwindcss-ls"];
      };
      yaml = {
        language-servers = ["yaml-ls"];
      };
      toml = {
        language-servers = ["tombi"];
      };
      nu = {
        formatter = {
          command = lib.getExe pkgs.nufmt;
          args = ["--stdin"];
        };
        language-servers = ["nu-lint"];
      };
      json = {
        language-servers = ["vsc-json-ls"];
      };
      jsonc = {
        language-servers = ["vsc-json-ls"];
      };
      cpp = {
        language-servers = ["clangd"];
      };
      c = {
        language-servers = ["clangd"];
      };
      cmake = {
        formatter = {
          command = lib.getExe pkgs.gersemi;
          args = ["-"];
        };
        language-servers = ["neocmakelsp"];
      };
      bash = {
        formatter.command = lib.getExe pkgs.shfmt;
        language-servers = ["bash-ls"];
      };
      latex = {
        formatter = {
          command = lib.getExe pkgs.tex-fmt;
          args = ["--stdin"];
        };
        language-servers = ["texlab"];
      };
    };
  };
}
