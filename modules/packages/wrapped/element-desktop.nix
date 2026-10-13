{
  perSystem = {pkgs, ...}: {
    packages.element-desktop = pkgs.element-desktop.overrideAttrs {
      commandLineArgs = [
        "--password-store=gnome-libsecret"
      ];
    };
  };
}
