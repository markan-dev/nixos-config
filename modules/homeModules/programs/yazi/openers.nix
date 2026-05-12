{self, ...}: {
  flake.homeModules.yazi = {
    lib,
    pkgs,
    config,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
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
        audioPlayer = lib.mkOption {};
        documentViewer = lib.mkOption {};
        editor = lib.mkOption {};
        gitCli = lib.mkOption {};
        imageEditor = lib.mkOption {};
        imageViewer = lib.mkOption {};
        terminal = lib.mkOption {};
        terminalEditor = lib.mkOption {};
        videoPlayer = lib.mkOption {};
        webBrowser = lib.mkOption {};
      };
    };

    config = let
      openers = config.prefs.yazi.openers;
      create-zip = lib.getExe pkgs'.create-zip;
    in {
      programs.yazi.settings.opener = (
        mkOpeners {
          edit = {
            run = "${openers.editor} %s";
            desc = "Edit";
          };
          blocking_edit = {
            run = "${openers.terminalEditor} %s";
            block = true;
            orphan = false;
          };
          terminal = {
            run = "${openers.terminal} -e %s";
            desc = "Terminal";
          };
          git_cli = {
            run = "${openers.gitCli} %s";
            desc = "Git CLI";
          };
          create_zip = {
            run = "${openers.terminal} -e ${create-zip} %s";
            desc = "Create ZIP";
          };
          extract = {
            run = "ya pub extract --list %s";
            desc = "Extract here";
          };
          select_app = {
            run = "${lib.getExe pkgs'.handlr-regex} %s";
            desc = "Select app";
          };
          play_video = {
            run = "${openers.videoPlayer} %s";
            desc = "Play";
          };
          play_audio = {
            run = "${openers.audioPlayer} %s";
            desc = "Play";
          };
          view_image = {
            run = "${openers.imageViewer} %s";
            desc = "View";
          };
          edit_image = {
            run = "${openers.imageEditor} %s";
            desc = "Edit";
          };
          view_document = {
            run = "${openers.documentViewer} %s";
            desc = "View";
          };
          web_browser = {
            run = "${openers.webBrowser} %s";
            desc = "Browser";
          };
          reveal = {
            run = ''${openers.terminal} -d "$(dirname "%s1")"'';
            desc = "Reveal";
          };
        }
      );
    };
  };
}
