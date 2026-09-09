{
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    zip = lib.getExe pkgs.zip;
  in {
    packages.create-zip = pkgs.writers.writeNuBin "create-zip" ''
      def main [target: string] {
        let dir = $target | path dirname
        let file_name = $target | path basename

        cd $dir
        ${zip} -r $"($file_name).zip" $file_name
      }
    '';
  };
}
