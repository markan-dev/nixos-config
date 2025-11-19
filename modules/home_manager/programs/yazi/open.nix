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
        name = "bulk-rename.txt";
        use = "bulk-rename";
      }
      {
        mime = "text/*";
        use = "edit_as_sudo";
      }
      {
        mime = "inode/directory";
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
        mime = "inode/directory";
        use = [
          "image_viewer"
          "audio_player"
          "video_player"
        ];
      }
      {
        mime = "*";
        use = [
          "git_cli"
          "terminal"
          "create_zip"
        ];
      }
    ];
  };
}
