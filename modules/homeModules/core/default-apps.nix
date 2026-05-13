{self, ...}: {
  flake.homeModules.default-apps = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs = {
      defaultApps = {
        audioPlayer = lib.mkOption {};
        documentViewer = lib.mkOption {};
        editor = lib.mkOption {};
        fileExplorer = lib.mkOption {};
        gitCli = lib.mkOption {};
        imageViewer = lib.mkOption {};
        imageEditor = lib.mkOption {};
        terminal = lib.mkOption {};
        videoPlayer = lib.mkOption {};
        webBrowser = lib.mkOption {};
      };
    };

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

      mkDesktopEntries = builtins.mapAttrs (
        name: exec: {
          inherit name;
          exec = "${exec} %U";
          noDisplay = true;
        }
      );

      mkDefaultApps = builtins.mapAttrs (
        _: openers:
          openers
          |> map (opener: "${opener}.desktop")
          |> lib.concatStringsSep ";"
      );
    in {
      home.packages = [
        (pkgs.writeShellScriptBin "xdg-open" (lib.getExe pkgs'.handlr-regex))
      ];

      xdg = {
        desktopEntries = with config.prefs.defaultApps;
          mkDesktopEntries {
            "Audio Player" = audioPlayer;
            "Document Viewer" = documentViewer;
            "Editor" = editor;
            "File Explorer" = fileExplorer;
            "Git CLI" = gitCli;
            "Image Viewer" = imageViewer;
            "Image Editor" = imageEditor;
            "Terminal" = terminal;
            "Video Player" = videoPlayer;
            "Web Browser" = webBrowser;
          };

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
              "Audio Player"
              "File Explorer"
              "Git CLI"
              "Image Viewer"
              "Video Player"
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
            "*/*" = [
              "Terminal"
            ];
          };
        };
      };
    };
  };
}
