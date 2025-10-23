{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.yazi;

  mkMotionBinds = keys:
    keys
    |> map toString
    |> map (on: {
      inherit on;
      run = "plugin relative-motions ${on}";
      desc = "Move in relative steps";
    });

  mkBindsCreator = creator: binds: lib.mapAttrsToList creator binds;

  mkBinds = mkBindsCreator (
    on: {
      run,
      desc,
    }: {
      inherit on run desc;
    }
  );

  mkGoToBinds = mkBindsCreator (
    key: {
      dir,
      desc ? dir,
    }: {
      on = ["g" key];
      run = "cd ${dir}";
      desc = "Go ${desc}";
    }
  );

  mkSudoBinds = mkBindsCreator (
    key: {
      cmd,
      desc ? cmd,
    }: {
      on = ["R" key];
      run = "plugin sudo -- ${cmd}";
      desc = "sudo ${desc}";
    }
  );

  mkPluginBinds = mkBindsCreator (
    key: name: {
      on = key;
      run = "plugin ${name}";
      desc = "Open ${name} plugin";
    }
  );
in {
  config = with builtins;
    lib.mkIf cfg.enable {
      programs.yazi.keymap.mgr.prepend_keymap = concatLists [
        (mkBinds {
          "<C-o>" = {
            run = ["open" "quit"];
            desc = "Open and quit yazi";
          };
          "<C-Enter>" = {
            run = ["open" "quit"];
            desc = "Open and quit yazi";
          };
        })
        (mkMotionBinds (lib.range 1 9))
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
          // cfg.goToBinds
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
}
