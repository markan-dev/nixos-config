{
  flake.homeModules.yazi = {lib, ...}: let
    mkBinds = creator: binds: lib.mapAttrsToList creator binds;

    mkNormalBinds = mkBinds (
      on: {
        run,
        desc,
      }: {
        inherit on run desc;
      }
    );

    mkGoToBinds = mkBinds (
      key: {
        dir,
        desc ? dir,
      }: {
        on = ["g" key];
        run = "cd ${dir}";
        desc = "Go ${desc}";
      }
    );

    mkSudoBinds = mkBinds (
      key: {
        cmd,
        desc ? cmd,
      }: {
        on = ["R" key];
        run = "plugin sudo -- ${cmd}";
        desc = "sudo ${desc}";
      }
    );

    mkPluginBinds = mkBinds (
      key: name: {
        on = key;
        run = "plugin ${name}";
        desc = "Open ${name} plugin";
      }
    );
  in {
    programs.yazi.keymap.mgr.prepend_keymap = lib.concatLists [
      (mkNormalBinds {})
      (mkPluginBinds {
        "C" = "chmod";
        "M" = "mount";
      })
      (mkGoToBinds {
        "m" = {
          dir = "/run/media/$USER";
          desc = "Media";
        };
        "t" = {
          dir = "~/.local/share/Trash/files";
          desc = "Trash";
        };
        "f" = {
          dir = "~/nixos-config";
          desc = "Flake";
        };
        "p".dir = "~/Pictures";
        "s".dir = "~/Shortcuts";
        "w".dir = "~/Work";
      })
      (mkSudoBinds {
        "p" = {
          cmd = "paste";
        };
        "P" = {
          cmd = "paste --force";
          desc = "force paste";
        };
        "r" = {
          cmd = "rename";
        };
        "-" = {
          cmd = "link";
        };
        "_" = {
          cmd = "link --relative";
          desc = "relative link";
        };
        "<C-->" = {
          cmd = "hardlink";
        };
        "a" = {
          cmd = "create";
        };
        "d" = {
          cmd = "remove";
          desc = "trash";
        };
        "D" = {
          cmd = "remove --permanently";
          desc = "delete";
        };
      })
    ];
  };
}
