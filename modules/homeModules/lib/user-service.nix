{
  flake.homeModules.lib' = {
    config,
    lib,
    ...
  }: {
    options.user-service = lib.mkOption {default = {};};
    config = {
      systemd.user.services =
        config.user-service
        |> lib.mapAttrs (
          name: exec: {
            Unit = {
              Description = name;
              PartOf = ["graphical-session.target"];
              After = ["graphical-session.target"];
            };
            Service = {
              ExecStart = exec;
              Restart = "always";
            };
            Install.WantedBy = ["graphical-session.target"];
          }
        );
    };
  };
}
