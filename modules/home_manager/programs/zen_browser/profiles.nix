{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.zen-browser;
in {
  config = lib.mkIf cfg.enable {
    xdg.configFile."zen/profiles.ini".text = ''
      [General]
      StartWithLastProfile=1
      Version=2

      [Profile0]
      Default=1
      IsRelative=1
      Name=${cfg.profileName}
      Path=${cfg.profileName}
    '';
  };
}
