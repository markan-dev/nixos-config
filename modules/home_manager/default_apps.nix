{ lib, config, ... }:
let
  cfg = config.custom.defaultApps;
  cmd = config.custom.global.cmd;
  mkDesktopEntry = name: exec: { inherit name exec; };
in
{
  options.custom.defaultApps = {
    enable = lib.mkEnableOption "defaultApps";
  };

  config =
    with builtins;
    lib.mkIf cfg.enable {
      xdg.desktopEntries =
        with cmd;
        mapAttrs mkDesktopEntry {
          "documentViewer" = documentViewer;
          "audioPlayer" = audioPlayer;
          "videoPlayer" = videoPlayer;
          "editor" = editor;
          "fileExplorer" = fileExplorer;
          "webBrowser" = webBrowser;
          "imageViewer" = imageViewer;
        };

      xdg.mimeApps = {
        enable = true;
        defaultApplications = {
          "application/pdf" = "documentViewer.desktop";
          "audio/*" = "audioPlayer.desktop";
          "video/*" = "videoPlayer.desktop";
          "image/*" = "imageViewer.desktop";
          "text/*" = "editor.desktop";
          "inode/directory" = "fileExplorer.desktop";
          "text/html" = "webBrowser.desktop";
          "application/xhtml+xml" = "webBrowser.desktop";
          "x-scheme-handler/*" = "webBrowser.desktop";
        };
      };
    };
}
