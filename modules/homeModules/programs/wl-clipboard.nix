{
  flake.homeModules.wl-clipboard = {
    lib,
    pkgs,
    ...
  }: {
    home.packages = with pkgs; [
      wl-clipboard
    ];

    user-service.wl-clip-persist = "${lib.getExe pkgs.wl-clip-persist} --clipboard regular";
  };
}
