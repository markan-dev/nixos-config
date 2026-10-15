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
          force = true;
          packages = lib.mkForce [];
          settings = {
            "CanvasBlocker@kkapsner.de".settings = {
              allowWindowNameInFrames = true;
              audioFakeRate = "0.1%";
              audioNoiseLevel = "low";
              fakeMinimalScreenSize = false;
              ignoreFrequentColors = 3;
              isStillDefault = false;
              maxFakeSize = 0;
              minColors = 3;
              minFakeSize = 0;
              protectWindow = true;
              protectedCanvasPart = "input";
              rng = "persistent";
              showPresetsOnInstallation = false;
              storageVersion = 1;
              storePersistentRnd = true;
              urlSettings = [
                {
                  url = "jnn-pa.googleapis.com";
                  protectNavigator = false;
                }
              ];
            };
          };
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
