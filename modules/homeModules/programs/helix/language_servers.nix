{self, ...}: {
  flake.homeModules.helix = {
    lib,
    osConfig,
    pkgs,
    ...
  }: {
    programs.helix.languages.language-server = {
      nil = {
        command = lib.getExe pkgs.nil;
      };
      nixd = {
        command = lib.getExe pkgs.nixd;
        config = {
          nixd = {
            config.nixd = let
              flake = ''(builtins.getFlake "${toString self}")'';
              nixosOpts = "${flake}.nixosConfigurations.${osConfig.networking.hostName}.options";
            in {
              nixpkgs.expr = "import ${flake}.inputs.nixpkgs { }";
              options = {
                nixos.expr = nixosOpts;
                home-manager.expr = "${nixosOpts}.home-manager.users.type.getSubOptions []";
              };
            };
          };
        };
      };
      harper-ls = {
        command = lib.getExe pkgs.harper;
        args = ["--stdio"];
        config.harper-ls = {
          linters = {
            SentenceCapitalization = false;
            Spaces = false;
          };
          markdown = {
            IgnoreLinkTitle = true;
          };
          diagnosticSeverity = "warning";
        };
      };
      scls = {
        command = lib.getExe pkgs.simple-completion-language-server;
        config = {
          feature_snippets = true;
        };
      };
      rust-analyzer = {
        config = {
          check.command = "clippy";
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
      ruff = {
        command = lib.getExe pkgs.ruff;
        args = ["server"];
      };
      marksman = {
        command = lib.getExe pkgs.marksman;
      };
      rumdl = {
        command = lib.getExe pkgs.rumdl;
        args = ["server"];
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
      taplo = {
        command = lib.getExe pkgs.taplo;
        args = ["lsp" "stdio"];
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
      neocmakelsp = {
        command = lib.getExe pkgs.neocmakelsp;
        args = ["stdio"];
      };
      clangd = {
        args = [
          "-background-index"
          "-compile-commands-dir=build"
        ];
      };
      bash-language-server = {
        command = lib.getExe pkgs.bash-language-server;
      };
      superhtml = {
        command = lib.getExe pkgs.superhtml;
      };
      emmet-language-server = {
        command = lib.getExe pkgs.emmet-language-server;
        args = ["--stdio"];
      };
      biome = {
        command = lib.getExe pkgs.biome;
        args = ["lsp-proxy"];
      };
      typescript-language-server = {
        command = lib.getExe pkgs.typescript-language-server;
      };
      dockerfile-language-server = {
        command = lib.getExe pkgs.dockerfile-language-server;
        args = ["--stdio"];
      };
      docker-compose-language-service = {
        command = lib.getExe pkgs.docker-compose-language-service;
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
            args = [
              "--synctex-forward"
              "%l:%c:%f"
              "%p"
            ];
          };
          build = {
            auxDirectory = "build";
            logDirectory = "build";
            pdfDirectory = "build";
            forwardSearchAfter = true;
            onSave = true;
            executable = lib.getExe pkgs.tectonic;
            args = [
              "-X"
              "compile"
              "--synctex"
              "--keep-logs"
              "--keep-intermediates"
              "--outdir=build"
              "%f"
            ];
          };
        };
      };
    };
  };
}
