{
  flake.homeModules.keepassxc = {
    lib,
    pkgs,
    ...
  }: let
    configFileName = "keepassxc.ini";
    configDir = ".config/keepassxc";
    config = pkgs.writeText configFileName (lib.generators.toINI {} {
      General = {
        ConfigVersion = 2;
        MinimizeAfterUnlock = true;
      };
      Browser = {
        AlwaysAllowAccess = true;
        AlwaysAllowUpdate = true;
        Enabled = true;
        HttpAuthPermission = true;
      };
      GUI = {
        ApplicationTheme = "dark";
        CompactMode = true;
        MinimizeOnClose = true;
        MinimizeToTray = true;
        ShowTrayIcon = true;
        TrayIconAppearance = "monochrome-light";
      };
      PasswordGenerator = {
        Length = 64;
      };
      Security = {
        ClearClipboard = false;
        IconDownloadFallback = true;
        LockDatabaseIdle = false;
      };
    });
  in {
    programs.keepassxc = {
      enable = true;
    };

    home.activation.keepassxc = lib.hm.dag.entryAfter ["writeBoundary"] ''
      mkdir -p "${configDir}"
      cp -f "${config}" "${configDir}/${configFileName}"
    '';
  };
}
