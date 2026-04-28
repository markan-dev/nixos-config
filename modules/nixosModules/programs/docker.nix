{
  flake.nixosModules.docker = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      docker-compose
      docker-buildx
    ];

    virtualisation.docker = {
      enable = false;

      rootless = {
        enable = true;
        setSocketVariable = true;
      };
    };
  };
}
