{
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    notify-send = lib.getExe' pkgs.libnotify "notify-send";
  in {
    packages.notify = pkgs.writers.writeNuBin "notify" ''
      def main [
        summary: string
        body: string = ""
        --category: string
        --value: string
        --tag: string
      ] {
        [
            ["--category=" $category]
            ["--hint=int:value:" $value]
            ["--hint=string:x-dunst-stack-tag:" $tag]
        ]
        | where {|pair| $pair.1 != null}
        | each { str join }
        | append [$summary $body]
        | ${notify-send} ...$in
      }
    '';
  };
}
