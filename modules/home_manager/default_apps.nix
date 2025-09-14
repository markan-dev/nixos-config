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
