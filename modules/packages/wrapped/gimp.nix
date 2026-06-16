{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.gimp = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.gimp.overrideAttrs (_: {
        __structuredAttrs = false;
      });
    };
  };
}
