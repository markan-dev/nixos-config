{
  flake.homeModules.librewolf = {lib, ...}: let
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

        userChrome = ''
          .browser-toolbar > * #alltabs-button {
            display: none;
          }

          .browser-toolbar > * #new-tab-button {
            display: none;
          }
        '';

        settings = {
          "browser.download.always_ask_before_handling_new_types" = false;
          "browser.newtabpage.enabled" = false;
          "browser.search.separatePrivateDefault" = false;
          "browser.sessionstore.resume_from_crash" = false;
          "browser.startup.page" = 0;
          "browser.tabs.closeWindowWithLastTab" = false;
          "browser.toolbars.bookmarks.visibility" = "never";
          "browser.translations.automaticallyPopup" = false;
          "browser.warnOnQuitShortcut" = false;

          "devtools.toolbox.host" = "right";
          "devtools.toolbox.sidebar.width" = 400;

          "general.autoScroll" = true;

          "middlemouse.paste" = false;
          "places.history.enabled" = false;

          "privacy.fingerprintingProtection" = true;
          "privacy.fingerprintingProtection.overrides" = "+AllTargets,-CSSPrefersColorScheme";
          "privacy.resistFingerprinting" = false;

          "sidebar.animation.expand-on-hover.delay-duration-ms" = 0;
          "sidebar.animation.expand-on-hover.duration-ms" = 0;
          "sidebar.main.tools" = "";
          "sidebar.new-sidebar.has-used" = true;
          "sidebar.verticalTabs" = true;
          "sidebar.visibility" = "expand-on-hover";

          "widget.use-xdg-desktop-portal.file-picker" = 1;
        };
      };
    };
  };
}
