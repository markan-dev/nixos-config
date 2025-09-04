{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.yazi;
in {
  config = lib.mkIf cfg.enable {
    programs.yazi.settings.open.append_rules = [
      {
        mime = "text/*";
        use = "edit_as_sudo";
      }
      {
        mime = "image/*";
        use = "graphic_editor";
      }
      {
        mime = "application/*";
        use = "execute";
      }
      {
        mime = "*/*script";
        use = "terminal";
      }
      {
        mime = "*";
        use = [
          "zip"
          "terminal"
          "git"
        ];
      }
    ];
  };
}
