{
  lib,
  config,
  ...
}:
with builtins; let
  cfg = config.custom.programs.yazi;
  global = config.custom.global;

  mkOpeners = openers:
    mapAttrs (
      _: {
        cmd,
        desc ? "",
        block ? false,
      }: [
        {
          inherit desc block;
          run = ''${cmd} "$@"'';
          orphan = true;
        }
      ]
    )
    openers;
in {
  config = lib.mkIf cfg.enable {
    programs.yazi.settings.opener = with global.cmd;
      mkOpeners {
        play = {
          cmd = defaultAppOpener;
          desc = "Play";
        };
        open = {
          cmd = defaultAppOpener;
          desc = "Open";
        };
        edit = {
          cmd = editor;
          desc = "Edit";
        };
        bulk-rename = {
          cmd = rawEditor;
          block = true;
        };
        reveal = {
          cmd = reveal;
          desc = "Reveal";
        };
        edit_as_sudo = {
          cmd = "${terminal} sudo ${rawEditor}";
          desc = "Edit As Sudo";
        };
        graphic_editor = {
          cmd = graphicEditor;
          desc = "Graphic Editor";
        };
        video_player = {
          cmd = videoPlayer;
          desc = "Video Player";
        };
        audio_player = {
          cmd = audioPlayer;
          desc = "Audio Player";
        };
        image_viewer = {
          cmd = imageViewer;
          desc = "Image Viewer";
        };
        terminal = {
          cmd = terminal;
          desc = "Terminal";
        };
        git_cli = {
          cmd = gitCli;
          desc = "Git CLI";
        };
        create_zip = {
          cmd = "${terminal} -T 'Creating zip archive' ${createZip}";
          desc = "Create ZIP";
        };
        execute = {
          cmd = "";
          desc = "Execute";
        };
      };
  };
}
