{
  flake.homeModules.swaybg = {
    config,
    lib,
    pkgs,
    ...
  }: {
    user-service.swaybg = "${lib.getExe pkgs.swaybg} -i ${config.stylix.image} -m fill";
  };
}
