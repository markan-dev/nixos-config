{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.yazi = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.yazi;

      runtimePkgs = with pkgs; [
        nushell
        ueberzugpp
      ];
    };
  };
}
