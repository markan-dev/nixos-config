{
  flake.homeModules.yazi = {
    lib,
    config,
    ...
  }: let
    mkOpeners = builtins.mapAttrs (
      _: {
        run,
        desc ? "",
        orphan ? true,
        block ? false,
      }: [
        {
          inherit desc orphan run block;
        }
      ]
    );
  in {
    options.prefs = {
      yazi.openers = {
        gitCli = lib.mkOption {};
        createZip = lib.mkOption {};
        videoPlayer = lib.mkOption {};
        audioPlayer = lib.mkOption {};
        imageViewer = lib.mkOption {};
        imageEditor = lib.mkOption {};
        documentViewer = lib.mkOption {};
        webBrowser = lib.mkOption {};
      };
    };

    config = with config.prefs.yazi.openers; {
      programs.yazi.settings.opener = (
        mkOpeners {
          edit = {
            run = "$EDITOR %s";
            desc = "Edit";
          };
          blocking_edit = {
            run = "$EDITOR %s";
            block = true;
            orphan = false;
          };
          terminal = {
            run = "$TERMINAL -e %s";
            desc = "Terminal";
          };
          git_cli = {
            run = "${gitCli} %s";
            desc = "Git CLI";
          };
          create_zip = {
            run = "$TERMINAL -e ${createZip} %s1";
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
            run = ''$TERMINAL -d "$(dirname "%s1")"'';
            desc = "Reveal";
          };
        }
      );
    };
  };
}
