{
  flake.homeModules.wiremix = {pkgs, ...}: let
    toml = pkgs.formats.toml {};
  in {
    home.packages = with pkgs; [
      wiremix
    ];

    xdg.configFile."wiremix/wiremix.toml".source = (
      toml.generate "wiremix.toml" {
        max_volume_percent = 100;
        enforce_max_volume = true;
        tab = "output";
      }
    );
  };
}
