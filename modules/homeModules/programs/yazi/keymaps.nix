{
  flake.homeModules.yazi = {
    lib,
    config,
    ...
  }: let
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
    options.prefs = {
      yazi.goToBinds = lib.mkOption {};
    };

    config = {
      programs.yazi.keymap.mgr.prepend_keymap = lib.concatLists [
        (mkNormalBinds {
          "<C-o>" = {
            run = ["open" "quit"];
            desc = "Open and quit yazi";
          };
          "<C-Enter>" = {
            run = ["open" "quit"];
            desc = "Open and quit yazi";
          };
        })
        (mkPluginBinds {
          "C" = "chmod";
          "M" = "mount";
        })
        (mkGoToBinds (
          {
            "m" = {
              dir = "/run/media/${config.home.username}";
              desc = "Media";
            };
            "t" = {
              dir = "~/.local/share/Trash/files";
              desc = "Trash";
            };
          }
          // config.prefs.yazi.goToBinds
        ))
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
            cmd = "mk";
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
  };
}
