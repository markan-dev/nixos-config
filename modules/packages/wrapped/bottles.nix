{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.bottles = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.bottles.override {
        removeWarningPopup = true;
      };
    };
  };
}
