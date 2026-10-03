{
  flake.homeModules.yazi = {
    lib,
    config,
    ...
  }: {
    options.prefs.yazi.opener = {
      audioPlayer = lib.mkOption {};
      createZip = lib.mkOption {};
      defaultOpener = lib.mkOption {};
      documentViewer = lib.mkOption {};
      editor = lib.mkOption {};
      gitViewer = lib.mkOption {};
      imageEditor = lib.mkOption {};
      imageViewer = lib.mkOption {};
      reveal = lib.mkOption {};
      terminal = lib.mkOption {};
      terminalEditor = lib.mkOption {};
      videoPlayer = lib.mkOption {};
      webBrowser = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.yazi.opener;

      mkOpeners = builtins.mapAttrs (
        _: {
          run,
          desc ? "",
          orphan ? true,
          block ? false,
        }: [
          {
            run = "${run} %s";
            inherit desc orphan block;
          }
        ]
      );
    in {
      programs.yazi.settings.opener = mkOpeners {
        edit = {
          run = cfg.editor;
          desc = "Edit";
        };
        blocking_edit = {
          run = cfg.terminalEditor;
          block = true;
          orphan = false;
        };
        git = {
          run = cfg.gitViewer;
          desc = "Git";
        };
        create_zip = {
          run = cfg.createZip;
          desc = "Zip";
        };
        extract = {
          run = "ya pub extract --list";
          desc = "Extract";
        };
        default = {
          run = cfg.defaultOpener;
          desc = "Default";
        };
        play_video = {
          run = cfg.videoPlayer;
          desc = "Play";
        };
        play_audio = {
          run = cfg.audioPlayer;
          desc = "Play";
        };
        view_image = {
          run = cfg.imageViewer;
          desc = "View";
        };
        edit_image = {
          run = cfg.imageEditor;
          desc = "Edit";
        };
        view_document = {
          run = cfg.documentViewer;
          desc = "View";
        };
        web_browser = {
          run = cfg.webBrowser;
          desc = "Browser";
        };
        reveal = {
          run = cfg.reveal;
          desc = "Reveal";
        };
      };
    };
  };
}
