{
  flake.homeModules.librewolf = {
    config,
    lib,
    ...
  }: {
    options.prefs.librewolf.profile = {
      devTools = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.librewolf.profile;
      profileName = "profile0";
    in {
      stylix.targets.librewolf = {
        profileNames = [profileName];
        colorTheme.enable = true;
      };

      programs.librewolf.profiles = {
        ${profileName} = {
          isDefault = true;
          extensions = {
            packages = lib.mkForce [];
            settings."FirefoxColor@mozilla.com".force = true;
          };
          settings = {
            "browser.download.always_ask_before_handling_new_types" = false;
            "browser.newtabpage.enabled" = false;
            "browser.search.separatePrivateDefault" = false;
            "browser.startup.page" = 0;
            "browser.tabs.closeWindowWithLastTab" = false;
            "browser.toolbars.bookmarks.visibility" = "never";
            "browser.translations.automaticallyPopup" = false;
            "browser.warnOnQuitShortcut" = false;

            "devtools.chrome.enabled" = cfg.devTools;
            "devtools.debugger.remote-enabled" = cfg.devTools;
            "devtools.toolbox.host" = "right";
            "devtools.toolbox.sidebar.width" = 400;

            "general.autoScroll" = true;

            "middlemouse.paste" = false;
            "places.history.enabled" = false;

            "privacy.fingerprintingProtection" = true;
            "privacy.fingerprintingProtection.overrides" = "+AllTargets,-CSSPrefersColorScheme";
            "privacy.resistFingerprinting" = false;

            "sidebar.main.tools" = "";
            "sidebar.new-sidebar.has-used" = true;
            "sidebar.verticalTabs" = true;
            "sidebar.visibility" = "";

            "widget.use-xdg-desktop-portal.file-picker" = 1;
          };
        };
      };
    };
  };
}
