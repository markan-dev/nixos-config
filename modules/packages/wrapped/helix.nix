{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.helix = inputs.wrapper-modules.wrappers.helix.wrap {
      inherit pkgs;

      runtimePkgs = with pkgs; [
        wl-clipboard
      ];
    };
  };
}
