{
  perSystem = {pkgs, ...}: {
    packages.create-zip = pkgs.writeShellApplication {
      name = "create-zip";

      text = ''
        dir="$(dirname "$1")"
        file_name="$(basename "$1")"

        cd "$dir" || return
        zip -r "$file_name.zip" "$file_name"
      '';

      runtimeInputs = with pkgs; [
        zip
      ];
    };
  };
}
