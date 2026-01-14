{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.yazi;
in {
  programs.yazi.settings.plugin = lib.mkIf cfg.enable {
    prepend_fetchers = [
      {
        id = "git";
        url = "*";
        run = "git";
      }
      {
        id = "git";
        url = "*/";
        run = "git";
      }
    ];
  };
}
