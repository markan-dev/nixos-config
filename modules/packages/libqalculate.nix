{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.libqalculate = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.libqalculate;

      flags = {
        "--set" = "autocalc";
      };
    };
  };
}
