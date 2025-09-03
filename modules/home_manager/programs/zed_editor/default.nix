{
  lib,
  config,
  pkgs,
  inputs,
  ...
}:
let
  cfg = config.custom.programs.zed-editor;
in
{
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
    programs.zed-editor.enable = true;

    home.packages = with pkgs; [
      package-version-server

      nil
      nixd

      nodejs

      inputs.fenix.packages.${system}.complete.toolchain
    ];

    home.sessionVariables = {
      RUST_SRC_PATH = "${pkgs.rust.packages.stable.rustPlatform.rustLibSrc}";
    };
  };
}
