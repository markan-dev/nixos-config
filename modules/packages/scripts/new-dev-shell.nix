{self, ...}: {
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

    direnv = lib.getExe pkgs.direnv;
    dmenu = lib.getExe pkgs'.dmenu;
  in {
    packages.new-dev-shell = pkgs.writers.writeNuBin "new-dev-shell" ''
      def main [] {
        let config_dir = $env.NH_OS_FLAKE | path join devshell

        let template = (
          ls $"($config_dir)/templates"
          | where type == dir
          | get name
          | each { path basename }
          | to text
          | ${dmenu} --placeholder "Choose template"
        )

        if ($template | is-empty) {
          print "Canceled"
          exit
        }

        print $"Selected template: ($template)"
        print "Copying files..."

        ^cp -arT $"($config_dir)/common" .
        ^cp -arT $"($config_dir)/templates/($template)" .

        print "done."
        ${direnv} allow
      }
    '';
  };
}
