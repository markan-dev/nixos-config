{
  lib,
  config,
  ...
}:
with builtins; let
  cfg = config.custom.programs.yazi;
  global = config.custom.global;
  mkOpeners = mapAttrs (
    _: {
      run,
      desc ? "",
      orphan ? true,
      block ? false,
    }: [{inherit desc orphan run block;}]
  );
in {
  programs.yazi.settings.opener = with global.cmd;
    lib.mkIf cfg.enable
    (
      mkOpeners {
        edit = {
          run = "${editor} %s";
          desc = "Edit";
        };
        blocking_edit = {
          run = "${terminalEditor} %s";
          block = true;
          orphan = false;
        };
        terminal = {
          run = "${terminal} -e %s";
          desc = "Terminal";
        };
        git_cli = {
          run = "${gitCli} %s";
          desc = "Git CLI";
        };
        create_zip = {
          run = "${terminal} -e ${createZip} %s1";
          desc = "Create ZIP";
        };
        extract = {
          run = "ya pub extract --list %s";
          desc = "Extract here";
        };
        select_app = {
          run = "xdg-open %s";
          desc = "Select app";
        };
        play_video = {
          run = "${videoPlayer} %s";
          desc = "Play";
        };
        play_audio = {
          run = "${audioPlayer} %s";
          desc = "Play";
        };
        view_image = {
          run = "${imageViewer} %s";
          desc = "View";
        };
        edit_image = {
          run = "${imageEditor} %s";
          desc = "Edit";
        };
        view_document = {
          run = "${documentViewer} %s";
          desc = "View";
        };
        web_browser = {
          run = "${webBrowser} %s";
          desc = "Browser";
        };
        reveal = {
          run = ''${terminal} -d "$(dirname "%s1")"'';
          desc = "Reveal";
        };
      }
    );
}
