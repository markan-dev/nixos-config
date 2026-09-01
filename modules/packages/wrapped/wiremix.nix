{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.wiremix = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.wiremix;

      flags = {
        "--tab" = "output";
      };
    };
  };
}
