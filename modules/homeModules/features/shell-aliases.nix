{
  flake.homeModules.shell-aliases = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      flakeDir = lib.mkOption {};
    };

    config = {
      home.shellAliases = {
        rebuild = "sudo nixos-rebuild switch --show-trace --flake ${
          config.prefs.flakeDir
        }";
        collect_garbage = "sudo nix-collect-garbage -d";
        upgrade = "sudo nix flake update --flake ${config.prefs.flakeDir}";
      };
    };
  };
}
