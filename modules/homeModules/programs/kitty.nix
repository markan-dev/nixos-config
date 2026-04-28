{
  flake.homeModules.kitty = {
    lib,
    config,
    ...
  }: let
    mkKeyBindings = binds:
      binds
      |> map ({
        keys,
        action,
      }: {
        name = lib.concatStringsSep "+" keys;
        value = action;
      })
      |> builtins.listToAttrs;

    mkTabBindings = tabIds: binds: tabIds |> map toString |> map binds;
  in {
    options.prefs = {
      kitty.fontFamily = lib.mkOption {};
    };

    config = {
      programs.kitty = {
        enable = true;

        font = {
          name = config.prefs.kitty.fontFamily;
          size = 13;
        };

        shellIntegration.mode = "no-cursor";

        settings = {
          box_drawing_scale = "0.2, 0.5, 1.5, 2";
          confirm_os_window_close = 0;
          cursor_shape = "block";
          enable_audio_bell = false;
          placement_strategy = "top";
          window_padding_width = 6;
        };

        keybindings = mkKeyBindings (
          lib.concatLists [
            [
              {
                keys = ["ctrl" "shift" "t"];
                action = "new_tab_with_cwd";
              }
            ]
            (mkTabBindings (lib.range 1 9) (i: {
              keys = ["alt" i];
              action = "goto_tab ${i}";
            }))
          ]
        );
      };
    };
  };
}
