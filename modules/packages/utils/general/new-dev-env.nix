{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.new-dev-env = pkgs.writeShellApplication {
      name = "new-dev-env";

      text = ''
        devenv_dir="$1/devenv"

        template=$(for dir in "$devenv_dir/templates"/*/; do basename "$dir"; done | select-option "Choose template")

        if [ "$template" ]; then
          echo "Selected template: $template"
          cp -arvT "$devenv_dir/common" .
          cp -arvT "$devenv_dir/templates/$template" .
          devenv allow
          devenv shell
        else
          echo "Canceled"
        fi
      '';

      bashOptions = [];

      runtimeInputs = with pkgs; [
        pkgs'.select-option
        devenv
      ];
    };
  };
}
