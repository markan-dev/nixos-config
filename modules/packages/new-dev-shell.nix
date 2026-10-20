{
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    direnv = lib.getExe pkgs.direnv;
  in {
    packages.new-dev-shell = pkgs.writers.writeNuBin "new-dev-shell" ''
      def main [template?: string] {
        let config_dir = $env.NH_OS_FLAKE | path join devshell
        let templates = ls $"($config_dir)/templates"
          | where type == dir
          | get name
          | each { path basename }

        let template = if ($template | is-empty) {
          $templates | input list --fuzzy --no-footer "Choose template"
        } else {
          $template
        }

        if ($template | is-empty) {
          exit
        }

        if ($template not-in $templates) {
          print $"Template '($template)' does not exist"
          exit
        }

        ^cp -arT $"($config_dir)/common" .
        ^cp -arT $"($config_dir)/templates/($template)" .

        ${direnv} allow
      }
    '';
  };
}
