{
  flake.homeModules.mako = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      mako.fontFamily = lib.mkOption {};
    };

    config = let
      fontFamily = config.prefs.mako.fontFamily;

      mkColorRules = lib.mapAttrs' (
        category: color:
          lib.nameValuePair "category=${category}" {
            text-color = color;
          }
      );

      mkProgressRules = lib.mapAttrs' (
        category: color:
          lib.nameValuePair "category=${category}" {
            format = ''<b>%s</b>'';
            padding = "5,10";
            text-color = color;
            progress-color = "over ${color}60";
          }
      );

      mkUrgencyRules = lib.mapAttrs' (
        urgency: timeout:
          lib.nameValuePair "urgency=${urgency}" {
            default-timeout = timeout;
          }
      );
    in {
      services.mako = {
        enable = true;
        settings = with config.colorScheme.palette;
          lib.mergeAttrsList [
            {
              background-color = "#${base01}";
              border-color = "#${base04}";
              border-radius = 10;
              default-timeout = 4000;
              font = "${fontFamily} 13";
              format = ''<b>%s</b>\n<i>%b</i>'';
              history = false;
              icon-border-radius = 2;
              ignore-timeout = true;
              margin = "0,0,10";
              on-button-left = "invoke-default-action";
              outer-margin = "0,16";
              padding = 20;
              text-color = "#${base0D}";
              width = 400;
            }
            (mkColorRules {
              gamemode = "#${base0C}";
              kill = "#${base08}";
              player = "#${base0E}";
              system = "#${base09}";
            })
            (mkProgressRules {
              audio = "#${base0B}";
              brightness = "#${base0A}";
            })
            (mkUrgencyRules {
              low = 1000;
              normal = 4000;
              critical = 8000;
            })
          ];
      };
    };
  };
}
