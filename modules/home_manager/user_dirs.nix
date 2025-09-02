{
  lib,
  config,
  ...
}:
let
  mkDir = dirname: "mkdir -p ${dirname}";
  dirs = config.custom.userDirs;
in
{
  options.custom.userDirs = lib.mkOption { default = [ ]; };

  config = {
    home.activation.dirs = lib.hm.dag.entryAfter [ "writeBoundary" ] (
      dirs |> map mkDir |> lib.concatLines
    );
  };
}
