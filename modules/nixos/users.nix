{
  lib,
  config,
  pkgs,
  ...
}:
{
  options.custom.users = lib.mkOption { default = [ ]; };

  config = {
    users =
      let
        mkUser = name: {
          inherit name;
          value = (
            (import ../../users/${name}/user.nix pkgs)
            // {
              initialPassword = name;
            }
          );
        };
      in
      {
        users = config.custom.users |> map mkUser |> builtins.listToAttrs;
      };
  };
}
