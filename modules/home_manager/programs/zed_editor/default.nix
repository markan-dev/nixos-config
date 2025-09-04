{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.zed-editor;
in {
  options.custom.programs.zed-editor = {
    enable = lib.mkEnableOption "zed-editor";
  };

  imports = [
    ./disable.nix
    ./extensions.nix
    ./keymaps.nix
    ./settings.nix
    ./theme.nix
  ];

  config = lib.mkIf cfg.enable {
    programs.zed-editor = {
      enable = true;

      extraPackages = with pkgs; [
        package-version-server
      ];
    };

    home.file.".config/zed/snippets" = {
      source = ./snippets;
    };

    custom.programs.fish.init = ["direnv hook fish | source"];

    programs.direnv = {
      enable = true;
      silent = true;
      config = {
        whitelist.prefix = [
          config.home.homeDirectory
        ];
      };
    };
  };
}
