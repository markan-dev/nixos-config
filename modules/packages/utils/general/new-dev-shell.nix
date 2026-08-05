{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.new-dev-shell = pkgs.writeShellApplication {
      name = "new-dev-shell";

      text = ''
        config_dir="$HOME/nixos-config/devshell"

        template=$(for dir in "$config_dir/templates"/*/; do basename "$dir"; done | select-option "Choose template")

        if [ ! -n "$template" ]; then
          echo "Canceled"
          exit
        fi

        echo "Selected template: $template"
        echo "Copying files..."

        cp -arT "$config_dir/common" .
        cp -arT "$config_dir/templates/$template" .

        echo "done."

        direnv allow
      '';

      runtimeInputs = with pkgs; [
        pkgs'.select-option
        direnv
      ];
    };
  };
}
