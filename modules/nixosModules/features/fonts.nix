{
  flake.nixosModules.fonts = {pkgs, ...}: {
    fonts.packages = with pkgs; [
      liberation_ttf
      noto-fonts
    ];
  };
}
