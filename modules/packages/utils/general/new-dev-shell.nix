{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.new-dev-shell = pkgs.writeShellApplication {
      name = "new-dev-shell";

      text = ''
        flake_dir=$1
        common_path="$flake_dir/devShells/common"
        templates_path="$flake_dir/devShells/shells"

        template=$(for dir in "$templates_path"/*/; do basename "$dir"; done | select-option "Choose template")

        if [ "$template" ]; then
          echo "Selected template: $template"
          cp -arvT "$common_path" .
          cp -arvT "$templates_path/$template" .
        else
          echo "Canceled"
        fi
      '';

      bashOptions = [];

      runtimeInputs = [
        pkgs'.select-option
      ];
    };
  };
}
