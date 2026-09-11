{self, ...}: {
  flake.homeModules.default-apps = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs.defaultApps = {
      audioPlayer = lib.mkOption {};
      documentViewer = lib.mkOption {};
      editor = lib.mkOption {};
      fileExplorer = lib.mkOption {};
      gitViewer = lib.mkOption {};
      imageViewer = lib.mkOption {};
      imageEditor = lib.mkOption {};
      videoPlayer = lib.mkOption {};
      webBrowser = lib.mkOption {};
    };

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
      cfg = config.prefs.defaultApps;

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

      mkDefaultApps = builtins.mapAttrs (
        _: openers:
          openers
          |> map (opener: "${opener}.desktop")
          |> lib.concatStringsSep ";"
      );
    in {
      home.packages = [
        pkgs'.xdg-open
      ];

      xdg = {
        desktopEntries = lib.mergeAttrsList [
          (mkDesktopEntries {
            "Audio Player" = cfg.audioPlayer;
            "Document Viewer" = cfg.documentViewer;
            "Editor" = cfg.editor;
            "File Explorer" = cfg.fileExplorer;
            "Git Viewer" = cfg.gitViewer;
            "Image Viewer" = cfg.imageViewer;
            "Image Editor" = cfg.imageEditor;
            "Video Player" = cfg.videoPlayer;
            "Web Browser" = cfg.webBrowser;
          })
          (mkHiddenDesktopEntries [
            "cups"
            "kvantum"
            "kvantummanager"
            "nixos"
            "nixos-manual"
            "qt5"
            "qt5ct"
            "qt6"
            "qt6ct"
          ])
        ];

        mimeApps = {
          enable = true;
          defaultApplications = mkDefaultApps {
            "application/pdf" = [
              "Document Viewer"
              "Web Browser"
            ];
            "application/xhtml+xml" = [
              "Editor"
              "Web Browser"
            ];
            "audio/*" = [
              "Audio Player"
              "Web Browser"
            ];
            "image/*" = [
              "Image Viewer"
              "Image Editor"
              "Web Browser"
            ];
            "video/*" = [
              "Video Player"
              "Web Browser"
            ];
            "inode/directory" = [
              "File Explorer"
              "Git Viewer"
            ];
            "text/*" = [
              "Editor"
            ];
            "text/html" = [
              "Editor"
              "Web Browser"
            ];
            "x-scheme-handler/http*" = [
              "Web Browser"
            ];
          };
        };
      };
    };
  };
}
