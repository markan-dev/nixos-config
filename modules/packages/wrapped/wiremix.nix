{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.wiremix = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.wiremix;

      addFlag = [
        "--enforce-max-volume"
      ];

      flags = {
        "--max-volume-percent" = "100";
        "--tab" = "output";
        "--tabs" = ["output" "input" "configuration"];
      };
    };
  };
}
