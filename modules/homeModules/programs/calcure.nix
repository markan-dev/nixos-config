{
  flake.homeModules.calcure = {
    lib,
    pkgs,
    ...
  }: let
    serializeValue = value:
      if builtins.isBool value
      then
        if value
        then "Yes"
        else "No"
      else toString value;

    mkConfigSection = section: config:
      lib.concatLists [
        ["[${lib.toSentenceCase section}]"]
        (
          lib.mapAttrsToList (
            option: value: "${option} = ${serializeValue value}"
          )
          config
        )
      ];

    mkConfig = config:
      config
      |> lib.mapAttrsToList mkConfigSection
      |> lib.concatLists
      |> lib.concatLines;
  in {
    home.packages = with pkgs; [
      calcure
    ];

    xdg.configFile."calcure/config.ini".text = mkConfig {
      parameters = {
        ask_confirmations = false;
        ask_confirmation_to_quit = false;
        holiday_country = "Poland";
        split_screen = false;
        journal_header = "TO-DO";
      };
    };
  };
}
