{
  lib,
  config,
  pkgs,
  ...
}:
with builtins; let
  cfg = config.custom.global;
  utils = cfg.scripts.utils;

  mkScriptExports = names: ''
    name=$1
    shift
    case "$name" in
    ${names
      |> map (name: "  " + ''${name}) ${name} "$@";;'')
      |> concatStringsSep "\n"}
    esac
  '';

  mkScripts = mapAttrs (name: {
    text,
    export ? [],
    deps ? [],
    options ? [],
  }:
    lib.getExe (
      pkgs.writeShellApplication {
        inherit name;
        text = text + (mkScriptExports export);
        runtimeInputs = deps;
        bashOptions = options;
      }
    ));

  quoteString = icon: ''"${icon}"'';
  quoteList = list: list |> map quoteString |> concatStringsSep " ";

  mkIcons = mapAttrs (_: v:
    if isList v
    then quoteList v
    else quoteString v);
in {
  custom.global.scripts = mkScripts {
    yazi_utils = with cfg.cmd; {
      text = ''
        reveal() {
          ${terminal} -d "$(dirname "$1")"
        }

        create_zip() {
          local file_name
          local dir

          dir="$(dirname "$1")"
          file_name="$(basename "$1")"

          cd "$dir" || return
          ${terminal} -T "Creating zip archive" zip -r "$file_name.zip" "$file_name"
        }
      '';

      export = [
        "create_zip"
        "reveal"
      ];

      deps = with pkgs; [
        zip
      ];
    };

    system_utils = let
      mkGamemodeArgs = args:
        args
        |> map (arg: "      keyword ${arg};")
        |> concatStringsSep "\n";
    in {
      text = ''
        show_system() {
          dunstify -u normal -c system "System" "$1"
        }

        collect_garbage() {
          if sudo nix-collect-garbage -d; then
            show_system "Garbage collected"
            rebuild
          else
            show_system "Garbage collection failed"
          fi
        }

        rebuild() {
          if sudo nixos-rebuild switch --show-trace --flake ${cfg.flakeDir}
          then
            reload_config
            show_system "Rebuild finished"
          else
            show_system "Rebuild failed"
          fi
        }

        upgrade() {
          if sudo nix flake update --flake ${cfg.flakeDir}; then
            show_system "Upgrade finished"
            rebuild
            show_system "Rebooting..."
            reboot
          else
            show_system "Upgrade failed"
          fi
        }

        reload_config() {
          echo "reloading hyprland... $(hyprctl reload)"
          pkill waybar
          echo "reloading waybar... $(hyprctl dispatch exec 'waybar')"
          pkill swaybg
          echo "reloading swaybg... $(hyprctl dispatch exec 'swaybg -i ${cfg.wallpaperPath} --mode fill')"
        }

        reload() {
          reload_config
          show_system "Config reloaded"
        }

        show_gamemode() {
          dunstify -u low -c gamemode -h string:x-dunst-stack-tag:overwrite "Gamemode" "$1"
        }

        toggle_gamemode() {
          local gamemode
          local message

          gamemode=$(hyprctl getoption animations:enabled \
            | awk 'NR==1{print $2}')

          if [ "$gamemode" = 1 ]; then
            hyprctl --batch "${
          "\n"
          + mkGamemodeArgs [
            "animations:enabled 0"
            "decoration:shadow:enabled 0"
            "decoration:blur:enabled 0"
            "general:gaps_in 0"
            "general:gaps_out 0"
            "general:border_size 1"
            "decoration:rounding 0"
          ]
        }"
            pkill waybar
            message="enabled"
          else
            reload_config
            message="disabled"
          fi
          show_gamemode "$message"
        }
      '';

      export = [
        "collect_garbage"
        "rebuild"
        "reload"
        "toggle_gamemode"
        "upgrade"
      ];

      deps = with pkgs; [
        dunst
        swaybg
        waybar
      ];
    };

    audio_utils = let
      icons = mkIcons {
        volume = [
          "   "
          "    "
          "      "
        ];
        muted = "      Muted";
        mic = "   ";
        micMuted = "      Muted";
      };
    in {
      text = ''
        get_volume() {
          wpctl get-volume "$1" | awk '{printf("%d", $2 * 100)}'
        }

        change() {
          local by
          local suffix
          local value

          by=$1

          if ((by < 0)); then
            suffix="-"
          else
            suffix="+"
          fi

          wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ "''${by/#-}%$suffix"
          value=$(get_volume @DEFAULT_AUDIO_SINK@)
          ${utils} show_progress "audio" "$value%" "$value" ${icons.volume}
        }

        toggle_mic_mute() {
          local muted
          local value

          pactl set-source-mute @DEFAULT_SOURCE@ toggle

          muted=$(pactl get-source-mute @DEFAULT_SOURCE@ | awk '{print $2}')
          value=$(get_volume @DEFAULT_AUDIO_SOURCE@)

          if [ "$muted" = "yes" ]; then
            ${utils} show_progress "audio" "" "$value" ${icons.micMuted}
          else
            ${utils} show_progress "audio" "$value%" "$value" ${icons.mic}
          fi
        }

        toggle_mute() {
          local muted
          local value

          pactl set-sink-mute @DEFAULT_SINK@ toggle

          muted=$(pactl get-sink-mute @DEFAULT_SINK@ | awk '{print $2}')
          value=$(get_volume @DEFAULT_AUDIO_SINK@)

          if [ "$muted" = "yes" ]; then
            ${utils} show_progress "audio" "" "$value" ${icons.muted}
          else
            ${utils} show_progress "audio" "$value%" "$value" ${icons.volume}
          fi
        }
      '';

      export = [
        "change"
        "toggle_mute"
        "toggle_mic_mute"
      ];

      deps = with pkgs; [
        pulseaudio
        wireplumber
      ];
    };

    brightness_utils = let
      icons = mkIcons {
        light = [
          "    "
          "    "
          "    "
          "    "
          "    "
        ];
      };
    in {
      text = ''
        change() {
          local prefix
          local suffix
          local by
          local value

          by=$1

          if ((by < 0)); then
            suffix="-"
          else
            prefix="+"
          fi

          brightnessctl --min-value=10 s "$prefix''${by/#-}%$suffix"

          value=$(( ($(brightnessctl g) * 101 - 1) / $(brightnessctl m) ))

          ${utils} show_progress "brightness" "$value%" "$value" ${icons.light}
        }
      '';

      export = [
        "change"
      ];

      deps = with pkgs; [
        brightnessctl
      ];
    };

    utils = {
      text = ''
        get_icon() {
          local value
          local icons
          local icon

          value=$1
          icons=("''${@:2}")

          icon_count=''${#icons[@]}
          index=$(( value * icon_count / 100 ))
          ((index == icon_count)) && index=$(( icon_count - 1 ))

          echo "''${icons[index]}"
        }

        show_progress() {
          local category
          local label
          local value
          local icon

          category=$1
          label=$2
          value=$3
          icon=$(get_icon "$value" "''${@:4}")
          ((value == 0)) && value=1

          dunstify -u low -c "$category" -h string:x-dunst-stack-tag:overwrite "$icon$label" -h int:value:"$value"
        }

        toggle() {
          pkill "$1" || "$@"
        }

        show() {
          dunstify -u normal "$1" "$2"
        }
      '';

      export = [
        "show"
        "show_progress"
        "toggle"
      ];

      deps = with pkgs; [
        dunst
      ];
    };

    player_utils = let
      icons = mkIcons {
        playing = "   Playing";
        paused = "   Paused";
        previous = "     Previous";
        next = "     Next";
        stopped = "   Stopped";
      };
    in
      with cfg.cmd; {
        text = ''
          show_player() {
            local message
            local title

            message=$1
            title=$2

            dunstify -u low -c "player" -h string:x-dunst-stack-tag:custom "$title" "$message"
          }

          query_player() {
            local action
            local getter
            local value
            local count
            local new_value

            action=$1
            getter=$2
            value=$(sh -c "playerctl $getter")
            count=0

            sh -c "playerctl $action"

            while ((count < 20)); do
              new_value=$(sh -c "playerctl $getter")
              if [ "$new_value" != "$value" ]; then
                echo "$new_value"
                break
              fi
              sleep 0.1
              count=$((count + 1))
            done
          }

          play_pause() {
            local status
            local title

            status=$(query_player "play-pause" "status")
            title=$(playerctl metadata title)

            if [ "$status" = "Playing" ]; then
              show_player "$title" ${icons.playing}
            elif [ "$status" = "Paused" ]; then
              show_player "$title" ${icons.paused}
            fi
          }

          stop() {
            local status

            status=$(playerctl status)

            [ "$status" = "Playing" ] || return
            playerctl stop
            show_player "" ${icons.stopped}
          }

          previous() {
            local title

            title=$(query_player "previous" "metadata title")

            if [ "$title" ]; then
              show_player "$title" ${icons.previous}
            fi
          }

          next() {
            local title

            title=$(query_player "next" "metadata title")

            if [ "$title" ]; then
              show_player ${icons.next} "$title"
            fi
          }
        '';

        export = [
          "next"
          "play_pause"
          "previous"
          "stop"
        ];

        deps = with pkgs; [
          dunst
          playerctl
        ];
      };

    home_utils = let
      devShellsDir = "${cfg.flakeDir}/files/devShells";
    in {
      text = ''
        screenshot() {
          hyprshot -m active -m window --clipboard-only
        }

        lock_screen() {
          pidof hyprlock || hyprlock
        }

        invert_color() {
          hex="''${1#'#'}"
          r=$((16#''${hex:0:2}))
          g=$((16#''${hex:2:2}))
          b=$((16#''${hex:4:2}))
          printf '#%02x%02x%02x\n' $((255-r)) $((255-g)) $((255-b))
        }

        pick_color() {
          local color
          local inverted

          color=$(${utils} toggle hyprpicker -a | grep "^#")

          if [ "$color" ]; then
            inverted=$(invert_color "$color")
            ${utils} show "Color saved" "<b><span background='$color' foreground='$inverted'>$color</span></b> copied to the clipboard"
          fi
        }

        show_kill() {
          dunstify -u normal -c kill "Kill" "$1"
        }

        kill_active() {
          local pid

          pid=$(hyprctl activewindow | grep pid | awk '{print $2}')

          if [ "$pid" ]; then
            kill "$pid"
            show_kill "Killed window with pid: $pid"
          else
            show_kill "There is no window to kill"
          fi
        }

        select_option() {
          printf '%s\n' "''${@:2}" | wofi --prompt "$1" --show dmenu
        }

        screenshot_menu() {
          local mode

          mode=$(select_option "Take a screenshot" "output" "window" "region")

          if [ "$mode" ]; then
            hyprshot -m "$mode"
          fi
        }

        init_dev_shell() {
          local template

          template=$(select_option "Choose template" ${
          ../../../files/devShells/shells
          |> readDir
          |> lib.filterAttrs (_: type: type == "directory")
          |> attrNames
          |> quoteList
        })

          if [ "$template" ]; then
            echo "Selected template: $template"
            cp -arvT "${devShellsDir}/general" .
            cp -arvT "${devShellsDir}/shells/$template" .
          else
            echo "Canceled"
          fi
        }
      '';

      export = [
        "init_dev_shell"
        "kill_active"
        "lock_screen"
        "pick_color"
        "screenshot"
        "screenshot_menu"
      ];

      deps = with pkgs; [
        dunst
        hyprlock
        hyprpicker
        hyprshot
        wofi
      ];
    };
  };
}
