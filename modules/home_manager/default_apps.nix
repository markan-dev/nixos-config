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
        "application/*" = ["terminal"];
        "application/pdf" = ["document_viewer"];
        "application/xhtml+xml" = ["web_browser"];
        "audio/*" = ["audio_player"];
        "image/*" = ["image_viewer"];
        "inode/directory" = [
          "audio_player"
          "file_explorer"
          "git_cli"
          "image_viewer"
          "terminal"
          "video_player"
        ];
        "text/*" = ["editor" "terminal"];
        "text/html" = ["web_browser"];
        "video/*" = ["video_player"];
        "x-scheme-handler/*" = ["web_browser"];
      };
    };
  };
}
