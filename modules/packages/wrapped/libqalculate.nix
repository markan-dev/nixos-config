{
  perSystem = {pkgs, ...}: {
    packages.libqalculate = pkgs.libqalculate.overrideAttrs {
      commandLineArgs = [
        "--set autocalc"
      ];
    };
  };
}
