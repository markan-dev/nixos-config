{inputs, ...}: {
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    mkBinds = binds:
      lib.genAttrs' binds (
        {
          keys,
          action,
        }:
          lib.nameValuePair (lib.concatStringsSep "+" keys) action
      );

    genBinds = tabIds: binds: tabIds |> map toString |> map binds;
  in {
    packages.kitty = inputs.wrapper-modules.wrappers.kitty.wrap {
      inherit pkgs;

      font = {
        name = "JetBrainsMono Nerd Font";
        size = 13;
      };

      settings = with inputs.nix-colors.colorSchemes.onedark.palette; {
        background = "#${base00}";
        box_drawing_scale = "0.2, 0.5, 1.5, 2";
        color0 = "#${base00}";
        color1 = "#${base08}";
        color10 = "#${base0B}";
        color11 = "#${base09}";
        color12 = "#${base0D}";
        color13 = "#${base0E}";
        color14 = "#${base0C}";
        color15 = "#${base05}";
        color2 = "#${base0B}";
        color3 = "#${base0A}";
        color4 = "#${base0D}";
        color5 = "#${base0E}";
        color6 = "#${base0C}";
        color7 = "#${base07}";
        color8 = "#${base04}";
        color9 = "#${base0F}";
        confirm_os_window_close = 0;
        cursor = "#${base05}";
        cursor_shape = "block";
        enable_audio_bell = false;
        foreground = "#${base07}";
        placement_strategy = "top";
        window_padding_width = 10;
      };

      keybindings = mkBinds (
        lib.concatLists [
          [
            {
              keys = ["ctrl" "shift" "t"];
              action = "new_tab_with_cwd";
            }
            {
              keys = ["ctrl" "shift" "0"];
              action = "restore_font_size";
            }
          ]
          (genBinds (lib.range 1 9) (i: {
            keys = ["alt" i];
            action = "goto_tab ${i}";
          }))
        ]
      );
    };
  };
}
