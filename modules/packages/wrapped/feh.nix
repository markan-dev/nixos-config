{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.feh = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.feh;

      addFlag = [
        "--draw-filename"
        "--scale-down"
      ];
    };
  };
}
