{inputs, ...}: {
  perSystem = {pkgs, ...}: let
    selectedOptions = ["Title" "Performer" "Album" "Genre" "Track/Position"];
  in {
    packages.mediainfo = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.mediainfo;

      flagSeparator = "=";
      flags = {
        "--Output" =
          "General;"
          + (
            selectedOptions
            |> map (field: "${field}: %${field}%")
            |> builtins.concatStringsSep "\\n"
          );
      };
    };
  };
}
