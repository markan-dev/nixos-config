{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.wiremix = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.wiremix;
      flags = {
        "-m" = "100";
        "--enforce-max-volume" = null;
        "-v" = null;
        "output" = null;
      };
    };
  };
}
