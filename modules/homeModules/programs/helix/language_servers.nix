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
        phpantom-lsp = {
          command = lib.getExe pkgs.phpantom-lsp;
        };
        marksman = {
          command = lib.getExe pkgs.marksman;
        };
        mpls = {
          command = lib.getExe pkgs.mpls;
          args = ["--theme" "dark"];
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
    };
  };
}
