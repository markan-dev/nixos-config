{
  flake.homeModules.sunsetr = {pkgs, ...}: let
    toml = pkgs.formats.toml {};
  in {
    home.packages = with pkgs; [
      sunsetr
    ];

    xdg.configFile."sunsetr/sunsetr.toml".source = toml.generate "sunsetr.toml" {
      transition_mode = "finish_by";
      sunrise = "06:00:00";
      sunset = "22:00:00";
      transition_duration = 5;
      night_temp = 3300;
      night_gamma = 90;
      day_temp = 6500;
      day_gamma = 100;
    };
  };
}
