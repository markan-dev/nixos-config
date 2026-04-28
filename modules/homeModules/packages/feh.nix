{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.feh = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.feh;
      flags = {
        "-d" = null;
        "-." = null;
      };
    };
  };
}
