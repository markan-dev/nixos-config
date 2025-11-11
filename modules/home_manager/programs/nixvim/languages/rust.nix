{
  lib,
  pkgs,
  ...
}: {
  programs.nixvim.plugins = {
    conform-nvim = {
      settings = {
        formatters_by_ft = {
          rust = ["rustfmt"];
        };
        formatters = {rustfmt.command = lib.getExe pkgs.rustfmt;};
      };
    };
    rustaceanvim = {
      enable = true;
      settings = {
        tools.enable_clippy = true;
        server = {
          default_settings = {
            inlayHintslifetimeElisionHints.enable = "always";
          };
          rust-analyzer = {
            cargo.allFeatures = true;
            check.command = "clippy";
            rustfmt.extraArgs = ["--unstable-features"];
          };
        };
      };
    };
  };
}
