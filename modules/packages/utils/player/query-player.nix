{
  perSystem = {pkgs, ...}: {
    packages.query-player = pkgs.writeShellApplication {
      name = "query-player";

      text = ''
        action=$1
        getter=$2
        value=$(sh -c "playerctl $getter")
        count=0

        sh -c "playerctl $action"

        while ((count < 20)); do
          new_value=$(sh -c "playerctl $getter")
          if [ "$new_value" != "$value" ]; then
            echo "$new_value"
            break
          fi
          sleep 0.1
          count=$((count + 1))
        done
      '';

      runtimeInputs = with pkgs; [
        playerctl
      ];
    };
  };
}
