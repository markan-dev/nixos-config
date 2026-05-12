{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.helix = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.helix;

      extraPackages = with pkgs; [
        wl-clipboard
      ];
    };
  };
}
