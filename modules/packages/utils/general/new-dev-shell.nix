{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.new-dev-shell = pkgs.writeShellApplication {
      name = "new-dev-shell";

      text = ''
        config_dir="$HOME/.config/devshell"

        template=$(for dir in "$config_dir/templates"/*/; do basename "$dir"; done | select-option "Choose template")

        if [ -n "$template" ]; then
          echo "Selected template: $template"
          cp -arvT "$config_dir/common" .
          cp -arvT "$config_dir/templates/$template" .
          devenv allow
          devenv shell
        else
          echo "Canceled"
        fi
      '';

      runtimeInputs = with pkgs; [
        pkgs'.select-option
        devenv
      ];
    };
  };
}
