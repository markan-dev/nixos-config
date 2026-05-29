{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.helix = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.helix;

      runtimePkgs = with pkgs; [
        wl-clipboard
      ];
    };
  };
}
