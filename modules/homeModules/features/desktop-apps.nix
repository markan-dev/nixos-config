{
  flake.homeModules.desktop-apps = {
    config,
    lib,
    ...
  }: {
    options.prefs.desktopApps = {
      default = {
        audioPlayer = lib.mkOption {};
        documentViewer = lib.mkOption {};
        editor = lib.mkOption {};
        fileExplorer = lib.mkOption {};
        imageViewer = lib.mkOption {};
        videoPlayer = lib.mkOption {};
        webBrowser = lib.mkOption {};
      };
      hidden = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.desktopApps;

      mkDesktopEntries = builtins.mapAttrs (
        name: exec: {
          inherit name;
          exec = "${exec} %U";
          noDisplay = true;
        }
      );

      mkHiddenDesktopEntries = entries:
        entries
        |> map (name: {
          inherit name;
          value = {
            name = "Hidden";
            noDisplay = true;
          };
        })
        |> lib.listToAttrs;

      mkDefaultApps = lib.mapAttrs (_: app: "${app}.desktop");
    in {
      xdg = {
        desktopEntries = lib.mergeAttrsList [
          (with cfg.default;
            mkDesktopEntries {
              "audioPlayer" = audioPlayer;
              "documentViewer" = documentViewer;
              "editor" = editor;
              "fileExplorer" = fileExplorer;
              "imageViewer" = imageViewer;
              "videoPlayer" = videoPlayer;
              "webBrowser" = webBrowser;
            })
          (mkHiddenDesktopEntries cfg.hidden)
        ];

        mimeApps = {
          enable = true;
          defaultApplications = mkDefaultApps {
            "application/json" = "editor";
            "application/pdf" = "documentViewer";
            "application/toml" = "editor";
            "application/xhtml+xml" = "webBrowser";
            "application/xml" = "editor";
            "application/yaml" = "editor";
            "audio/*" = "audioPlayer";
            "image/*" = "imageViewer";
            "image/gif" = "webBrowser";
            "inode/directory" = "fileExplorer";
            "text/*" = "editor";
            "text/html" = "webBrowser";
            "video/*" = "videoPlayer";
            "x-scheme-handler/http*" = "webBrowser";
          };
        };
      };
    };
  };
}
