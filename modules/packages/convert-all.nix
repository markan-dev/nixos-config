{
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    ffmpeg = lib.getExe pkgs.ffmpeg;
  in {
    packages.convert-all = pkgs.writers.writeNuBin "convert-all" ''
      def main [from: string, to: string, --suffix: string = ""] {
        let files = ls
        | where type == file
        | insert parsed { $in.name | path parse }
        | where parsed.extension == $from

        for file in $files {
          ${ffmpeg} -i $file.name $"($file.parsed.stem)($suffix).($to)"
        }
      }
    '';
  };
}
