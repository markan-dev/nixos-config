{
  perSystem = {pkgs, ...}: {
    packages.get-value-icon = pkgs.writeShellApplication {
      name = "get-value-icon";

      text = ''
        value=$1
        icons=("''${@:2}")

        icon_count=''${#icons[@]}
        index=$(( value * icon_count / 100 ))
        ((index == icon_count)) && index=$(( icon_count - 1 ))

        echo "''${icons[index]}"
      '';

      runtimeInputs = [];
    };
  };
}
