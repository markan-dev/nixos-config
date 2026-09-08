{self, ...}: {
  flake.homeModules.yazi = {
    lib,
    pkgs,
    config,
    ...
  }: {
    options.prefs.yazi.opener = {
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

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
      cfg = config.prefs.yazi.opener;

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
      programs.yazi.settings.opener = mkOpeners {
        edit = {
          run = "${cfg.editor} %s";
          desc = "Edit";
        };
        blocking_edit = {
          run = "${cfg.terminalEditor} %s";
          block = true;
          orphan = false;
        };
        terminal = {
          run = "${cfg.terminal} %s";
          desc = "Terminal";
        };
        git_cli = {
          run = "${cfg.gitCli} %s";
          desc = "Git CLI";
        };
        create_zip = {
          run = "${cfg.terminal} -e ${lib.getExe pkgs'.create-zip} %s";
          desc = "Create ZIP";
        };
        extract = {
          run = "ya pub extract --list %s";
          desc = "Extract here";
        };
        select_app = {
          run = "${lib.getExe pkgs'.xdg-open} %s";
          desc = "Select app";
        };
        play_video = {
          run = "${cfg.videoPlayer} %s";
          desc = "Play";
        };
        play_audio = {
          run = "${cfg.audioPlayer} %s";
          desc = "Play";
        };
        view_image = {
          run = "${cfg.imageViewer} %s";
          desc = "View";
        };
        edit_image = {
          run = "${cfg.imageEditor} %s";
          desc = "Edit";
        };
        view_document = {
          run = "${cfg.documentViewer} %s";
          desc = "View";
        };
        web_browser = {
          run = "${cfg.webBrowser} %s";
          desc = "Browser";
        };
        reveal = {
          run = ''${cfg.terminal} -d "$(dirname "%s1")"'';
          desc = "Reveal";
        };
      };
    };
  };
}
