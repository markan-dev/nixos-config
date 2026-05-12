{
  flake.homeModules.zen-browser = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      zen-browser.fontFamily = lib.mkOption {};
    };

    config = {
      xdg.configFile."zen/default/chrome/userChrome.css".text = with config.colorScheme.palette; ''
        :root {
          --custom-bg1: #${base00};
          --custom-bg2: #${base01};
          --custom-border: #${base04};
          --custom-primary: #${base0D};
          --custom-color: #${base07};
          --custom-bookmarks: #${base0C};
          --custom-extensions: #${base0C};
          --custom-proton-pass: #${base0E};
          --custom-canvasblocker: #${base0B};
          --custom-privacy-badger: #${base0A};
          --custom-ublock: #${base08};
          --custom-menu: #${base09};
          --custom-close: #${base09};
          --custom-stop: #${base08};
          --custom-font: ${config.prefs.zen-browser.fontFamily};
          --zen-primary-color: var(--custom-primary) !important;
        }

        #zen-browser-background {
          --zen-main-browser-background: var(--custom-bg1) !important;
        }

        ::selection {
          background-color: var(--custom-primary) !important;
          color: var(--custom-bg1) !important;
        }

        #main-window browser {
          background-color: transparent !important;
        }

        .browserSidebarContainer {
          box-shadow: none !important;
        }

        .browserSidebarContainer, #urlbar-background, #urlbar-container {
          border-radius: 5px !important;
        }

        #nav-bar, #navigator-toolbox {
          *, *::before, *::after {
            color: var(--custom-color) !important;
            font-family: var(--custom-font) !important;
          }
        }

        #urlbar {
          .urlbarView-row[selected],
          #urlbar-search-mode-indicator,
          #urlbar-label-box {
            background-color: var(--custom-primary) !important;
            &, *, *::before, *::after {
              color: var(--custom-bg1) !important;
            }
          }

          .urlbar-background {
            background-color: var(--custom-bg2) !important;
          }

          #urlbar-input {
            font-weight: 500 !important;
            color: white !important;
          }

          #star-button {
            fill: var(--custom-bookmarks) !important;
          }

          .urlbarView-action::after {
            color: var(--custom-primary) !important;
          }

          .urlbarView-action, .urlbar-page-action, #identity-icon-box, .urlbarView-button {
            background-color: transparent !important;
          }

          #pageAction-urlbar-canvasblocker_kkapsner_de {
            display: none !important;
          }

          .urlbar-page-action, #identity-icon-box {
            cursor: pointer !important;
          }

          .urlbarView-row-inner {
            padding-block: 0.5em !important;
          }

          #urlbar-search-mode-indicator {
            padding-block: 0.1em !important;
          }

          &[open] {
            #urlbar-background {
              outline: 2px solid var(--custom-border) !important;
            }

            .urlbar-input-container {
              padding-block: 0 !important;
              height: 3.5em !important;
            }
          }
        }

        #nav-bar {
          * {
            font-size: 16px !important;
          }

          toolbaritem {
            margin: 0 !important;
          }

          #urlbar-container {
            background-color: transparent !important;
          }

          #urlbar-input {
            margin-left: 0.8em !important;
          }

          #zen-sidebar-top-buttons-customization-target,
          #zen-copy-url-button,
          .titlebar-close {
            display: none;
          }

          #back-button,
          #forward-button,
          #reload-button,
          #stop-button {
            cursor: pointer;
            image {
              background-color: transparent !important;
            }
          }

          #stop-button {
            fill: var(--custom-stop) !important;
          }

          #unified-extensions-button::before {
            content: "󰐱 ";
            color: var(--custom-extensions) !important;
            padding-right: 4px;
          }

          #canvasblocker_kkapsner_de-BAP .toolbarbutton-badge {
            &, &::before {
              color: var(--custom-canvasblocker) !important;
            }
          }

          #jid1-mnnxcxisbpnsxq_jetpack-BAP .toolbarbutton-badge {
            &, &::before {
              color: var(--custom-privacy-badger) !important;
            }
          }

          #ublock0_raymondhill_net-BAP {
            .toolbarbutton-badge {
              &, &::before {
                color: var(--custom-ublock) !important;
              }
            }
            &[label="uBlock Origin (off)"] .toolbarbutton-badge::before {
              content: " ×";
            }
          }

          #jid1-mnnxcxisbpnsxq_jetpack-BAP,
          #canvasblocker_kkapsner_de-BAP,
          #ublock0_raymondhill_net-BAP {
            .toolbarbutton-badge {
              &::before {
                content: " ";
                padding-inline: 1px 5px;
              }
            }
          }

          #\37 8272b6fa58f4a1abaac99321d503a20_proton_me-BAP .toolbarbutton-badge {
            &, &::before {
              color: var(--custom-proton-pass) !important;
            }

            &::before {
              content: " ";
              padding-right: 5px;
            }
          }

          #PanelUI-menu-button::before {
            content: "";
            color: var(--custom-menu) !important;
            padding-right: 5px;
          }

          #unified-extensions-button,
          #canvasblocker_kkapsner_de-BAP,
          #\37 8272b6fa58f4a1abaac99321d503a20_proton_me-BAP,
          #\37 esoorv3_alefvanoon_anonaddy_me-BAP,
          #ublock0_raymondhill_net-BAP,
          #jid1-mnnxcxisbpnsxq_jetpack-BAP,
          #PanelUI-menu-button {
            cursor: pointer !important;
            margin-right: 20px !important;
            padding: 0 !important;

            &, *, *::before, *::after {
              font-weight: bold !important;
            }

            image {
              display: none !important;
            }

            .toolbarbutton-badge {
              margin: 0 !important;
              padding: 0 !important;
              background-color: transparent !important;
              box-shadow: none !important;
              display: inline !important;
            }

            stack {
              background-color: transparent !important;
              padding: 0 !important;
              display: inline !important;
            }
          }
        }
      '';
    };
  };
}
