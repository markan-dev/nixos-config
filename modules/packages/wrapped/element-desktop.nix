{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.element-desktop = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.element-desktop;

      flagSeparator = "=";
      flags = {
        "--password-store" = "gnome-libsecret";
      };
    };
  };
}
