{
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
      mkDesktopEntries = builtins.mapAttrs (
        name: exec: {
          inherit name;
          exec = "${exec} %U";
        }
      );
      mkDefaultApps = builtins.mapAttrs (
        mime: openers:
          lib.concatStringsSep ";" (
            map (opener: "${opener}.desktop") openers
          )
      );
    in {
      home.packages = with pkgs; [
        handlr-regex
        (writeShellScriptBin "xdg-open" ''handlr open "$@"'')
      ];

      xdg = {
        desktopEntries = mkDesktopEntries config.prefs.defaultApps;

        configFile."handlr/handlr.toml".text = ''
          enable_selector = true
          selector = "${lib.getExe pkgs.wofi}"
          term_exec_args = "-e"
        '';

        mimeApps = {
          enable = true;
          defaultApplications = mkDefaultApps {
            "application/pdf" = [
              "documentViewer"
              "webBrowser"
            ];
            "application/xhtml+xml" = [
              "editor"
              "webBrowser"
            ];
            "audio/*" = [
              "audioPlayer"
              "webBrowser"
            ];
            "image/*" = [
              "imageViewer"
              "imageEditor"
              "webBrowser"
            ];
            "video/*" = [
              "videoPlayer"
              "webBrowser"
            ];
            "inode/directory" = [
              "audioPlayer"
              "fileExplorer"
              "gitCli"
              "imageViewer"
              "videoPlayer"
            ];
            "text/*" = [
              "editor"
            ];
            "text/html" = [
              "editor"
              "webBrowser"
            ];
            "x-scheme-handler/*" = [
              "webBrowser"
            ];
            "*/*" = ["terminal"];
          };
        };
      };
    };
  };
}
