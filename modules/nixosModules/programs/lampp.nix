{
  flake.nixosModules.lampp = {pkgs, ...}: {
    networking.firewall.allowedTCPPorts = [80 443];

    services = {
      httpd = {
        enable = true;
        enablePHP = true;
        virtualHosts.default = {
          locations."/adminer/index.php" = {
            alias = "${pkgs.adminer}/adminer.php";
          };
          documentRoot = "/var/www/page";
        };
      };

      mysql = {
        enable = true;
        package = pkgs.mariadb;
      };
    };

    systemd.tmpfiles.rules = [
      "d /var/www/page"
      "f /var/www/page/index.php - - - - <?php phpinfo();"
    ];
  };
}
