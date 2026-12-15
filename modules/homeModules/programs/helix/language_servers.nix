{
  flake.homeModules.helix = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs.helix.language-servers = {
      flakeDir = lib.mkOption {};
      hostNames = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.helix.language-servers;

      mkHostNames = map (
        name: "path:${cfg.flakeDir}#nixosConfigurations.${name}.options"
      );
    in {
      programs.helix.languages.language-server = {
        bash-language-server = {
          command = lib.getExe pkgs.bash-language-server;
        };
        djlint = {
          command = lib.getExe pkgs.djlint;
          args = ["--lsp"];
        };
        biome = {
          command = lib.getExe pkgs.biome;
          args = ["lsp-proxy"];
        };
        clangd = {
          command = lib.getExe' pkgs.clang-tools "clangd";
          args = ["-background-index" "-compile-commands-dir=build"];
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
          args = ["--theme" "dark" "--code-style" "onedark"];
        };
        nu-lint = {
          command = lib.getExe pkgs.nu-lint;
          args = ["--lsp"];
        };
        neocmakelsp = {
          command = lib.getExe pkgs.neocmakelsp;
          args = ["stdio"];
        };
        nixd = {
          command = lib.getExe pkgs.nixd;
          config.nixd = {
            nixpkgs.expr = ''import (builtins.getFlake "path:${cfg.flakeDir}").inputs.nixpkgs {}'';
            options = {
              enable = true;
              target.installable = mkHostNames cfg.hostNames;
            };
          };
        };
        tailwindcss-language-server = {
          command = lib.getExe pkgs.tailwindcss-language-server;
          args = ["--stdio"];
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
          config.check.command = "clippy";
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
              executable = lib.getExe pkgs.texlivePackages.latexmk;
              args = [
                "-pdflatex"
                "--output-directory=build"
                "%f"
              ];
            };
          };
        };
        ty = {
          command = lib.getExe pkgs.ty;
          args = ["server"];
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
        };
        yaml-language-server = {
          command = lib.getExe pkgs.yaml-language-server;
        };
      };
    };
  };
}
