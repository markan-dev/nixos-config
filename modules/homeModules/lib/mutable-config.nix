{
  flake.homeModules.lib' = {
    config,
    lib,
    ...
  }: {
    options.mutable-config = lib.mkOption {
      type = lib.types.attrsOf (
        lib.types.submodule {
          options = {
            config = lib.mkOption {type = lib.types.path;};
            dir = lib.mkOption {type = lib.types.str;};
          };
        }
      );
      default = {};
    };
    config = {
      home.activation =
        config.mutable-config
        |> lib.mapAttrs (
          _: {
            config,
            dir,
          }:
            lib.hm.dag.entryAfter ["writeBoundary"] ''
              mkdir -p "${dir}"
              cp -frT "${config}" "${dir}"
              chmod -R +w "${dir}"
            ''
        );
    };
  };
}
