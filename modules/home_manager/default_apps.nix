{
  lib,
  config,
  ...
}:
with builtins; let
  cfg = config.custom.defaultApps;
  global = config.custom.global;
  mkDesktopEntries = mapAttrs (name: exec: {
    inherit name;
    exec = "${exec} %U";
  });
in {
  options.custom.defaultApps = {
    enable = lib.mkEnableOption "defaultApps";
  };

  config = lib.mkIf cfg.enable {
    xdg.desktopEntries = with global.cmd;
      mkDesktopEntries {
        "audioPlayer" = audioPlayer;
        "documentViewer" = documentViewer;
        "editor" = editor;
        "fileExplorer" = fileExplorer;
        "imageViewer" = imageViewer;
        "terminal" = terminal;
        "videoPlayer" = videoPlayer;
        "webBrowser" = webBrowser;
      };

    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "application/pdf" = "documentViewer.desktop";
        "application/xhtml+xml" = "webBrowser.desktop";
        "audio/*" = "audioPlayer.desktop";
        "image/*" = "imageViewer.desktop";
        "inode/directory" = "fileExplorer.desktop;terminal.desktop";
        "text/*" = "editor.desktop";
        "text/html" = "webBrowser.desktop";
        "video/*" = "videoPlayer.desktop";
        "x-scheme-handler/*" = "webBrowser.desktop";
      };
    };
  };
}
