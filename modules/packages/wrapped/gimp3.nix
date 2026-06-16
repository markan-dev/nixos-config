{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.gimp3 = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.gimp3-with-plugins.overrideAttrs (_: {
        __structuredAttrs = false;
      });
    };
  };
}
