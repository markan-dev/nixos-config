{
  flake.homeModules.sunsetr = {
    lib,
    pkgs,
    ...
  }: {
    user-service.sunsetr = lib.getExe pkgs.sunsetr;

    home.packages = with pkgs; [
      sunsetr
    ];

    xdg.configFile."sunsetr/sunsetr.toml".source =
      pkgs.writers.writeTOML "sunsetr.toml"
      {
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
