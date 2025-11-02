{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.neovim;
in {
  options.custom.programs.neovim = {
    enable = lib.mkEnableOption "neovim";
  };

  config = lib.mkIf cfg.enable {
    programs.neovim = {
      enable = true;
      extraConfig = ''
        set number relativenumber
      '';
    };

    home.packages = with pkgs; [
      llvmPackages_latest.clang
      llvmPackages_latest.libcxx
      llvmPackages_latest.libllvm
      llvmPackages_latest.lldb
    ];
  };
}
