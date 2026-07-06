{
  flake.homeModules.calcure = {
    lib,
    pkgs,
    ...
  }: {
    home.packages = with pkgs; [
      calcure
    ];

    xdg.configFile."calcure/config.ini".text = lib.generators.toINI {} {
      Parameters = {
        ask_confirmations = false;
        ask_confirmation_to_quit = false;
        holiday_country = "Poland";
        split_screen = false;
        journal_header = "TO-DO";
      };
    };
  };
}
