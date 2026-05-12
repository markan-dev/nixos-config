{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.hyprpicker = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.hyprpicker;

      extraPackages = with pkgs; [
        wl-clipboard
      ];

      flags = {
        "--autocopy" = null;
      };
    };
  };
}
