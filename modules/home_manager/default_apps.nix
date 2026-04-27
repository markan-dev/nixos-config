{
  lib,
  config,
  ...
}:
with builtins; let
  cfg = config.custom.defaultApps;
  global = config.custom.global;
in {
  options.custom.defaultApps = {
    enable = lib.mkEnableOption "defaultApps";
  };

  config = lib.mkIf cfg.enable {
    xdg.desktopEntries = with global.cmd; let
      mkDesktopEntries = mapAttrs (name: exec: {
        inherit name;
        exec = "${exec} %U";
      });
    in
      mkDesktopEntries {
        "audio_player" = audioPlayer;
        "document_viewer" = documentViewer;
        "editor" = editor;
        "file_explorer" = fileExplorer;
        "git_cli" = gitCli;
        "image_viewer" = imageViewer;
        "image_editor" = imageEditor;
        "terminal" = terminal;
        "video_player" = videoPlayer;
        "web_browser" = webBrowser;
      };

    xdg.mimeApps = with builtins; let
      mkDefaultApps = mapAttrs (
        mime: openers:
          lib.concatStringsSep ";" (
            map (opener: "${opener}.desktop") openers
          )
      );
    in {
      enable = true;
      defaultApplications = mkDefaultApps {
        "application/pdf" = [
          "document_viewer"
          "web_browser"
        ];
        "application/xhtml+xml" = [
          "editor"
          "web_browser"
        ];
        "audio/*" = [
          "audio_player"
          "web_browser"
        ];
        "image/*" = [
          "image_viewer"
          "image_editor"
          "web_browser"
        ];
        "video/*" = [
          "video_player"
          "web_browser"
        ];
        "inode/directory" = [
          "audio_player"
          "file_explorer"
          "git_cli"
          "image_viewer"
          "video_player"
        ];
        "text/*" = [
          "editor"
        ];
        "text/html" = [
          "editor"
          "web_browser"
        ];
        "x-scheme-handler/*" = [
          "web_browser"
        ];
        "*/*" = ["terminal"];
      };
    };
  };
}
