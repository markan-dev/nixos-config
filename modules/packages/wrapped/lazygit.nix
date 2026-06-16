{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.lazygit = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.lazygit;

      runtimePkgs = with pkgs; [
        wl-clipboard
      ];
    };
  };
}
