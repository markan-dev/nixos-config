{self, ...}: {
  flake.nixosModules.niri = {pkgs, ...}: {
    programs = {
      niri = {
        enable = true;
        package = self.packages.${pkgs.stdenv.hostPlatform.system}.niri;
      };
      uwsm.enable = true;
    };

    environment.loginShellInit = ''
      if uwsm check may-start
        exec uwsm start niri-session
      end
    '';
  };
}
