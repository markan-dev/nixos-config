{
  flake.homeModules.lib' = {
    config,
    lib,
    ...
  }: {
    options.mutable-config = lib.mkOption {default = {};};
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
