{
  lib,
  pkgs,
  config,
  osConfig,
  ...
}: let
  cfg = config.custom.programs.hyprland;
  osCfg = osConfig.custom.programs.hyprland;
  global = config.custom.global;

  mkMonitors = lib.mapAttrsToList (output: {
    mode ? "preferred",
    position ? "auto",
  }: {
    inherit output mode position;
  });

  mkWorkspaceMonitors = lib.mapAttrsToList (
    id: output: "${id}, monitor:${output}"
  );

  mkAutoStartEntry = id: cmd: "[workspace ${id} silent] ${cmd}";
in {
  config = lib.mkIf osCfg.enable {
    xdg.portal = {
      enable = true;
      xdgOpenUsePortal = true;
      config = {
        common.default = ["gtk"];
        hyprland.default = ["gtk" "hyprland"];
      };

      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
        xdg-desktop-portal-hyprland
      ];
    };

    wayland.windowManager.hyprland = {
      xwayland.enable = true;
      settings = with config.colorScheme.palette; {
        cursor.no_hardware_cursors = true;
        ecosystem.no_update_news = true;
        master.new_status = "master";
        monitorv2 = mkMonitors osCfg.monitors;
        workspace = mkWorkspaceMonitors osCfg.workspaceMonitors;

        general = {
          "col.active_border" = "rgb(${base0D}) rgb(${base0E}) 90deg";
          "col.inactive_border" = "rgb(${base04})";
          gaps_in = toString (global.gap / 2);
          gaps_out = let
            gap' = toString global.gap;
          in "0, ${gap'}, ${gap'}, ${gap'}";
          border_size = global.border.size;
          resize_on_border = true;
          allow_tearing = true;
        };

        decoration = {
          rounding = global.border.radius;
          shadow.enabled = true;
          blur = {
            enabled = true;
            passes = 2;
            size = 5;
          };
        };

        animation = [
          "global, 1, 2, default"
          "workspaces, 1, 1, default"
        ];

        dwindle = {
          pseudotile = true;
          preserve_split = true;
        };

        env = [
          "XDG_CURRENT_DESKTOP, Hyprland"
          "HYPRSHOT_DIR, ${cfg.screenshotDir}"
          "EDITOR, ${global.cmd.editor}"
          "TERMINAL, ${global.cmd.terminal}"
          "ELECTRON_OZONE_PLATFORM_HINT, auto"
        ];

        group = {
          "col.border_active" = "rgb(${base0D})";
          "col.border_inactive" = "rgb(${base00})";
          "col.border_locked_active" = "rgb(${base07})";
          "col.border_locked_inactive" = "rgb(${base00})";

          groupbar = {
            font_size = 14;
            height = 24;
            indicator_height = 3;
            rounding = 0;
            font_weight_active = "bold";
            font_weight_inactive = "bold";
            text_color = "rgb(${base07})";
            "col.active" = "rgb(${base07})";
            "col.inactive" = "rgb(${base00})";
            "col.locked_active" = "rgb(${base07})";
            "col.locked_inactive" = "rgb(${base00})";
          };
        };

        exec-once = lib.concatLists [
          [
            "hyprctl dispatch workspace ${toString cfg.defaultWorkspace}"
          ]
          (lib.mapAttrsToList mkAutoStartEntry cfg.autostartApps)
        ];

        input = with cfg.input; {
          kb_layout = layout;
          repeat_delay = repeat.delay;
          repeat_rate = repeat.rate;
          kb_options = options;
          touchpad.disable_while_typing = disableTouchpadWhileTyping;
        };

        misc = {
          font_family = global.fontFamily;
          background_color = "rgb(${base00})";
          disable_splash_rendering = true;
          disable_hyprland_logo = true;
          vfr = true;
        };

        windowrule = [
          "suppressevent maximize, class:.*"
          "nofocus, class:^$, title:^$, xwayland:1, floating:1, fullscreen:0, pinned:0"
        ];
      };
    };
  };
}
